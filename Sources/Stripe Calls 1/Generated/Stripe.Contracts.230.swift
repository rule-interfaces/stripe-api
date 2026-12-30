public import Stripe_Types

extension Stripe.Path.TestHelpers.Terminal {
    public struct Readers: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.TestHelpers.Terminal {
    public var readers: Stripe.Path.TestHelpers.Terminal.Readers { .init(contract: contract) }
}
