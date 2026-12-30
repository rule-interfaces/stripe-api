public import Stripe_Contracts_9
public import Stripe_Types

extension Stripe.Path.TestHelpers {
    public struct ConfirmationTokens: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.TestHelpers {
    public var confirmationTokens: Stripe.Path.TestHelpers.ConfirmationTokens { .init(contract: contract) }
}

extension Stripe.Path.TestHelpers.ConfirmationTokens {
    public func create(
        expand: [String]? = nil,
        paymentMethod: String? = nil,
        paymentMethodData: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData? = nil,
        paymentMethodOptions: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodOptions? = nil,
        returnUrl: String? = nil,
        setupFutureUsage: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.SetupFutureUsage? = nil,
        shipping: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.Shipping? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.ConfirmationToken {
        try await self.contract.testHelpers.confirmationTokens.create(
            StripeContracts9.TestHelpers.ConfirmationTokens.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create(
                expand: expand,
                paymentMethod: paymentMethod,
                paymentMethodData: paymentMethodData,
                paymentMethodOptions: paymentMethodOptions,
                returnUrl: returnUrl,
                setupFutureUsage: setupFutureUsage,
                shipping: shipping
            )
        )
    }
}
