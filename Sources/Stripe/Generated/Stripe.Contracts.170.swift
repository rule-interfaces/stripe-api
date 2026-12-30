public import Stripe_Calls_1
public import Stripe_Contracts_6
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path {
    public struct PaymentMethod: Sendable {
        package let contract: StripeContracts.API
        package let paymentMethod: String
    }
}

extension Stripe.Path {
    public func paymentMethod(_ paymentMethod: String) -> Stripe.Path.PaymentMethod { .init(contract: contract, paymentMethod: paymentMethod) }
}

extension Stripe.Path.PaymentMethod {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.PaymentMethod {
        try await self.contract.paymentMethods.get(paymentMethod: self.paymentMethod, StripeContracts6.PaymentMethods.Request.GetQuery(expand: expand))
    }

    public func update(
        allowRedisplay: StripeContracts6.PaymentMethods.Request.Update.AllowRedisplay? = nil,
        billingDetails: StripeContracts6.PaymentMethods.Request.Update.BillingDetails? = nil,
        card: StripeContracts6.PaymentMethods.Request.Update.Card? = nil,
        expand: [String]? = nil,
        metadata: Stripe.Change<[String: String]>? = nil,
        usBankAccount: StripeContracts6.PaymentMethods.Request.Update.UsBankAccount? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.PaymentMethod {
        try await self.contract.paymentMethods.update(
            paymentMethod: self.paymentMethod,
            StripeContracts6.PaymentMethods.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts6.PaymentMethods.Request.Update(allowRedisplay: allowRedisplay, billingDetails: billingDetails, card: card, expand: expand, metadata: metadata, usBankAccount: usBankAccount)
        )
    }

    public func attach(customer: String? = nil, customerAccount: String? = nil, expand: [String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.PaymentMethod {
        try await self.contract.paymentMethods.attach(
            paymentMethod: self.paymentMethod,
            StripeContracts6.PaymentMethods.Request.AttachHeaders(idempotencyKey: idempotencyKey),
            StripeContracts6.PaymentMethods.Request.Attach(customer: customer, customerAccount: customerAccount, expand: expand)
        )
    }

    public func detach(expand: [String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.PaymentMethod {
        try await self.contract.paymentMethods.detach(
            paymentMethod: self.paymentMethod,
            StripeContracts6.PaymentMethods.Request.DetachHeaders(idempotencyKey: idempotencyKey),
            StripeContracts6.PaymentMethods.Request.Detach(expand: expand)
        )
    }
}
