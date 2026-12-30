public import Stripe_Calls_1
import Stripe_Contracts_9
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path.ThreeDSecure {
    public struct Authentication: Sendable {
        package let contract: StripeContracts.API
        package let authentication: String
    }
}

extension Stripe.Path.ThreeDSecure {
    public func authentication(_ authentication: String) -> Stripe.Path.ThreeDSecure.Authentication { .init(contract: contract, authentication: authentication) }
}

extension Stripe.Path.ThreeDSecure.Authentication {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.ThreeDSecureAuthentication {
        try await self.contract.threeDSecure.authentications.get(authentication: self.authentication, StripeContracts9.ThreeDSecure.Authentications.Request.GetQuery(expand: expand))
    }

    public func cancel(expand: [String]? = nil, metadata: Stripe.Change<[String: String]>? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.ThreeDSecureAuthentication {
        try await self.contract.threeDSecure.authentications.cancel(
            authentication: self.authentication,
            StripeContracts9.ThreeDSecure.Authentications.Request.CancelHeaders(idempotencyKey: idempotencyKey),
            StripeContracts9.ThreeDSecure.Authentications.Request.Cancel(expand: expand, metadata: metadata)
        )
    }

    public func submit(
        expand: [String]? = nil,
        fingerprintingResult: String? = nil,
        metadata: Stripe.Change<[String: String]>? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.ThreeDSecureAuthentication {
        try await self.contract.threeDSecure.authentications.submit(
            authentication: self.authentication,
            StripeContracts9.ThreeDSecure.Authentications.Request.SubmitHeaders(idempotencyKey: idempotencyKey),
            StripeContracts9.ThreeDSecure.Authentications.Request.Submit(expand: expand, fingerprintingResult: fingerprintingResult, metadata: metadata)
        )
    }
}
