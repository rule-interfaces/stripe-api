public import Stripe_Types

extension Stripe.Path.Tax {
    public struct Transactions: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.Tax {
    public var transactions: Stripe.Path.Tax.Transactions { .init(contract: contract) }
}
