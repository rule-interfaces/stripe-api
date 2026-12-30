public import Stripe_Calls_1
import Stripe_Contracts_6
public import Stripe_Types
public import Stripe_Types_5

extension Stripe.Path {
    public struct PaymentMethodDomain: Sendable {
        package let contract: StripeContracts.API
        package let paymentMethodDomain: String
    }
}

extension Stripe.Path {
    public func paymentMethodDomain(_ paymentMethodDomain: String) -> Stripe.Path.PaymentMethodDomain { .init(contract: contract, paymentMethodDomain: paymentMethodDomain) }
}

extension Stripe.Path.PaymentMethodDomain {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.PaymentMethodDomain {
        try await self.contract.paymentMethodDomains.get(paymentMethodDomain: self.paymentMethodDomain, StripeContracts6.PaymentMethodDomains.Request.GetQuery(expand: expand))
    }

    public func update(enabled: Bool? = nil, expand: [String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.PaymentMethodDomain {
        try await self.contract.paymentMethodDomains.update(
            paymentMethodDomain: self.paymentMethodDomain,
            StripeContracts6.PaymentMethodDomains.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts6.PaymentMethodDomains.Request.Update(enabled: enabled, expand: expand)
        )
    }

    public func validate(expand: [String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.PaymentMethodDomain {
        try await self.contract.paymentMethodDomains.validate(
            paymentMethodDomain: self.paymentMethodDomain,
            StripeContracts6.PaymentMethodDomains.Request.ValidateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts6.PaymentMethodDomains.Request.Validate(expand: expand)
        )
    }
}
