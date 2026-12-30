public import Stripe_Calls_1
public import Stripe_Contracts_7
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path {
    public struct SetupIntent: Sendable {
        package let contract: StripeContracts.API
        package let intent: String
    }
}

extension Stripe.Path {
    public func setupIntent(_ intent: String) -> Stripe.Path.SetupIntent { .init(contract: contract, intent: intent) }
}

extension Stripe.Path.SetupIntent {
    public func get(clientSecret: String? = nil, expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.SetupIntent {
        try await self.contract.setupIntents.get(intent: self.intent, StripeContracts7.SetupIntents.Request.GetQuery(clientSecret: clientSecret, expand: expand))
    }

    public func update(
        allowedPaymentMethodTypes: Stripe.Change<[StripeContracts7.SetupIntents.Request.Update.AllowedPaymentMethodTypes]>? = nil,
        attachToSelf: Bool? = nil,
        customer: String? = nil,
        customerAccount: String? = nil,
        description: String? = nil,
        excludedPaymentMethodTypes: Stripe.Change<[StripeContracts7.SetupIntents.Request.Update.ExcludedPaymentMethodTypes]>? = nil,
        expand: [String]? = nil,
        flowDirections: [StripeContracts7.SetupIntents.Request.Update.FlowDirections]? = nil,
        metadata: Stripe.Change<[String: String]>? = nil,
        paymentMethod: String? = nil,
        paymentMethodConfiguration: String? = nil,
        paymentMethodData: StripeContracts7.SetupIntents.Request.Update.PaymentMethodData? = nil,
        paymentMethodOptions: StripeContracts7.SetupIntents.Request.Update.PaymentMethodOptions? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.SetupIntent {
        try await self.contract.setupIntents.update(
            intent: self.intent,
            StripeContracts7.SetupIntents.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts7.SetupIntents.Request.Update(
                allowedPaymentMethodTypes: allowedPaymentMethodTypes,
                attachToSelf: attachToSelf,
                customer: customer,
                customerAccount: customerAccount,
                description: description,
                excludedPaymentMethodTypes: excludedPaymentMethodTypes,
                expand: expand,
                flowDirections: flowDirections,
                metadata: metadata,
                paymentMethod: paymentMethod,
                paymentMethodConfiguration: paymentMethodConfiguration,
                paymentMethodData: paymentMethodData,
                paymentMethodOptions: paymentMethodOptions
            )
        )
    }

    public func cancel(
        cancellationReason: StripeContracts7.SetupIntents.Request.Cancel.CancellationReason? = nil,
        expand: [String]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.SetupIntent {
        try await self.contract.setupIntents.cancel(
            intent: self.intent,
            StripeContracts7.SetupIntents.Request.CancelHeaders(idempotencyKey: idempotencyKey),
            StripeContracts7.SetupIntents.Request.Cancel(cancellationReason: cancellationReason, expand: expand)
        )
    }

    public func confirm(
        allowedPaymentMethodTypes: [StripeContracts7.SetupIntents.Request.Confirm.AllowedPaymentMethodTypes]? = nil,
        clientSecret: String? = nil,
        confirmationToken: String? = nil,
        expand: [String]? = nil,
        mandateData: Stripe.Change<StripeContracts7.SetupIntents.Request.Confirm.MandateData>? = nil,
        paymentMethod: String? = nil,
        paymentMethodData: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodData? = nil,
        paymentMethodOptions: StripeContracts7.SetupIntents.Request.Confirm.PaymentMethodOptions? = nil,
        radarOptions: StripeContracts7.SetupIntents.Request.Confirm.RadarOptions? = nil,
        returnUrl: String? = nil,
        useStripeSdk: Bool? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.SetupIntent {
        try await self.contract.setupIntents.confirm(
            intent: self.intent,
            StripeContracts7.SetupIntents.Request.ConfirmHeaders(idempotencyKey: idempotencyKey),
            StripeContracts7.SetupIntents.Request.Confirm(
                allowedPaymentMethodTypes: allowedPaymentMethodTypes,
                clientSecret: clientSecret,
                confirmationToken: confirmationToken,
                expand: expand,
                mandateData: mandateData,
                paymentMethod: paymentMethod,
                paymentMethodData: paymentMethodData,
                paymentMethodOptions: paymentMethodOptions,
                radarOptions: radarOptions,
                returnUrl: returnUrl,
                useStripeSdk: useStripeSdk
            )
        )
    }

    public func verifyMicrodeposits(
        amounts: [Int64]? = nil,
        clientSecret: String? = nil,
        descriptorCode: String? = nil,
        expand: [String]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.SetupIntent {
        try await self.contract.setupIntents.verifyMicrodeposits(
            intent: self.intent,
            StripeContracts7.SetupIntents.Request.VerifyMicrodepositsHeaders(idempotencyKey: idempotencyKey),
            StripeContracts7.SetupIntents.Request.VerifyMicrodeposits(amounts: amounts, clientSecret: clientSecret, descriptorCode: descriptorCode, expand: expand)
        )
    }
}
