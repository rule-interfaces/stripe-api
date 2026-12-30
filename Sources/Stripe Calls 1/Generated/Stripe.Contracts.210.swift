public import Stripe_Types

extension Stripe.Path.TestHelpers.Issuing {
    public struct PersonalizationDesigns: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.TestHelpers.Issuing {
    public var personalizationDesigns: Stripe.Path.TestHelpers.Issuing.PersonalizationDesigns { .init(contract: contract) }
}
