import Stripe_Contracts_5
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path.Issuing {
    public struct Authorization: Sendable {
        package let contract: StripeContracts.API
        package let authorization: String
    }
}

extension Stripe.Path.Issuing {
    public func authorization(_ authorization: String) -> Stripe.Path.Issuing.Authorization { .init(contract: contract, authorization: authorization) }
}

extension Stripe.Path.Issuing.Authorization {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.IssuingAuthorization {
        try await self.contract.issuing.authorizations.get(authorization: self.authorization, StripeContracts5.Issuing.Authorizations.Request.GetQuery(expand: expand))
    }

    public func update(expand: [String]? = nil, metadata: Stripe.Change<[String: String]>? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.IssuingAuthorization {
        try await self.contract.issuing.authorizations.update(
            authorization: self.authorization,
            StripeContracts5.Issuing.Authorizations.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts5.Issuing.Authorizations.Request.Update(expand: expand, metadata: metadata)
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func approve(
        amount: Int64? = nil,
        expand: [String]? = nil,
        metadata: Stripe.Change<[String: String]>? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.IssuingAuthorization {
        try await self.contract.issuing.authorizations.approve(
            authorization: self.authorization,
            StripeContracts5.Issuing.Authorizations.Request.ApproveHeaders(idempotencyKey: idempotencyKey),
            StripeContracts5.Issuing.Authorizations.Request.Approve(amount: amount, expand: expand, metadata: metadata)
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func decline(expand: [String]? = nil, metadata: Stripe.Change<[String: String]>? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.IssuingAuthorization {
        try await self.contract.issuing.authorizations.decline(
            authorization: self.authorization,
            StripeContracts5.Issuing.Authorizations.Request.DeclineHeaders(idempotencyKey: idempotencyKey),
            StripeContracts5.Issuing.Authorizations.Request.Decline(expand: expand, metadata: metadata)
        )
    }
}
