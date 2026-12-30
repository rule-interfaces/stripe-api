public import Stripe_Calls_1

extension Stripe.Path.Source {
    public struct MandateNotifications: Sendable {
        package let contract: StripeContracts.API
        package let source: String
    }
}

extension Stripe.Path.Source {
    public var mandateNotifications: Stripe.Path.Source.MandateNotifications { .init(contract: contract, source: source) }
}
