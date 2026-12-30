import Stripe_Contracts_2
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path.Billing {
    public struct CreditGrant: Sendable {
        package let contract: StripeContracts.API
        package let id: String
    }
}

extension Stripe.Path.Billing {
    public func creditGrant(_ id: String) -> Stripe.Path.Billing.CreditGrant { .init(contract: contract, id: id) }
}

extension Stripe.Path.Billing.CreditGrant {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.BillingCreditGrant {
        try await self.contract.billing.creditGrants.get(id: self.id, StripeContracts2.Billing.CreditGrants.Request.GetQuery(expand: expand))
    }

    public func update(
        expand: [String]? = nil,
        expiresAt: Stripe.Change<Int64>? = nil,
        metadata: [String: String]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.BillingCreditGrant {
        try await self.contract.billing.creditGrants.update(
            id: self.id,
            StripeContracts2.Billing.CreditGrants.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts2.Billing.CreditGrants.Request.Update(expand: expand, expiresAt: expiresAt, metadata: metadata)
        )
    }

    public func expire(expand: [String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.BillingCreditGrant {
        try await self.contract.billing.creditGrants.expire(
            id: self.id,
            StripeContracts2.Billing.CreditGrants.Request.ExpireHeaders(idempotencyKey: idempotencyKey),
            StripeContracts2.Billing.CreditGrants.Request.Expire(expand: expand)
        )
    }

    public func void(expand: [String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.BillingCreditGrant {
        try await self.contract.billing.creditGrants.void(
            id: self.id,
            StripeContracts2.Billing.CreditGrants.Request.VoidHeaders(idempotencyKey: idempotencyKey),
            StripeContracts2.Billing.CreditGrants.Request.Void(expand: expand)
        )
    }
}
