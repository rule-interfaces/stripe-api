public import Stripe_Contracts_3
public import Stripe_Types
public import Stripe_Types_6

extension Stripe.Path.BillingPortal {
    public struct Configuration: Sendable {
        package let contract: StripeContracts.API
        package let configuration: String
    }
}

extension Stripe.Path.BillingPortal {
    public func configuration(_ configuration: String) -> Stripe.Path.BillingPortal.Configuration { .init(contract: contract, configuration: configuration) }
}

extension Stripe.Path.BillingPortal.Configuration {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.BillingPortalConfiguration {
        try await self.contract.billingPortal.configurations.get(configuration: self.configuration, StripeContracts3.BillingPortal.Configurations.Request.GetQuery(expand: expand))
    }

    public func update(
        active: Bool? = nil,
        businessProfile: StripeContracts3.BillingPortal.Configurations.Request.Update.BusinessProfile? = nil,
        defaultReturnUrl: Stripe.Change<String>? = nil,
        expand: [String]? = nil,
        features: StripeContracts3.BillingPortal.Configurations.Request.Update.Features? = nil,
        loginPage: StripeContracts3.BillingPortal.Configurations.Request.Update.LoginPage? = nil,
        metadata: Stripe.Change<[String: String]>? = nil,
        name: Stripe.Change<String>? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.BillingPortalConfiguration {
        try await self.contract.billingPortal.configurations.update(
            configuration: self.configuration,
            StripeContracts3.BillingPortal.Configurations.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts3.BillingPortal.Configurations.Request.Update(
                active: active,
                businessProfile: businessProfile,
                defaultReturnUrl: defaultReturnUrl,
                expand: expand,
                features: features,
                loginPage: loginPage,
                metadata: metadata,
                name: name
            )
        )
    }
}
