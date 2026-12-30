public import Stripe_Contracts_3
public import Stripe_Types
public import Stripe_Types_6

extension Stripe.Path.BillingPortal {
    public struct Sessions: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.BillingPortal {
    public var sessions: Stripe.Path.BillingPortal.Sessions { .init(contract: contract) }
}

extension Stripe.Path.BillingPortal.Sessions {
    public func create(
        afterExpiration: StripeContracts3.BillingPortal.Sessions.Request.Create.AfterExpiration? = nil,
        configuration: String? = nil,
        customer: String? = nil,
        customerAccount: String? = nil,
        expand: [String]? = nil,
        flowData: StripeContracts3.BillingPortal.Sessions.Request.Create.FlowData? = nil,
        locale: StripeContracts3.BillingPortal.Sessions.Request.Create.Locale? = nil,
        onBehalfOf: String? = nil,
        returnUrl: String? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.BillingPortalSession {
        try await self.contract.billingPortal.sessions.create(
            StripeContracts3.BillingPortal.Sessions.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts3.BillingPortal.Sessions.Request.Create(
                afterExpiration: afterExpiration,
                configuration: configuration,
                customer: customer,
                customerAccount: customerAccount,
                expand: expand,
                flowData: flowData,
                locale: locale,
                onBehalfOf: onBehalfOf,
                returnUrl: returnUrl
            )
        )
    }
}
