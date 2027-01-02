import Cardinal
import Interface
import Interface_Test_Support
import Operation_Walk
import Standard_Library_Extensions_Test_Support
import Stripe
import Stripe_Test_Support
import Testing

@Suite(.hang)
struct `Stripe.API Tests` {
    static func served(_ api: Stripe.API) -> Stripe.API { Stripe.API(sending: Stripe.API.served(api)) }

    @Test
    func `a call sent over the wire or recorded on the way answers as the fake does`() async {
        let stripe = Stripe.API.holding(payouts: [.invented("po_1", amount: 1_200, arrival: 1)])
        let payouts = Interface.Path<Stripe.API, Stripe.API>.root.appending(Stripe.API.Structure.payouts.self)
        #expect(await Stripe.API.Laws.answers(Stripe.API.Payouts.List.self, .init(.init()), at: payouts, as: stripe))
        #expect(await Stripe.API.Laws.recorded(Stripe.API.Payouts.List.self, .init(.init()), at: payouts, as: stripe))
    }

    @Test
    func `every page of a list is walked, with its filters and in its order`() async throws {
        let limit = try #require(Operation.Walk.Limit(pages: 10, items: 100))
        let sessions = (1...5).map { Stripe.CheckoutSession.invented(Cardinal(UInt($0))) }
        let payouts = [9, 10, 19, 20].map { Stripe.Payout.invented("po_\($0)", amount: 1_200, arrival: $0) }
        let refunds = [Stripe.Refund.invented("re_1", charge: .id("ch_1")), .invented("re_2")]
        let stripe = Self.served(.holding(sessions, refunds: refunds, disputes: [.invented()], transactions: [.invented()], payouts: payouts))

        #expect(try await Stripe.API.Checkout.Sessions.List.walk(on: stripe.checkout.sessions, from: .init(limit: 2), limit: limit) == sessions)
        #expect(
            try await Stripe.API.Payouts.List.walk(
                on: stripe.payouts,
                from: .init(arrivalDate: .rangeQuerySpecs(.init(gte: 10, lt: 20)), limit: 1, status: "paid"),
                limit: limit
            ) == Array(payouts[1...2])
        )
        #expect(try await Stripe.API.Refunds.List.walk(on: stripe.refunds, from: .init(limit: 1), limit: limit) == refunds)
        #expect(try await Stripe.API.Disputes.List.walk(on: stripe.disputes, from: .init(), limit: limit).map(\.id) == ["dp_test_1"])
        #expect(try await Stripe.API.BalanceTransactions.List.walk(on: stripe.balanceTransactions, from: .init(), limit: limit).map(\.id) == ["txn_test_1"])
    }

    @Test
    func `the served fake answers what it holds and refuses what it does not`() async throws {
        let held = Stripe.Subscription.invented("sub_1", status: .pastDue)
        let stripe = Stripe.Path(Self.served(.holding([.invented(1)], subscriptions: [held])))
        #expect(try await stripe.subscription("sub_1").get() == held)
        await #expect(throws: Stripe.Failure.refused(.missing("sub_9", kind: "subscription"), .notFound)) { try await stripe.subscription("sub_9").get() }
        #expect(try await stripe.checkout.session("cs_test_1").update(metadata: .set(["gift": "true"])).metadata?["gift"] == "true")
        #expect(try await stripe.checkout.sessions.list(status: .open).data.isEmpty)
        #expect(try await stripe.billing.meterEvents.create(eventName: "a", payload: [:], identifier: "i").identifier == "i")
        #expect(try await stripe.billingPortal.sessions.create(customer: "cus_1").url == "https://billing.stripe.com/p/session/test_1")
    }

    @Test
    func `the served fake sells, changes and ends a subscription of the prices it holds`() async throws {
        let seat = Stripe.Price.invented("price_seat", unitAmount: 1_200, interval: .month)
        let extra = Stripe.Price.invented("price_extra", unitAmount: 500, interval: .month)
        let held = Stripe.Subscription.invented("sub_1", items: [.invented("si_1", price: seat, quantity: 2), .invented("si_2", price: extra)])
        let stripe = Stripe.Path(Self.served(.holding(subscriptions: [held], prices: [seat, extra])))

        let created = try await stripe.subscriptions.create(
            customer: "cus_1",
            expand: ["latest_invoice.confirmation_secret"],
            items: [.init(price: "price_seat", quantity: 4)],
            paymentBehavior: .defaultIncomplete,
            idempotencyKey: "k1"
        )
        #expect(created.id == "sub_test_k1")
        #expect(created.status == .incomplete)
        #expect(created.latestInvoice?.object?.confirmationSecret?.clientSecret == "pi_test_secret_test")
        let changed = try await stripe.subscription("sub_1").update(cancelAtPeriodEnd: true, items: [.init(id: "si_1", quantity: 5), .init(deleted: true, id: "si_2")])
        #expect(changed.items.data.map(\.id) == ["si_1"])
        #expect(try changed.quantity == 5)
        #expect(changed.cancelAtPeriodEnd == true)
        #expect(try await stripe.subscription("sub_1").delete().status == .canceled)
        await #expect(throws: Stripe.Failure.refused(.missing("price_9", kind: "price"), .badRequest)) {
            try await stripe.subscriptions.create(customer: "cus_1", items: [.init(price: "price_9")])
        }
    }

    @Test
    func `the served fake opens an account, and pays only one that can be paid`() async throws {
        let stripe = Stripe.Path(Self.served(.holding(accounts: [.invented("acct_ready") { $0.payoutsEnabled = true }, .invented("acct_new") { $0.payoutsEnabled = false }])))
        #expect(try await stripe.accounts.create(email: "ada@example.com", idempotencyKey: "ada").id == "acct_test_ada")
        #expect(try await stripe.accountLinks.create(account: "acct_new", type: .accountOnboarding).url == "https://connect.stripe.com/setup/e/acct_new")
        #expect(try await stripe.transfers.create(currency: Stripe.currency(.eur), destination: "acct_ready", amount: 500, idempotencyKey: "k1").id == "tr_test_k1")
        await #expect(throws: Stripe.Failure.self) { try await stripe.transfers.create(currency: Stripe.currency(.eur), destination: "acct_new", amount: 500) }
    }

    @Test
    func `the served fake keeps a customer's card, balance and invoices`() async throws {
        let paid = Stripe.Invoice.invented("in_1", status: .paid, customer: "cus_1", total: 3_600)
        let open = Stripe.Invoice.invented("in_2", customer: "cus_1", total: 3_600)
        let stripe = Stripe.Path(
            Self.served(.holding(customers: [.invented("cus_1", balance: 100)], coupons: [.invented("SUMMER25")], methods: [.invented("pm_1", customer: "cus_1")], invoices: [paid, open]))
        )
        guard case .customer(let customer) = try await stripe.customer("cus_1").get() else { throw Stripe.Failure.unreadable }
        #expect(customer.balance == 100)
        #expect(try await stripe.customer("cus_1").update(balance: -50, invoiceSettings: .init(defaultPaymentMethod: "pm_2")).invoiceSettings?.defaultPaymentMethod?.id == "pm_2")
        #expect(try await stripe.customer("cus_1").paymentMethods.list(type: .card).data.map(\.id) == ["pm_1"])
        #expect(try await stripe.paymentMethod("pm_1").attach(customer: "cus_2").customer?.id == "cus_2")
        #expect(try await stripe.invoices.list(customer: "cus_1", status: .open).data == [open])
        #expect(try await stripe.invoices.createPreview.create(customer: "cus_1") == open)
        #expect(try await stripe.invoice("in_2").pay().amountPaid == 3_600)
        await #expect(throws: Stripe.Failure.self) { try await stripe.invoice("in_1").pay() }
        #expect(try await stripe.coupon("SUMMER25").get().valid)
        #expect(try await stripe.paymentIntents.create(amount: 2_000, currency: Stripe.currency(.eur), idempotencyKey: "k1").clientSecret == "pi_test_k1_secret_test")
    }

    @Test
    func `the recording double keeps each call as the root's call`() async throws {
        let recording = Interface.Recording<Stripe.API.Call>()
        let stripe = Stripe.Path(Stripe.API(answering: Interface.Recorded(Stripe.API.holding(coupons: [.invented("a")]), in: recording)))
        _ = try await stripe.coupon("a").get()
        #expect(recording.calls == [.coupons(.get(coupon: "a", .init()))])
    }
}
