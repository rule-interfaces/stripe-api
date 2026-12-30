public import Stripe_Types

extension Stripe.Path {
    public struct ProductCatalog: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var productCatalog: Stripe.Path.ProductCatalog { .init(contract: contract) }
}
