public import Stripe_Contracts_4
public import Stripe_Types
public import Stripe_Types_1

extension Stripe.Path {
    public struct FileLinks: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var fileLinks: Stripe.Path.FileLinks { .init(contract: contract) }
}

extension Stripe.Path.FileLinks {
    public func list(
        created: StripeContracts4.FileLinks.Request.ListQuery.Created? = nil,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        expired: Bool? = nil,
        file: String? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts4.FileLinks.Reply.List {
        try await self.contract.fileLinks.list(
            StripeContracts4.FileLinks.Request.ListQuery(created: created, endingBefore: endingBefore, expand: expand, expired: expired, file: file, limit: limit, startingAfter: startingAfter)
        )
    }

    public func create(
        file: String,
        expand: [String]? = nil,
        expiresAt: Int64? = nil,
        metadata: Stripe.Change<[String: String]>? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.FileLink {
        try await self.contract.fileLinks.create(
            StripeContracts4.FileLinks.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts4.FileLinks.Request.Create(file: file, expand: expand, expiresAt: expiresAt, metadata: metadata)
        )
    }
}
