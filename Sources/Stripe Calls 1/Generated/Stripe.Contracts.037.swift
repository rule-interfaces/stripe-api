public import Stripe_Contracts_3
public import Stripe_Types
public import Stripe_Types_6

extension Stripe.Path.BillingPortal {
    public struct Configurations: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.BillingPortal {
    public var configurations: Stripe.Path.BillingPortal.Configurations { .init(contract: contract) }
}

extension Stripe.Path.BillingPortal.Configurations {
    public func list(
        active: Bool? = nil,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        isDefault: Bool? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts3.BillingPortal.Configurations.Reply.List {
        try await self.contract.billingPortal.configurations.list(
            StripeContracts3.BillingPortal.Configurations.Request.ListQuery(
                active: active,
                endingBefore: endingBefore,
                expand: expand,
                isDefault: isDefault,
                limit: limit,
                startingAfter: startingAfter
            )
        )
    }

    public func create(
        features: StripeContracts3.BillingPortal.Configurations.Request.Create.Features,
        businessProfile: StripeContracts3.BillingPortal.Configurations.Request.Create.BusinessProfile? = nil,
        defaultReturnUrl: Stripe.Change<String>? = nil,
        expand: [String]? = nil,
        loginPage: StripeContracts3.BillingPortal.Configurations.Request.Create.LoginPage? = nil,
        metadata: [String: String]? = nil,
        name: Stripe.Change<String>? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.BillingPortalConfiguration {
        try await self.contract.billingPortal.configurations.create(
            StripeContracts3.BillingPortal.Configurations.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts3.BillingPortal.Configurations.Request.Create(
                features: features,
                businessProfile: businessProfile,
                defaultReturnUrl: defaultReturnUrl,
                expand: expand,
                loginPage: loginPage,
                metadata: metadata,
                name: name
            )
        )
    }
}
