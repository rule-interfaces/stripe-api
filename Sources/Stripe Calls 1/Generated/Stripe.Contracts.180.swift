public import Stripe_Contracts_8
public import Stripe_Types
public import Stripe_Types_6

extension Stripe.Path.Tax {
    public struct Registration: Sendable {
        package let contract: StripeContracts.API
        package let id: String
    }
}

extension Stripe.Path.Tax {
    public func registration(_ id: String) -> Stripe.Path.Tax.Registration { .init(contract: contract, id: id) }
}

extension Stripe.Path.Tax.Registration {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.TaxRegistration {
        try await self.contract.tax.registrations.get(id: self.id, StripeContracts8.Tax.Registrations.Request.GetQuery(expand: expand))
    }

    public func update(
        activeFrom: StripeContracts8.Tax.Registrations.Request.Update.ActiveFrom? = nil,
        expand: [String]? = nil,
        expiresAt: Stripe.Change<StripeContracts8.Tax.Registrations.Request.Update.ExpiresAt>? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.TaxRegistration {
        try await self.contract.tax.registrations.update(
            id: self.id,
            StripeContracts8.Tax.Registrations.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts8.Tax.Registrations.Request.Update(activeFrom: activeFrom, expand: expand, expiresAt: expiresAt)
        )
    }
}
