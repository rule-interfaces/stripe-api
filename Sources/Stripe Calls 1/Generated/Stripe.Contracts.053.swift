public import Stripe_Types

extension Stripe.Path {
    public struct ConfirmationTokens: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var confirmationTokens: Stripe.Path.ConfirmationTokens { .init(contract: contract) }
}
