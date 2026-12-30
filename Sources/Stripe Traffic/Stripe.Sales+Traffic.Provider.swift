#if Traffic
    public import Either
    public import Operation_Walk
    public import Stripe
    public import Traffic

    extension Stripe.Sales: Traffic.Provider {
        public func ledger() async throws(Either<Stripe.Failure, Operation.Walk.Error>) -> Traffic.Ledger {
            let sessions = try await Stripe.API.Checkout.Sessions.List.walk(
                on: stripe.checkout.sessions,
                from: .init(expand: ["data.payment_intent.latest_charge"], limit: 100),
                limit: limit
            )
            let transactions = try await Stripe.API.BalanceTransactions.List.walk(
                on: stripe.balanceTransactions,
                from: .init(expand: ["data.source"], limit: 100),
                limit: limit
            )
            return Traffic.Ledger(of: self, sessions: sessions, transactions: transactions)
        }
    }
#endif
