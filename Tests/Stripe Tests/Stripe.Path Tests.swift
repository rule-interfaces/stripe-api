import Standard_Library_Extensions_Test_Support
import Stripe
import Stripe_Test_Support
import Testing

@Suite(.hang)
struct `Stripe.Path Tests` {
    static func gets(_ reference: String, _ call: (Stripe.Path) async throws -> Void) async throws {
        try await sends(.get, reference, "", key: nil, call)
    }

    static func posts(_ reference: String, _ body: String = "", key: String? = nil, _ call: (Stripe.Path) async throws -> Void) async throws {
        try await sends(.post, reference, body, key: key, call)
    }

    static func sends(_ method: HTTP.Method, _ reference: String, _ body: String, key: String?, _ call: (Stripe.Path) async throws -> Void) async throws {
        let asked = try await Wire.asked(call)
        #expect(asked.method == method)
        #expect(asked.reference == reference)
        #expect(asked.body == body)
        #expect(asked.key == key)
    }

    @Test
    func `a coupon is renamed by a call that takes its fields as arguments`() async throws {
        try await Self.posts("/v1/coupons/SPRING", "name=Spring+sale") { _ = try await $0.coupon("SPRING").update(name: "Spring sale") }
    }

    @Test
    func `an object is read at its own path`() async throws {
        try await Self.gets("/v1/coupons/SUMMER25") { _ = try await $0.coupon("SUMMER25").get() }
        try await Self.gets("/v1/customers/cus_1") { _ = try await $0.customer("cus_1").get() }
        try await Self.gets("/v1/accounts/acct_1") { _ = try await $0.account("acct_1").get() }
        try await Self.gets("/v1/payment_methods/pm_1") { _ = try await $0.paymentMethod("pm_1").get() }
        try await Self.gets("/v1/payment_intents/pi_1") { _ = try await $0.paymentIntent("pi_1").get() }
        try await Self.gets("/v2/core/accounts/acct_1") { _ = try await $0.v2.core.account("acct_1").get() }
    }

    @Test
    func `what is expanded is a list with numbered keys, also of an object within`() async throws {
        try await Self.gets("/v1/checkout/sessions/cs_test_1?expand%5B0%5D=payment_intent&expand%5B1%5D=line_items") {
            _ = try await $0.checkout.session("cs_test_1").get(expand: ["payment_intent", "line_items"])
        }
        try await Self.gets("/v1/checkout/sessions/cs_test_1?expand%5B0%5D=payment_intent.latest_charge") {
            _ = try await $0.checkout.session("cs_test_1").get(expand: ["payment_intent.latest_charge"])
        }
        try await Self.gets("/v1/subscriptions/sub_1?expand%5B0%5D=discounts") { _ = try await $0.subscription("sub_1").get(expand: ["discounts"]) }
        try await Self.gets("/v1/invoices/in_1?expand%5B0%5D=confirmation_secret") { _ = try await $0.invoice("in_1").get(expand: ["confirmation_secret"]) }
    }

    @Test
    func `a list carries its filters, its page and what is expanded in each element`() async throws {
        try await Self.gets(
            "/v1/checkout/sessions?customer_details%5Bemail%5D=a%2Bb@example.com&expand%5B0%5D=data.payment_intent.latest_charge"
                + "&limit=100&starting_after=cs_test_1&status=complete"
        ) {
            _ = try await $0.checkout.sessions.list(
                customerDetails: .init(email: "a+b@example.com"),
                expand: ["data.payment_intent.latest_charge"],
                limit: 100,
                startingAfter: "cs_test_1",
                status: .complete
            )
        }
        try await Self.gets("/v1/payouts?arrival_date%5Bgte%5D=10&arrival_date%5Blt%5D=20&limit=100&status=paid") {
            _ = try await $0.payouts.list(arrivalDate: .rangeQuerySpecs(.init(gte: 10, lt: 20)), limit: 100, status: "paid")
        }
        try await Self.gets("/v1/balance_transactions?payout=po_1") { _ = try await $0.balanceTransactions.list(payout: "po_1") }
        try await Self.gets("/v1/prices?active=true&limit=5&lookup_keys%5B0%5D=seat_monthly&lookup_keys%5B1%5D=seat_yearly&product=prod_1") {
            _ = try await $0.prices.list(active: true, limit: 5, lookupKeys: ["seat_monthly", "seat_yearly"], product: "prod_1")
        }
        try await Self.gets("/v1/invoices?customer=cus_1&limit=10&starting_after=in_1&status=open&subscription=sub_1") {
            _ = try await $0.invoices.list(customer: "cus_1", limit: 10, startingAfter: "in_1", status: .open, subscription: "sub_1")
        }
        try await Self.gets("/v1/customers/cus_1/payment_methods?limit=3&starting_after=pm_1&type=card") {
            _ = try await $0.customer("cus_1").paymentMethods.list(limit: 3, startingAfter: "pm_1", type: .card)
        }
    }

    @Test
    func `a session is created with bracketed keys, a currency in lowercase and the placeholder of its id`() async throws {
        try await Self.posts(
            "/v1/checkout/sessions",
            "line_items%5B0%5D%5Bprice_data%5D%5Bcurrency%5D=eur&line_items%5B0%5D%5Bprice_data%5D%5Bproduct_data%5D%5Bname%5D=Licence"
                + "&line_items%5B0%5D%5Bprice_data%5D%5Bunit_amount%5D=1500&line_items%5B0%5D%5Bquantity%5D=1&metadata%5Bholder%5D=a%2Bb%40example.com"
                + "&mode=payment&success_url=https%3A%2F%2Fexample.com%2Fthanks%3Fsession%3D%7BCHECKOUT_SESSION_ID%7D",
            key: "order-7"
        ) {
            _ = try await $0.checkout.sessions.create(
                lineItems: [.init(priceData: .init(currency: Stripe.currency(.eur), productData: .init(name: "Licence"), unitAmount: 1_500), quantity: 1)],
                metadata: ["holder": "a+b@example.com"],
                mode: .payment,
                successUrl: "https://example.com/thanks?session={CHECKOUT_SESSION_ID}",
                idempotencyKey: "order-7"
            )
        }
    }

