public import Stripe_Contracts_6
public import Stripe_Types
public import Stripe_Types_5

extension Stripe.Path {
    public struct Products: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var products: Stripe.Path.Products { .init(contract: contract) }
}

extension Stripe.Path.Products {
    public func list(
        active: Bool? = nil,
        created: StripeContracts6.Products.Request.ListQuery.Created? = nil,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        ids: [String]? = nil,
        limit: Int64? = nil,
        shippable: Bool? = nil,
        startingAfter: String? = nil,
        url: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts6.Products.Reply.List {
        try await self.contract.products.list(
            StripeContracts6.Products.Request.ListQuery(
                active: active,
                created: created,
                endingBefore: endingBefore,
                expand: expand,
                ids: ids,
                limit: limit,
                shippable: shippable,
                startingAfter: startingAfter,
                url: url
            )
        )
    }

    public func create(
        name: String,
        active: Bool? = nil,
        defaultPriceData: StripeContracts6.Products.Request.Create.DefaultPriceData? = nil,
        description: String? = nil,
        expand: [String]? = nil,
        id: String? = nil,
        images: [String]? = nil,
        marketingFeatures: [StripeContracts6.Products.Request.Create.MarketingFeatures]? = nil,
        metadata: [String: String]? = nil,
        packageDimensions: StripeContracts6.Products.Request.Create.PackageDimensions? = nil,
        shippable: Bool? = nil,
        statementDescriptor: String? = nil,
        taxCode: String? = nil,
        taxDetails: StripeContracts6.Products.Request.Create.TaxDetails? = nil,
        unitLabel: String? = nil,
        url: String? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.Product {
        try await self.contract.products.create(
            StripeContracts6.Products.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts6.Products.Request.Create(
                name: name,
                active: active,
                defaultPriceData: defaultPriceData,
                description: description,
                expand: expand,
                id: id,
                images: images,
                marketingFeatures: marketingFeatures,
                metadata: metadata,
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
}
