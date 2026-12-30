public import Stripe_Calls_1
public import Stripe_Contracts_3
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path.Charge {
    public struct Dispute: Sendable {
        package let contract: StripeContracts.API
        package let charge: String
    }
}

extension Stripe.Path.Charge {
    public var dispute: Stripe.Path.Charge.Dispute { .init(contract: contract, charge: charge) }
}

extension Stripe.Path.Charge.Dispute {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.Dispute {
        try await self.contract.charges.dispute.get(charge: self.charge, StripeContracts3.Charges.Dispute.Request.GetQuery(expand: expand))
    }

    public func update(
        evidence: StripeContracts3.Charges.Dispute.Request.Update.Evidence? = nil,
        expand: [String]? = nil,
        intendedSubmissionMethod: StripeContracts3.Charges.Dispute.Request.Update.IntendedSubmissionMethod? = nil,
        metadata: Stripe.Change<[String: String]>? = nil,
        submit: Bool? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.Dispute {
        try await self.contract.charges.dispute.update(
            charge: self.charge,
            StripeContracts3.Charges.Dispute.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts3.Charges.Dispute.Request.Update(evidence: evidence, expand: expand, intendedSubmissionMethod: intendedSubmissionMethod, metadata: metadata, submit: submit)
        )
    }
}
