public import Coder
public import IETF_RFC_3339
public import Stripe_Calls_1
public import Stripe_Contracts_1
import Stripe_Contracts_11
public import Stripe_Types
public import Stripe_Types_2

extension Stripe.Path.V2.Commerce.ProductCatalog {
    public struct Imports: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.V2.Commerce.ProductCatalog {
    public var imports: Stripe.Path.V2.Commerce.ProductCatalog.Imports { .init(contract: contract) }
}

extension Stripe.Path.V2.Commerce.ProductCatalog.Imports {
    public func list(
        created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        createdGt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        createdGte: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        createdLt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        createdLte: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        feedType: StripeContracts1.V2.Commerce.ProductCatalog.Imports.Request.ListQuery.FeedType? = nil,
        limit: Int64? = nil,
        page: String? = nil,
        status: StripeContracts1.V2.Commerce.ProductCatalog.Imports.Request.ListQuery.Status? = nil
    ) async throws(Stripe.Failure) -> StripeContracts1.V2.Commerce.ProductCatalog.Imports.Reply.List {
        try await self.contract.v2.commerce.productCatalog.imports.list(
            StripeContracts1.V2.Commerce.ProductCatalog.Imports.Request.ListQuery(
                created: created,
                createdGt: createdGt,
                createdGte: createdGte,
                createdLt: createdLt,
                createdLte: createdLte,
                feedType: feedType,
                limit: limit,
                page: page,
                status: status
            )
        )
    }

    public func create(
        feedType: StripeContracts1.V2.Commerce.ProductCatalog.Imports.Request.Create.FeedType,
        metadata: [String: String],
        mode: StripeContracts1.V2.Commerce.ProductCatalog.Imports.Request.Create.Mode,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.V2CommerceProductCatalogImport {
        try await self.contract.v2.commerce.productCatalog.imports.create(
            StripeContracts1.V2.Commerce.ProductCatalog.Imports.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts1.V2.Commerce.ProductCatalog.Imports.Request.Create(feedType: feedType, metadata: metadata, mode: mode)
        )
    }
}
