public import Stripe_Contracts_9
public import Stripe_Types
public import Stripe_Types_5

extension Stripe.Path.TestHelpers.Issuing {
    public struct PersonalizationDesign: Sendable {
        package let contract: StripeContracts.API
        package let personalizationDesign: String
    }
}

extension Stripe.Path.TestHelpers.Issuing {
    public func personalizationDesign(_ personalizationDesign: String) -> Stripe.Path.TestHelpers.Issuing.PersonalizationDesign {
        .init(contract: contract, personalizationDesign: personalizationDesign)
    }
}

extension Stripe.Path.TestHelpers.Issuing.PersonalizationDesign {
    public func activate(expand: [String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.IssuingPersonalizationDesign {
        try await self.contract.testHelpers.issuing.personalizationDesigns.activate(
            personalizationDesign: self.personalizationDesign,
            StripeContracts9.TestHelpers.Issuing.PersonalizationDesigns.Request.ActivateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts9.TestHelpers.Issuing.PersonalizationDesigns.Request.Activate(expand: expand)
        )
    }

    public func deactivate(expand: [String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.IssuingPersonalizationDesign {
        try await self.contract.testHelpers.issuing.personalizationDesigns.deactivate(
            personalizationDesign: self.personalizationDesign,
            StripeContracts9.TestHelpers.Issuing.PersonalizationDesigns.Request.DeactivateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts9.TestHelpers.Issuing.PersonalizationDesigns.Request.Deactivate(expand: expand)
        )
    }

    public func reject(
        rejectionReasons: StripeContracts9.TestHelpers.Issuing.PersonalizationDesigns.Request.Reject.RejectionReasons,
        expand: [String]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.IssuingPersonalizationDesign {
        try await self.contract.testHelpers.issuing.personalizationDesigns.reject(
            personalizationDesign: self.personalizationDesign,
            StripeContracts9.TestHelpers.Issuing.PersonalizationDesigns.Request.RejectHeaders(idempotencyKey: idempotencyKey),
            StripeContracts9.TestHelpers.Issuing.PersonalizationDesigns.Request.Reject(rejectionReasons: rejectionReasons, expand: expand)
        )
    }
}
