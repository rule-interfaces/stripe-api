public import Stripe_Types

extension Stripe.Path {
    public struct ExternalAccounts: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var externalAccounts: Stripe.Path.ExternalAccounts { .init(contract: contract) }
}
