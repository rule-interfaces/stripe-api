public import Stripe_Calls_1
public import Stripe_Contracts_8
public import Stripe_Types
public import Stripe_Types_5

extension Stripe.Path {
    public struct TaxRate: Sendable {
        package let contract: StripeContracts.API
        package let taxRate: String
    }
}

extension Stripe.Path {
    public func taxRate(_ taxRate: String) -> Stripe.Path.TaxRate { .init(contract: contract, taxRate: taxRate) }
}

extension Stripe.Path.TaxRate {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.TaxRate {
        try await self.contract.taxRates.get(taxRate: self.taxRate, StripeContracts8.TaxRates.Request.GetQuery(expand: expand))
    }

    public func update(
        active: Bool? = nil,
        country: String? = nil,
        description: String? = nil,
        displayName: String? = nil,
        expand: [String]? = nil,
        jurisdiction: String? = nil,
        metadata: Stripe.Change<[String: String]>? = nil,
        state: String? = nil,
        taxType: StripeContracts8.TaxRates.Request.Update.TaxType? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.TaxRate {
        try await self.contract.taxRates.update(
            taxRate: self.taxRate,
            StripeContracts8.TaxRates.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts8.TaxRates.Request.Update(
                active: active,
                country: country,
                description: description,
                displayName: displayName,
                expand: expand,
                jurisdiction: jurisdiction,
                metadata: metadata,
                state: state,
                taxType: taxType
            )
        )
    }
}
