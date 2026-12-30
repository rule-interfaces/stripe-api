public import Stripe_Contracts_5
public import Stripe_Types
public import Stripe_Types_6

extension Stripe.Path.Issuing {
    public struct Cardholder: Sendable {
        package let contract: StripeContracts.API
        package let cardholder: String
    }
}

extension Stripe.Path.Issuing {
    public func cardholder(_ cardholder: String) -> Stripe.Path.Issuing.Cardholder { .init(contract: contract, cardholder: cardholder) }
}

extension Stripe.Path.Issuing.Cardholder {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.IssuingCardholder {
        try await self.contract.issuing.cardholders.get(cardholder: self.cardholder, StripeContracts5.Issuing.Cardholders.Request.GetQuery(expand: expand))
    }

    public func update(
        billing: StripeContracts5.Issuing.Cardholders.Request.Update.Billing? = nil,
        company: StripeContracts5.Issuing.Cardholders.Request.Update.Company? = nil,
        email: String? = nil,
        expand: [String]? = nil,
        individual: StripeContracts5.Issuing.Cardholders.Request.Update.Individual? = nil,
        metadata: [String: String]? = nil,
        phoneNumber: String? = nil,
        preferredLocales: [StripeContracts5.Issuing.Cardholders.Request.Update.PreferredLocales]? = nil,
        spendingControls: StripeContracts5.Issuing.Cardholders.Request.Update.SpendingControls? = nil,
        status: StripeContracts5.Issuing.Cardholders.Request.Update.Status? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.IssuingCardholder {
        try await self.contract.issuing.cardholders.update(
            cardholder: self.cardholder,
            StripeContracts5.Issuing.Cardholders.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts5.Issuing.Cardholders.Request.Update(
                billing: billing,
                company: company,
                email: email,
                expand: expand,
                individual: individual,
                metadata: metadata,
                phoneNumber: phoneNumber,
                preferredLocales: preferredLocales,
                spendingControls: spendingControls,
                status: status
            )
        )
    }
}
