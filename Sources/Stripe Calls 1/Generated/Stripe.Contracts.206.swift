public import Stripe_Types

extension Stripe.Path.TestHelpers {
    public struct Customers: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.TestHelpers {
    public var customers: Stripe.Path.TestHelpers.Customers { .init(contract: contract) }
}
