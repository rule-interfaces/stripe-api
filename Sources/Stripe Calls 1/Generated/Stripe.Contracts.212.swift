public import Stripe_Types

extension Stripe.Path.TestHelpers.Issuing {
    public struct Transactions: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.TestHelpers.Issuing {
    public var transactions: Stripe.Path.TestHelpers.Issuing.Transactions { .init(contract: contract) }
}
