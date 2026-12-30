public import Stripe_Types

extension Stripe.Path.TestHelpers {
    public struct Issuing: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.TestHelpers {
    public var issuing: Stripe.Path.TestHelpers.Issuing { .init(contract: contract) }
}
