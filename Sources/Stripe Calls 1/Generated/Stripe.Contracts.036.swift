public import Stripe_Types

extension Stripe.Path {
    public struct BillingPortal: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var billingPortal: Stripe.Path.BillingPortal { .init(contract: contract) }
}
