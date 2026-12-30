public import Stripe_Calls_1

extension Stripe.Path {
    public struct Treasury: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var treasury: Stripe.Path.Treasury { .init(contract: contract) }
}
