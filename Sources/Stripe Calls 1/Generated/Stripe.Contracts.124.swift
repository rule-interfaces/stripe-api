public import Stripe_Contracts_6
public import Stripe_Types
public import Stripe_Types_5

extension Stripe.Path {
    public struct PaymentMethodDomains: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var paymentMethodDomains: Stripe.Path.PaymentMethodDomains { .init(contract: contract) }
}

extension Stripe.Path.PaymentMethodDomains {
    public func list(
        domainName: String? = nil,
        enabled: Bool? = nil,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts6.PaymentMethodDomains.Reply.List {
        try await self.contract.paymentMethodDomains.list(
            StripeContracts6.PaymentMethodDomains.Request.ListQuery(domainName: domainName, enabled: enabled, endingBefore: endingBefore, expand: expand, limit: limit, startingAfter: startingAfter)
        )
    }

    public func create(domainName: String, enabled: Bool? = nil, expand: [String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.PaymentMethodDomain {
        try await self.contract.paymentMethodDomains.create(
            StripeContracts6.PaymentMethodDomains.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts6.PaymentMethodDomains.Request.Create(domainName: domainName, enabled: enabled, expand: expand)
        )
    }
}
