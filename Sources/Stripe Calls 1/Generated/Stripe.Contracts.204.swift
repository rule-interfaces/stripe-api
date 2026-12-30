public import Stripe_Types

extension Stripe.Path {
    public struct TestHelpers: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var testHelpers: Stripe.Path.TestHelpers { .init(contract: contract) }
}