    @Test
    func `the money that is moved carries the caller's key`() async throws {
        try await Self.posts("/v1/transfers", "currency=eur&destination=acct_1&amount=1250&transfer_group=payout-2026-11", key: "payout-ada") {
            _ = try await $0.transfers.create(
                currency: Stripe.currency(.eur),
                destination: "acct_1",
                amount: 1_250,
                transferGroup: "payout-2026-11",
                idempotencyKey: "payout-ada"
            )
        }
        try await Self.posts(
            "/v1/billing/meter_events",
            "event_name=ai_search_api&payload%5Bvalue%5D=25&identifier=identifier_123&timestamp=1680210639",
            key: "identifier_123"
        ) {
            _ = try await $0.billing.meterEvents.create(
                eventName: "ai_search_api",
                payload: ["value": "25"],
                identifier: "identifier_123",
                timestamp: 1_680_210_639,
                idempotencyKey: "identifier_123"
            )
        }
    }

    @Test
    func `an account asks for transfers, and its link names two addresses`() async throws {
        try await Self.posts("/v1/accounts", "capabilities%5Btransfers%5D%5Brequested%5D=true&email=ada%40example.com&type=express") {
            _ = try await $0.accounts.create(capabilities: .init(transfers: .init(requested: true)), email: "ada@example.com", type: .express)
        }
        try await Self.posts(
            "/v1/account_links",
            "account=acct_1&type=account_onboarding&refresh_url=https%3A%2F%2Fexample.com%2Fagain&return_url=https%3A%2F%2Fexample.com%2Fdone"
        ) {
            _ = try await $0.accountLinks.create(
                account: "acct_1",
                type: .accountOnboarding,
                refreshUrl: "https://example.com/again",
                returnUrl: "https://example.com/done"
            )
        }
    }

    @Test
    func `a subscription is changed by items kept, deleted and added, and ends by a DELETE on its own path`() async throws {
        try await Self.posts(
            "/v1/subscriptions/sub_1",
            "cancel_at_period_end=false&items%5B0%5D%5Bid%5D=si_1&items%5B0%5D%5Bquantity%5D=5&items%5B1%5D%5Bdeleted%5D=true&items%5B1%5D%5Bid%5D=si_2"
                + "&items%5B2%5D%5Bprice%5D=price_seat&items%5B2%5D%5Bquantity%5D=2&payment_behavior=allow_incomplete&proration_behavior=always_invoice"
        ) {
            _ = try await $0.subscription("sub_1").update(
                cancelAtPeriodEnd: false,
                items: [.init(id: "si_1", quantity: 5), .init(deleted: true, id: "si_2"), .init(price: "price_seat", quantity: 2)],
                paymentBehavior: .allowIncomplete,
                prorationBehavior: .alwaysInvoice
            )
        }
        #expect(
            try await Wire.asked { _ = try await $0.subscription("sub_1").delete() } == .init(method: .delete, reference: "/v1/subscriptions/sub_1")
        )
    }

    @Test
    func `the next invoice is previewed with the change, and an invoice is paid at its own path`() async throws {
        try await Self.posts(
            "/v1/invoices/create_preview",
            "customer=cus_1&subscription=sub_1&subscription_details%5Bitems%5D%5B0%5D%5Bid%5D=si_1"
                + "&subscription_details%5Bitems%5D%5B0%5D%5Bquantity%5D=6&subscription_details%5Bproration_behavior%5D=create_prorations"
        ) {
            _ = try await $0.invoices.createPreview.create(
                customer: "cus_1",
                subscription: "sub_1",
                subscriptionDetails: .init(items: [.init(id: "si_1", quantity: 6)], prorationBehavior: .createProrations)
            )
        }
        try await Self.posts("/v1/invoices/in_1/pay", "off_session=true&payment_method=pm_2") {
            _ = try await $0.invoice("in_1").pay(offSession: true, paymentMethod: "pm_2")
        }
    }

    @Test
    func `metadata is set, and taken away by an empty text`() async throws {
        try await Self.posts("/v1/checkout/sessions/cs_test_1", "metadata%5Bgift_wrapped%5D=true") {
            _ = try await $0.checkout.session("cs_test_1").update(metadata: .set(["gift_wrapped": "true"]))
        }
        try await Self.posts("/v1/checkout/sessions/cs_test_1", "metadata=") {
            _ = try await $0.checkout.session("cs_test_1").update(metadata: .removed)
        }
    }

    @Test(arguments: [
        Stripe.API.Call.checkout(.sessions(.get(session: "cs_test_1", .init(expand: ["customer"])))),
        .subscriptions(.delete(subscription: "sub_1", .init())),
        .transfers(.create(.init(idempotencyKey: "k"), .init(currency: Stripe.currency(.eur), destination: "acct_1", amount: 5))),
        .prices(.list(.init(lookupKeys: ["a", "b"]))),
    ])
    func `a call is read back from its own request`(call: Stripe.API.Call) throws {
        #expect(try Stripe.API.Laws.reads(call))
    }
}
