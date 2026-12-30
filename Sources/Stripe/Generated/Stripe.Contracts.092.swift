public import Stripe_Calls_1

extension Stripe.Path.V2 {
    public struct Signals: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.V2 {
    public var signals: Stripe.Path.V2.Signals { .init(contract: contract) }
}
