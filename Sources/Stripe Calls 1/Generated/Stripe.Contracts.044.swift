public import Stripe_Contracts_3
public import Stripe_Types

extension Stripe.Path.Checkout {
    public struct Session: Sendable {
        package let contract: StripeContracts.API
        package let session: String
    }
}

extension Stripe.Path.Checkout {
    public func session(_ session: String) -> Stripe.Path.Checkout.Session { .init(contract: contract, session: session) }
}

extension Stripe.Path.Checkout.Session {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.CheckoutSession {
        try await self.contract.checkout.sessions.get(session: self.session, StripeContracts3.Checkout.Sessions.Request.GetQuery(expand: expand))
    }

    public func update(
        collectedInformation: StripeContracts3.Checkout.Sessions.Request.Update.CollectedInformation? = nil,
        expand: [String]? = nil,
        lineItems: [StripeContracts3.Checkout.Sessions.Request.Update.LineItems]? = nil,
        metadata: Stripe.Change<[String: String]>? = nil,
        paymentIntentData: StripeContracts3.Checkout.Sessions.Request.Update.PaymentIntentData? = nil,
        shippingOptions: Stripe.Change<[StripeContracts3.Checkout.Sessions.Request.Update.ShippingOptions]>? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.CheckoutSession {
        try await self.contract.checkout.sessions.update(
            session: self.session,
            StripeContracts3.Checkout.Sessions.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts3.Checkout.Sessions.Request.Update(
                collectedInformation: collectedInformation,
                expand: expand,
                lineItems: lineItems,
                metadata: metadata,
                paymentIntentData: paymentIntentData,
                shippingOptions: shippingOptions
            )
        )
    }

    public func expire(expand: [String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.CheckoutSession {
        try await self.contract.checkout.sessions.expire(
            session: self.session,
            StripeContracts3.Checkout.Sessions.Request.ExpireHeaders(idempotencyKey: idempotencyKey),
            StripeContracts3.Checkout.Sessions.Request.Expire(expand: expand)
        )
    }
}
