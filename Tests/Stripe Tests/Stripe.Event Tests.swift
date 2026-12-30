import Stripe
import Testing

@Suite
struct `Stripe.Event Tests` {
    static func event(_ type: String, version: String = "2025-03-31.basil", account: String? = nil, _ object: String) throws -> Stripe.Event {
        let origin = account.map { #""account":"\#($0)","# } ?? ""
        let body = """
            {"id":"evt_1","object":"event",\(origin)"api_version":"\(version)","created":1743465700,"data":{"object":\(object)},\
            "livemode":false,"pending_webhooks":1,"request":{"id":null,"idempotency_key":null},"type":"\(type)"}
            """
        return try Stripe.Event(Array(body.utf8))
    }

    static let session = """
        {"id":"cs_test_a1","object":"checkout.session","after_expiration":null,"allow_promotion_codes":null,"amount_subtotal":500000,\
        "amount_total":605000,"automatic_tax":{"enabled":false,"liability":null,"status":null},"billing_address_collection":"required",\
        "cancel_url":"https://example.com/left","client_reference_id":null,"consent":null,"consent_collection":null,"created":1800000000,"currency":"eur",\
        "custom_fields":[{"key":"company","label":{"custom":"Company","type":"custom"},"optional":false,\
        "text":{"default_value":null,"maximum_length":null,"minimum_length":null,"value":"Example B.V."},"type":"text"}],\
        "custom_text":{"after_submit":null,"shipping_address":null,"submit":null,"terms_of_service_acceptance":null},\
        "customer":"cus_1","customer_creation":"always","customer_details":{"address":{"city":null,"country":"NL","line1":null,\
        "line2":null,"postal_code":null,"state":null},"email":"not an address","name":"A. Buyer","phone":null,"tax_exempt":"none",\
        "tax_ids":[]},"customer_email":null,"expires_at":1800086400,"invoice":null,"livemode":false,"locale":null,\
        "metadata":{"plan":"small"},"mode":"payment","payment_intent":"pi_1","payment_link":null,"payment_method_types":["card"],"payment_status":"paid",\
        "shipping_options":[],"status":"complete","submit_type":null,"subscription":null,"success_url":"https://example.com/thanks?s={CHECKOUT_SESSION_ID}",\
        "total_details":{"amount_discount":0,"amount_shipping":0,"amount_tax":105000},"ui_mode":"hosted","url":null}
        """

    static let invoice = """
        "object":"invoice","account_country":"NL","account_name":null,"amount_due":3600,"amount_paid":0,"amount_remaining":3600,"amount_shipping":0,\
        "attempt_count":1,"attempted":true,"auto_advance":true,"automatic_tax":{"disabled_reason":null,"enabled":false,"liability":null,"status":null},\
        "collection_method":"charge_automatically","created":1743465600,"currency":"eur","customer":"cus_1","default_tax_rates":[],"discounts":[],\
        "issuer":{"type":"self"},"lines":{"object":"list","data":[],"has_more":false,"url":"/v1/invoices/in_1/lines"},"livemode":false,"number":"ABC-0001",\
        "payment_settings":{"default_mandate":null,"payment_method_options":null,"payment_method_types":null},"period_end":1743465600,\
        "period_start":1743465600,"post_payment_credit_notes_amount":0,"pre_payment_credit_notes_amount":0,"starting_balance":0,"status":"open",\
        "status_transitions":{"finalized_at":null,"marked_uncollectible_at":null,"paid_at":null,"voided_at":null},"subtotal":3600,"total":3600,\
        "total_excluding_tax":3000
        """

    static let subscription = """
        {"id":"sub_1","object":"subscription","automatic_tax":{"disabled_reason":null,"enabled":false,"liability":null},"billing_cycle_anchor":1743465600,\
        "cancel_at":null,"collection_method":"charge_automatically","created":1743465600,"currency":"eur","customer":"cus_1","discounts":["di_1"],\
        "invoice_settings":{"account_tax_ids":null,"issuer":{"type":"self"}},"items":{"object":"list","data":[],"has_more":false,\
        "url":"/v1/subscription_items?subscription=sub_1"},"livemode":false,"metadata":{"sale":"a"},"start_date":1743465600,"status":"canceled"}
        """

    @Test
    func `a session as Stripe sends it is read, with an address that is none kept as it was written`() throws {
        let event = try Self.event("checkout.session.completed", Self.session)
        let session = try event.object(Stripe.CheckoutSession.self)
        #expect(event.kind == .completed)
        #expect(session.id == "cs_test_a1")
        #expect(session.customer?.id == "cus_1")
        #expect(session.paymentIntent?.id == "pi_1")
        #expect(session.paymentStatus == .paid)
        #expect(session.currency?.value == .eur)
        #expect(session.totalDetails?.amountTax == 105_000)
        #expect(session.customerDetails?.email == "not an address")
        #expect(session.customFields.first?.text?.value == "Example B.V.")
        #expect(event.data.object["metadata"]["plan"] == "small")
    }

    @Test
    func `an invoice of either version is read, with its subscription where that version writes it`() throws {
        let acacia = try Self.event(
            "invoice.payment_failed",
            version: "2024-11-20.acacia",
            #"{"id":"in_1",\#(Self.invoice),"subscription":"sub_1","subscription_details":{"metadata":null}}"#
        )
        let basil = try Self.event(
            "invoice.paid",
            #"{"id":"in_2",\#(Self.invoice),"amount_overpaid":0,"parent":{"quote_details":null,"subscription_details":{"metadata":{"sale":"a"},"subscription":"sub_2"},"type":"subscription_details"}}"#
        )
        let first = try acacia.object(Stripe.Invoice.self)
        let second = try basil.object(Stripe.Invoice.self)
        #expect(acacia.kind == .declined)
        #expect(first.subscription?.id == "sub_1")
        #expect(first.parent == nil)
        #expect(first.totalExcludingTax == 3_000)
        #expect(basil.kind == .paid)
        #expect(second.parent?.subscriptionDetails?.subscription.id == "sub_2")
        #expect(second.parent?.subscriptionDetails?.metadata == ["sale": "a"])
    }

    @Test(arguments: ["2024-11-20.acacia", "2025-03-31.basil"])
    func `a subscription without the fields that later versions require is read`(version: String) throws {
        let subscription = try Self.event("customer.subscription.deleted", version: version, Self.subscription).object(Stripe.Subscription.self)
        #expect(subscription.status == .canceled)
        #expect(subscription.billingMode == nil)
        #expect(subscription.customer.id == "cus_1")
        #expect(subscription.discounts == [.id("di_1")])
    }

    @Test(arguments: [("created", Stripe.Event.Kind.added), ("updated", .altered), ("deleted", .removed)])
    func `a change of a connected account's bank account names the account it happened on`(change: String, kind: Stripe.Event.Kind) throws {
        let event = try Self.event("account.external_account.\(change)", account: "acct_1", #"{"id":"ba_1","object":"bank_account"}"#)
        #expect(event.kind == kind)
        #expect(event.account == "acct_1")
    }

    @Test
    func `a type nobody follows has no kind, and no two kinds share one`() throws {
        #expect(try Self.event("other", "{}").kind == nil)
        #expect(Set(Stripe.Event.Kind.allCases.map(\.rawValue)).count == Stripe.Event.Kind.allCases.count)
    }

    @Test
    func `a value that Stripe adds later is kept as it was sent`() throws {
        let later = Self.session.replacing(#""payment_status":"paid""#, with: #""payment_status":"pending_review""#)
        #expect(try Self.event("checkout.session.completed", later).object(Stripe.CheckoutSession.self).paymentStatus.rawValue == "pending_review")
    }
}
