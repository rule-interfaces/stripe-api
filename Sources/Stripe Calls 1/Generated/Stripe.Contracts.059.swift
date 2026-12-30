public import Stripe_Contracts_3
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path {
    public struct CustomerSessions: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var customerSessions: Stripe.Path.CustomerSessions { .init(contract: contract) }
}

extension Stripe.Path.CustomerSessions {
    public func create(
        components: StripeContracts3.CustomerSessions.Request.Create.Components,
        customer: String? = nil,
        customerAccount: String? = nil,
        expand: [String]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.CustomerSession {
        try await self.contract.customerSessions.create(
            StripeContracts3.CustomerSessions.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts3.CustomerSessions.Request.Create(components: components, customer: customer, customerAccount: customerAccount, expand: expand)
        )
    }
}
