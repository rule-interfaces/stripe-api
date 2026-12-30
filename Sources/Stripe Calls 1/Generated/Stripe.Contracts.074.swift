public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
public import Stripe_Contracts_4
public import Stripe_Types
public import Stripe_Types_1

extension Stripe.Path {
    public struct Files: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var files: Stripe.Path.Files { .init(contract: contract) }
}

extension Stripe.Path.Files {
    public func list(
        created: StripeContracts4.Files.Request.ListQuery.Created? = nil,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        purpose: StripeContracts4.Files.Request.ListQuery.Purpose? = nil,
        startingAfter: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts4.Files.Reply.List {
        try await self.contract.files.list(
            StripeContracts4.Files.Request.ListQuery(created: created, endingBefore: endingBefore, expand: expand, limit: limit, purpose: purpose, startingAfter: startingAfter)
        )
    }

    public func create(
        file: HTTP.Body.Multipart.File,
        purpose: StripeContracts4.Files.Request.Create.Values.Purpose,
        expand: [String]? = nil,
        fileLinkData: StripeContracts4.Files.Request.Create.Values.FileLinkData? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.File {
        try await self.contract.files.create(
            StripeContracts4.Files.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts4.Files.Request.Create(file: file, purpose: purpose, expand: expand, fileLinkData: fileLinkData)
        )
    }
}
