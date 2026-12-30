public import Stripe_Contracts_8
public import Stripe_Types
public import Stripe_Types_5

extension Stripe.Path.Tax {
    public struct Settings: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.Tax {
    public var settings: Stripe.Path.Tax.Settings { .init(contract: contract) }
}

extension Stripe.Path.Tax.Settings {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.TaxSettings {
        try await self.contract.tax.settings.get(StripeContracts8.Tax.Settings.Request.GetQuery(expand: expand))
    }

    public func update(
        defaults: StripeContracts8.Tax.Settings.Request.Update.Defaults? = nil,
        expand: [String]? = nil,
        headOffice: StripeContracts8.Tax.Settings.Request.Update.HeadOffice? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.TaxSettings {
        try await self.contract.tax.settings.update(
            StripeContracts8.Tax.Settings.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts8.Tax.Settings.Request.Update(defaults: defaults, expand: expand, headOffice: headOffice)
        )
    }
}
