public import Stripe_Calls_1

extension Stripe.Path.V2.Core {
    public struct Vault: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.V2.Core {
    public var vault: Stripe.Path.V2.Core.Vault { .init(contract: contract) }
}
