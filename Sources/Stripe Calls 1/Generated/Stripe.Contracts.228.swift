public import Stripe_Types

extension Stripe.Path.TestHelpers {
    public struct Refunds: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.TestHelpers {
    public var refunds: Stripe.Path.TestHelpers.Refunds { .init(contract: contract) }
}
