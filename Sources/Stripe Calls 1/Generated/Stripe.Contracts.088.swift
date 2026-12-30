public import Stripe_Contracts_4
public import Stripe_Types
public import Stripe_Types_6

extension Stripe.Path.Identity {
    public struct VerificationSessions: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.Identity {
    public var verificationSessions: Stripe.Path.Identity.VerificationSessions { .init(contract: contract) }
}

extension Stripe.Path.Identity.VerificationSessions {
    public func list(
        clientReferenceId: String? = nil,
        created: StripeContracts4.Identity.VerificationSessions.Request.ListQuery.Created? = nil,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        relatedCustomer: String? = nil,
        relatedCustomerAccount: String? = nil,
        startingAfter: String? = nil,
        status: StripeContracts4.Identity.VerificationSessions.Request.ListQuery.Status? = nil
    ) async throws(Stripe.Failure) -> StripeContracts4.Identity.VerificationSessions.Reply.List {
        try await self.contract.identity.verificationSessions.list(
            StripeContracts4.Identity.VerificationSessions.Request.ListQuery(
                clientReferenceId: clientReferenceId,
                created: created,
                endingBefore: endingBefore,
                expand: expand,
                limit: limit,
                relatedCustomer: relatedCustomer,
                relatedCustomerAccount: relatedCustomerAccount,
                startingAfter: startingAfter,
                status: status
            )
        )
    }

    public func create(
        clientReferenceId: String? = nil,
        expand: [String]? = nil,
        metadata: [String: String]? = nil,
        options: StripeContracts4.Identity.VerificationSessions.Request.Create.Options? = nil,
        providedDetails: StripeContracts4.Identity.VerificationSessions.Request.Create.ProvidedDetails? = nil,
        relatedCustomer: String? = nil,
        relatedCustomerAccount: String? = nil,
        relatedPerson: StripeContracts4.Identity.VerificationSessions.Request.Create.RelatedPerson? = nil,
        returnUrl: String? = nil,
        type: StripeContracts4.Identity.VerificationSessions.Request.Create.TypeValue? = nil,
        verificationFlow: String? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.IdentityVerificationSession {
        try await self.contract.identity.verificationSessions.create(
            StripeContracts4.Identity.VerificationSessions.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts4.Identity.VerificationSessions.Request.Create(
                clientReferenceId: clientReferenceId,
                expand: expand,
                metadata: metadata,
                options: options,
                providedDetails: providedDetails,
                relatedCustomer: relatedCustomer,
                relatedCustomerAccount: relatedCustomerAccount,
                relatedPerson: relatedPerson,
                returnUrl: returnUrl,
                type: type,
                verificationFlow: verificationFlow
            )
        )
    }
}
