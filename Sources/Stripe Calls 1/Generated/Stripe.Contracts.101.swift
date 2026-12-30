public import Stripe_Contracts_5
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path.Issuing {
    public struct Disputes: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.Issuing {
    public var disputes: Stripe.Path.Issuing.Disputes { .init(contract: contract) }
}

extension Stripe.Path.Issuing.Disputes {
    public func list(
        created: StripeContracts5.Issuing.Disputes.Request.ListQuery.Created? = nil,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil,
        status: StripeContracts5.Issuing.Disputes.Request.ListQuery.Status? = nil,
        transaction: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts5.Issuing.Disputes.Reply.List {
        try await self.contract.issuing.disputes.list(
            StripeContracts5.Issuing.Disputes.Request.ListQuery(
                created: created,
                endingBefore: endingBefore,
                expand: expand,
                limit: limit,
                startingAfter: startingAfter,
                status: status,
                transaction: transaction
            )
        )
    }

    public func create(
        amount: Int64? = nil,
        evidence: StripeContracts5.Issuing.Disputes.Request.Create.Evidence? = nil,
        expand: [String]? = nil,
        metadata: [String: String]? = nil,
        transaction: String? = nil,
        treasury: StripeContracts5.Issuing.Disputes.Request.Create.Treasury? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.IssuingDispute {
        try await self.contract.issuing.disputes.create(
            StripeContracts5.Issuing.Disputes.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts5.Issuing.Disputes.Request.Create(amount: amount, evidence: evidence, expand: expand, metadata: metadata, transaction: transaction, treasury: treasury)
        )
    }
}
