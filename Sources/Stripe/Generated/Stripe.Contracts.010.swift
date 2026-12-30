public import Coder
public import ISO_4217
public import Stripe_Calls_1
public import Stripe_Contracts_9
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path {
    public struct Transfers: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var transfers: Stripe.Path.Transfers { .init(contract: contract) }
}

extension Stripe.Path.Transfers {
    public func list(
        created: StripeContracts9.Transfers.Request.ListQuery.Created? = nil,
        destination: String? = nil,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil,
        transferGroup: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts9.Transfers.Reply.List {
        try await self.contract.transfers.list(
            StripeContracts9.Transfers.Request.ListQuery(
                created: created,
                destination: destination,
                endingBefore: endingBefore,
                expand: expand,
                limit: limit,
                startingAfter: startingAfter,
                transferGroup: transferGroup
            )
        )
    }

    public func create(
        currency: Coder::Coder.Text<ISO.`4217`.Code>,
        destination: String,
        amount: Int64? = nil,
        description: String? = nil,
        expand: [String]? = nil,
        metadata: [String: String]? = nil,
        sourceTransaction: String? = nil,
        sourceType: StripeContracts9.Transfers.Request.Create.SourceType? = nil,
        transferGroup: String? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.Transfer {
        try await self.contract.transfers.create(
            StripeContracts9.Transfers.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts9.Transfers.Request.Create(
                currency: currency,
                destination: destination,
                amount: amount,
                description: description,
                expand: expand,
                metadata: metadata,
                sourceTransaction: sourceTransaction,
                sourceType: sourceType,
                transferGroup: transferGroup
            )
        )
    }
}
