public import Stripe_Contracts_4
public import Stripe_Types
public import Stripe_Types_6

extension Stripe.Path.Identity {
    public struct Session: Sendable {
        package let contract: StripeContracts.API
        package let session: String
    }
}

extension Stripe.Path.Identity {
    public func session(_ session: String) -> Stripe.Path.Identity.Session { .init(contract: contract, session: session) }
}

extension Stripe.Path.Identity.Session {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.IdentityVerificationSession {
        try await self.contract.identity.verificationSessions.get(session: self.session, StripeContracts4.Identity.VerificationSessions.Request.GetQuery(expand: expand))
    }

    public func update(
        expand: [String]? = nil,
        metadata: [String: String]? = nil,
        options: StripeContracts4.Identity.VerificationSessions.Request.Update.Options? = nil,
        providedDetails: StripeContracts4.Identity.VerificationSessions.Request.Update.ProvidedDetails? = nil,
        type: StripeContracts4.Identity.VerificationSessions.Request.Update.TypeValue? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.IdentityVerificationSession {
        try await self.contract.identity.verificationSessions.update(
            session: self.session,
            StripeContracts4.Identity.VerificationSessions.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts4.Identity.VerificationSessions.Request.Update(expand: expand, metadata: metadata, options: options, providedDetails: providedDetails, type: type)
        )
    }

    public func cancel(expand: [String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.IdentityVerificationSession {
        try await self.contract.identity.verificationSessions.cancel(
            session: self.session,
            StripeContracts4.Identity.VerificationSessions.Request.CancelHeaders(idempotencyKey: idempotencyKey),
            StripeContracts4.Identity.VerificationSessions.Request.Cancel(expand: expand)
        )
    }

    public func redact(expand: [String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.IdentityVerificationSession {
        try await self.contract.identity.verificationSessions.redact(
            session: self.session,
            StripeContracts4.Identity.VerificationSessions.Request.RedactHeaders(idempotencyKey: idempotencyKey),
            StripeContracts4.Identity.VerificationSessions.Request.Redact(expand: expand)
        )
    }
}
