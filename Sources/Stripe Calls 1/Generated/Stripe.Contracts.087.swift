public import Stripe_Contracts_4
public import Stripe_Types

extension Stripe.Path.Identity {
    public struct VerificationReports: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.Identity {
    public var verificationReports: Stripe.Path.Identity.VerificationReports { .init(contract: contract) }
}

extension Stripe.Path.Identity.VerificationReports {
    public func list(
        clientReferenceId: String? = nil,
        created: StripeContracts4.Identity.VerificationReports.Request.ListQuery.Created? = nil,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil,
        type: StripeContracts4.Identity.VerificationReports.Request.ListQuery.TypeValue? = nil,
        verificationSession: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts4.Identity.VerificationReports.Reply.List {
        try await self.contract.identity.verificationReports.list(
            StripeContracts4.Identity.VerificationReports.Request.ListQuery(
                clientReferenceId: clientReferenceId,
                created: created,
                endingBefore: endingBefore,
                expand: expand,
                limit: limit,
                startingAfter: startingAfter,
                type: type,
                verificationSession: verificationSession
            )
        )
    }
}
