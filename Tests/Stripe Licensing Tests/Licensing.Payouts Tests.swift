#if Licensing
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import Interface
    import Interface_Test_Support
    import Licensing
    import Licensing_Sale
    import Stripe_Licensing
    import Stripe
    import Stripe_Test_Support
    import Standard_Library_Extensions_Test_Support
    import Testing
    import Time

    @Suite struct `Licensing.Payouts Tests` {
        static let ada = Licensing.Creator(rawValue: "ada")

        static var payouts: Licensing.Payouts {
            get throws {
                let ready = Stripe.Account.invented("acct_ready") { $0.payoutsEnabled = true }
                let unready = Stripe.Account.invented("acct_new") { $0.payoutsEnabled = false }
                return .stripe(Stripe.API(sending: Stripe.API.served(.holding([], accounts: [ready, unready]))))
            }
        }

        @Test(.hang) func `a person's account is opened under the person's key, onboarded on Stripe's page, and ready once it can be paid`() async throws {
            let payouts = try Self.payouts
            #expect(try await payouts.open(payee: .init(rawValue: "person-7"), email: .init("ada@example.com")) == "acct_test_payee-person-7")
            #expect(
                try await payouts.onboard(account: "acct_new", back: "https://rule.codes/creator", again: "https://rule.codes/creator/again")
                    == "https://connect.stripe.com/setup/e/acct_new"
            )
            await #expect(throws: Licensing.Payout.Failure.malformed) {
                try await payouts.onboard(account: "acct_new", back: "not an address", again: "https://rule.codes/creator/again")
            }
            #expect(try await payouts.ready(account: "acct_ready"))
            #expect(try await payouts.ready(account: "acct_new") == false)
            await #expect(throws: Licensing.Payout.Failure.unavailable(404)) { try await payouts.ready(account: "acct_none") }
        }

        actor Opened {
            var accounts: [Stripe.API.Accounts.Create.Input] = []
            func record(_ account: Stripe.API.Accounts.Create.Input) { accounts.append(account) }
        }

        @Test(.hang) func `an opened account carries the person's key as its metadata and as its idempotency key, and names no creator`() async throws {
            let opened = Opened()
            let held = Stripe.API.holding([])
            var recorded = held
            recorded.accounts = Stripe.API.Accounts(
                answering: Interface.Replaced(held.accounts, Stripe.API.Accounts.Create.self) { input throws(Stripe.Failure) in
                    await opened.record(input)
                    return try await held.accounts.create(input.headers, input.request)
                }
            )
            let payouts = Licensing.Payouts.stripe(recorded)
            _ = try await payouts.open(payee: .init(rawValue: "person-7"), email: .init("ada@example.com"))
            #expect(await opened.accounts.map(\.request.metadata) == [.set(["payee": "person-7"])])
            #expect(await opened.accounts.map(\.headers.idempotencyKey) == ["payee-person-7"])
        }

        @Test(.hang) func `a month's share is paid once the account is ready, as one transfer per currency under the payout's key`() async throws {
            let sale = try await `Licensing.Sale Tests`.sale(letters: .init(), stripe: `Licensing.Sale Tests`.settled(fee: 0))
            guard case .granted(let yearly) = try await sale.receive(`Licensing.Sale Tests`.delivery(`Licensing.Sale Tests`.completed())) else {
                Issue.record("no licence")
                return
            }
            try await sale.grants.depends(payment: yearly.payment, dependencies: ["html", "json"], moment: `Licensing.Sale Tests`.at(1_800_000_000))
            let invoice = """
                {"id":"evt_2","type":"invoice.paid","created":1800000000,"livemode":false,"data":{"object":{"id":"in_1","amount_paid":605000,"total_excluding_tax":500000,"currency":"eur",\
                "parent":{"subscription_details":{"subscription":"sub_1","metadata":{"sale":"licensing-grant"}}}}}}
                """
            #expect(try await sale.receive(`Licensing.Sale Tests`.delivery(invoice)) == .received(true))

            let pool = Licensing.Pool(percent: 50, packages: [.init(name: "html", weight: 3, creators: [Self.ada]), .init(name: "json", creators: [.init(rawValue: "grace")])])
            let january = try Licensing.Payout.Period.month(of: `Licensing.Sale Tests`.at(1_800_000_000))
            let owed = try await Licensing.Sale.payouts(for: Self.ada, in: january, by: pool, mode: .test, in: sale)
            #expect(owed.map(\.amount) == [187_500])
            #expect(owed.map(\.currency) == [.eur])
            #expect(try await Licensing.Sale.payouts(for: Self.ada, in: try january.previous, by: pool, mode: .test, in: sale).isEmpty)

            await #expect(throws: Licensing.Payout.Failure.unready) {
                try await Licensing.Sale.pay(Self.ada, to: "acct_new", in: january, by: pool, mode: .test, over: try Self.payouts, in: sale)
            }
            let paid = try await Licensing.Sale.pay(Self.ada, to: "acct_ready", in: january, by: pool, mode: .test, over: try Self.payouts, in: sale)
            #expect(paid == [.init(payout: owed[0], reference: "tr_test_payout-ada-1798761600-1801440000-eur-test")])
            #expect(try await Licensing.Sale.pay(.init(rawValue: "linus"), to: "acct_new", in: january, by: pool, mode: .test, over: try Self.payouts, in: sale).isEmpty)
        }

        @Test(.hang) func `a key that cannot be sent in a header refuses every call to Stripe`() async throws {
            let network = HTTP.Client.answered { _ in HTTP.Router.Response(status: .ok) }
            let payouts = Licensing.Payouts.stripe(key: "sk test", over: network)
            let month = try Licensing.Payout.Period.month(of: .init(secondsSinceUnixEpoch: 1_800_000_000))
            let payout = Licensing.Payout(creator: Self.ada, period: month, currency: .eur, amount: 1, shares: [], test: true)

            await #expect(throws: Licensing.Payout.Failure.unavailable(0)) { try await payouts.open(payee: .init(rawValue: "person-7"), email: .init("ada@example.com")) }
            await #expect(throws: Licensing.Payout.Failure.unavailable(0)) {
                try await payouts.onboard(account: "acct_new", back: "https://rule.codes/creator", again: "https://rule.codes/creator/again")
            }
            await #expect(throws: Licensing.Payout.Failure.unavailable(0)) { try await payouts.ready(account: "acct_ready") }
            await #expect(throws: Licensing.Payout.Failure.unavailable(0)) { try await payouts.pay(payout: payout, account: "acct_ready") }
        }
    }
#endif
