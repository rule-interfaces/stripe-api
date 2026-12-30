public import Stripe_Calls_1
public import Stripe_Contracts_6
public import Stripe_Types
public import Stripe_Types_1
public import Stripe_Types_5

extension Stripe.Path {
    public struct Product: Sendable {
        package let contract: StripeContracts.API
        package let product: String
    }
}

extension Stripe.Path {
    public func product(_ product: String) -> Stripe.Path.Product { .init(contract: contract, product: product) }
}

extension Stripe.Path.Product {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.Product {
        try await self.contract.products.get(product: self.product, StripeContracts6.Products.Request.GetQuery(expand: expand))
    }

    public func update(
        active: Bool? = nil,
        defaultPrice: String? = nil,
        description: Stripe.Change<String>? = nil,
        expand: [String]? = nil,
        images: Stripe.Change<[String]>? = nil,
        marketingFeatures: Stripe.Change<[StripeContracts6.Products.Request.Update.MarketingFeatures]>? = nil,
        metadata: Stripe.Change<[String: String]>? = nil,
        name: String? = nil,
        packageDimensions: Stripe.Change<StripeContracts6.Products.Request.Update.PackageDimensions>? = nil,
        shippable: Bool? = nil,
        statementDescriptor: String? = nil,
        taxCode: Stripe.Change<String>? = nil,
        taxDetails: Stripe.Change<StripeContracts6.Products.Request.Update.TaxDetails>? = nil,
        unitLabel: Stripe.Change<String>? = nil,
        url: Stripe.Change<String>? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.Product {
        try await self.contract.products.update(
            product: self.product,
            StripeContracts6.Products.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts6.Products.Request.Update(
                active: active,
                defaultPrice: defaultPrice,
                description: description,
                expand: expand,
                images: images,
                marketingFeatures: marketingFeatures,
                metadata: metadata,
                name: name,
                packageDimensions: packageDimensions,
                shippable: shippable,
                statementDescriptor: statementDescriptor,
                taxCode: taxCode,
                taxDetails: taxDetails,
                unitLabel: unitLabel,
                url: url
            )
        )
    }

    public func delete() async throws(Stripe.Failure) -> Stripe.DeletedProduct { try await self.contract.products.delete(product: self.product) }
}
