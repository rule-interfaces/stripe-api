import Interface
public import Stripe

extension Stripe.API {
    public static func holding(
        _ sessions: [Stripe.CheckoutSession] = [],
        subscriptions: [Stripe.Subscription] = [],
        refunds: [Stripe.Refund] = [],
        disputes: [Stripe.Dispute] = [],
        accounts: [Stripe.Account] = [],
        customers: [Stripe.Customer] = [],
        coupons: [Stripe.Coupon] = [],
        methods: [Stripe.PaymentMethod] = [],
        intents: [Stripe.PaymentIntent] = [],
        prices: [Stripe.Price] = [],
        invoices: [Stripe.Invoice] = [],
        transactions: [Stripe.BalanceTransaction] = [],
        payouts: [Stripe.Payout] = []
    ) -> Self {
        var api = Self(answering: Interface::Interface.Unimplemented.Answer<Self> { _ in })
        api.checkout.sessions = .holding(sessions)
        api.subscriptions = .holding(subscriptions, prices: prices)
        api.refunds = .holding(refunds)
        api.disputes = .holding(disputes)
        api.accounts = .holding(accounts)
        api.accountLinks = .holding()
        api.transfers = .holding(accounts)
        api.customers = .holding(customers, methods: methods)
        api.coupons = .holding(coupons)
        api.paymentMethods = .holding(methods)
        api.paymentIntents = .holding(intents)
        api.prices = .holding(prices)
        api.invoices = .holding(invoices)
        api.balanceTransactions = .holding(transactions)
        api.payouts = .holding(payouts)
        api.billingPortal.sessions = .holding()
        api.billing.meterEvents = .holding()
        return api
    }

    public static func served(_ api: Stripe.API) -> @Sendable (HTTP.Router.Request) async -> HTTP.Router.Response {
        { request in await HTTP.answer(request, with: api) }
    }
}
