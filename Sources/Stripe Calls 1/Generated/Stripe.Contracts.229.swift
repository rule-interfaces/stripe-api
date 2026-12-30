public import Stripe_Types

extension Stripe.Path.TestHelpers {
    public struct Terminal: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.TestHelpers {
    public var terminal: Stripe.Path.TestHelpers.Terminal { .init(contract: contract) }
}
