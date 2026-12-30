public import Stripe_Calls_1
public import Stripe_Contracts_4
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path {
    public struct Dispute: Sendable {
        package let contract: StripeContracts.API
        package let dispute: String
    }
}

extension Stripe.Path {
    public func dispute(_ dispute: String) -> Stripe.Path.Dispute { .init(contract: contract, dispute: dispute) }
}

extension Stripe.Path.Dispute {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.Dispute {
        try await self.contract.disputes.get(dispute: self.dispute, StripeContracts4.Disputes.Request.GetQuery(expand: expand))
    }

    public func update(
        evidence: StripeContracts4.Disputes.Request.Update.Evidence? = nil,
        expand: [String]? = nil,
        intendedSubmissionMethod: StripeContracts4.Disputes.Request.Update.IntendedSubmissionMethod? = nil,
        metadata: Stripe.Change<[String: String]>? = nil,
        submit: Bool? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.Dispute {
        try await self.contract.disputes.update(
            dispute: self.dispute,
            StripeContracts4.Disputes.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts4.Disputes.Request.Update(evidence: evidence, expand: expand, intendedSubmissionMethod: intendedSubmissionMethod, metadata: metadata, submit: submit)
        )
    }

    public func close(expand: [String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.Dispute {
        try await self.contract.disputes.close(
            dispute: self.dispute,
            StripeContracts4.Disputes.Request.CloseHeaders(idempotencyKey: idempotencyKey),
            StripeContracts4.Disputes.Request.Close(expand: expand)
        )
    }
}
