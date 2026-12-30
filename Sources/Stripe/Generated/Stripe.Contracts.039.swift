public import Stripe_Calls_1

extension Stripe.Path.V2 {
    public struct Commerce: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.V2 {
    public var commerce: Stripe.Path.V2.Commerce { .init(contract: contract) }
}

extension Stripe.Path.V2.Commerce {
    public struct ProductCatalog: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.V2.Commerce {
    public var productCatalog: Stripe.Path.V2.Commerce.ProductCatalog { .init(contract: contract) }
}
