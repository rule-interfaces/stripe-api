public import Stripe_Contracts_5
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path.Issuing {
    public struct Dispute: Sendable {
        package let contract: StripeContracts.API
        package let dispute: String
    }
}

extension Stripe.Path.Issuing {
    public func dispute(_ dispute: String) -> Stripe.Path.Issuing.Dispute { .init(contract: contract, dispute: dispute) }
}

extension Stripe.Path.Issuing.Dispute {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.IssuingDispute {
        try await self.contract.issuing.disputes.get(dispute: self.dispute, StripeContracts5.Issuing.Disputes.Request.GetQuery(expand: expand))
    }

    public func update(
        amount: Int64? = nil,
        evidence: StripeContracts5.Issuing.Disputes.Request.Update.Evidence? = nil,
        expand: [String]? = nil,
        metadata: Stripe.Change<[String: String]>? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.IssuingDispute {
        try await self.contract.issuing.disputes.update(
            dispute: self.dispute,
            StripeContracts5.Issuing.Disputes.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts5.Issuing.Disputes.Request.Update(amount: amount, evidence: evidence, expand: expand, metadata: metadata)
        )
    }

    public func submit(expand: [String]? = nil, metadata: Stripe.Change<[String: String]>? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.IssuingDispute {
        try await self.contract.issuing.disputes.submit(
            dispute: self.dispute,
            StripeContracts5.Issuing.Disputes.Request.SubmitHeaders(idempotencyKey: idempotencyKey),
            StripeContracts5.Issuing.Disputes.Request.Submit(expand: expand, metadata: metadata)
        )
    }
}
