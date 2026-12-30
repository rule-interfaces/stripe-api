public import Coder
public import ISO_4217
public import Stripe_Calls_1
public import Stripe_Contracts_5
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path {
    public struct PaymentIntent: Sendable {
        package let contract: StripeContracts.API
        package let intent: String
    }
}

extension Stripe.Path {
    public func paymentIntent(_ intent: String) -> Stripe.Path.PaymentIntent { .init(contract: contract, intent: intent) }
}

extension Stripe.Path.PaymentIntent {
    public func get(clientSecret: String? = nil, expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.PaymentIntent {
        try await self.contract.paymentIntents.get(intent: self.intent, StripeContracts5.PaymentIntents.Request.GetQuery(clientSecret: clientSecret, expand: expand))
    }

    public func update(
        allowedPaymentMethodTypes: [StripeContracts5.PaymentIntents.Request.Update.AllowedPaymentMethodTypes]? = nil,
        amount: Int64? = nil,
        amountDetails: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.AmountDetails>? = nil,
        applicationFeeAmount: Stripe.Change<Int64>? = nil,
        captureMethod: StripeContracts5.PaymentIntents.Request.Update.CaptureMethod? = nil,
        currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
        customer: String? = nil,
        customerAccount: String? = nil,
        description: String? = nil,
        excludedPaymentMethodTypes: Stripe.Change<[StripeContracts5.PaymentIntents.Request.Update.ExcludedPaymentMethodTypes]>? = nil,
        expand: [String]? = nil,
        hooks: StripeContracts5.PaymentIntents.Request.Update.Hooks? = nil,
        metadata: Stripe.Change<[String: String]>? = nil,
        paymentDetails: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.PaymentDetails>? = nil,
        paymentMethod: String? = nil,
        paymentMethodConfiguration: String? = nil,
        paymentMethodData: StripeContracts5.PaymentIntents.Request.Update.PaymentMethodData? = nil,
        paymentMethodOptions: Stripe.Looped<StripeContracts5.PaymentIntents.Request.Update.PaymentMethodOptions>? = nil,
        receiptEmail: Stripe.Change<String>? = nil,
        setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.SetupFutureUsage>? = nil,
        shipping: Stripe.Change<StripeContracts5.PaymentIntents.Request.Update.Shipping>? = nil,
        statementDescriptor: String? = nil,
        statementDescriptorSuffix: String? = nil,
        transferData: StripeContracts5.PaymentIntents.Request.Update.TransferData? = nil,
        transferGroup: String? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.PaymentIntent {
        try await self.contract.paymentIntents.update(
            intent: self.intent,
            StripeContracts5.PaymentIntents.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts5.PaymentIntents.Request.Update(
                allowedPaymentMethodTypes: allowedPaymentMethodTypes,
                amount: amount,
                amountDetails: amountDetails,
                applicationFeeAmount: applicationFeeAmount,
                captureMethod: captureMethod,
                currency: currency,
                customer: customer,
                customerAccount: customerAccount,
                description: description,
                excludedPaymentMethodTypes: excludedPaymentMethodTypes,
                expand: expand,
                hooks: hooks,
                metadata: metadata,
                paymentDetails: paymentDetails,
                paymentMethod: paymentMethod,
                paymentMethodConfiguration: paymentMethodConfiguration,
                paymentMethodData: paymentMethodData,
                paymentMethodOptions: paymentMethodOptions,
                receiptEmail: receiptEmail,
                setupFutureUsage: setupFutureUsage,
                shipping: shipping,
                statementDescriptor: statementDescriptor,
                statementDescriptorSuffix: statementDescriptorSuffix,
                transferData: transferData,
                transferGroup: transferGroup
            )
        )
    }

    public func applyCustomerBalance(
        amount: Int64? = nil,
        currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
        expand: [String]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.PaymentIntent {
        try await self.contract.paymentIntents.applyCustomerBalance(
            intent: self.intent,
            StripeContracts5.PaymentIntents.Request.ApplyCustomerBalanceHeaders(idempotencyKey: idempotencyKey),
            StripeContracts5.PaymentIntents.Request.ApplyCustomerBalance(amount: amount, currency: currency, expand: expand)
        )
    }

    public func cancel(
        cancellationReason: StripeContracts5.PaymentIntents.Request.Cancel.CancellationReason? = nil,
        expand: [String]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.PaymentIntent {
        try await self.contract.paymentIntents.cancel(
            intent: self.intent,
            StripeContracts5.PaymentIntents.Request.CancelHeaders(idempotencyKey: idempotencyKey),
            StripeContracts5.PaymentIntents.Request.Cancel(cancellationReason: cancellationReason, expand: expand)
        )
    }

    public func capture(
        amountDetails: StripeContracts5.PaymentIntents.Request.Capture.AmountDetails? = nil,
        amountToCapture: Int64? = nil,
        applicationFeeAmount: Int64? = nil,
        expand: [String]? = nil,
        finalCapture: Bool? = nil,
        hooks: StripeContracts5.PaymentIntents.Request.Capture.Hooks? = nil,
        metadata: Stripe.Change<[String: String]>? = nil,
        paymentDetails: Stripe.Change<StripeContracts5.PaymentIntents.Request.Capture.PaymentDetails>? = nil,
        statementDescriptor: String? = nil,
        statementDescriptorSuffix: String? = nil,
        transferData: StripeContracts5.PaymentIntents.Request.Capture.TransferData? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.PaymentIntent {
        try await self.contract.paymentIntents.capture(
            intent: self.intent,
            StripeContracts5.PaymentIntents.Request.CaptureHeaders(idempotencyKey: idempotencyKey),
            StripeContracts5.PaymentIntents.Request.Capture(
                amountDetails: amountDetails,
                amountToCapture: amountToCapture,
                applicationFeeAmount: applicationFeeAmount,
                expand: expand,
                finalCapture: finalCapture,
                hooks: hooks,
                metadata: metadata,
                paymentDetails: paymentDetails,
                statementDescriptor: statementDescriptor,
                statementDescriptorSuffix: statementDescriptorSuffix,
                transferData: transferData
            )
        )
    }

    public func confirm(
        allowedPaymentMethodTypes: [StripeContracts5.PaymentIntents.Request.Confirm.AllowedPaymentMethodTypes]? = nil,
        amountDetails: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.AmountDetails>? = nil,
        amountToConfirm: Int64? = nil,
        captureMethod: StripeContracts5.PaymentIntents.Request.Confirm.CaptureMethod? = nil,
        clientSecret: String? = nil,
        confirmationToken: String? = nil,
        errorOnRequiresAction: Bool? = nil,
        excludedPaymentMethodTypes: Stripe.Change<[StripeContracts5.PaymentIntents.Request.Confirm.ExcludedPaymentMethodTypes]>? = nil,
        expand: [String]? = nil,
        hooks: StripeContracts5.PaymentIntents.Request.Confirm.Hooks? = nil,
        mandate: String? = nil,
        mandateData: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.MandateData>? = nil,
        offSession: StripeContracts5.PaymentIntents.Request.Confirm.OffSession? = nil,
        paymentDetails: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.PaymentDetails>? = nil,
        paymentMethod: String? = nil,
        paymentMethodData: StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodData? = nil,
        paymentMethodOptions: Stripe.Looped<StripeContracts5.PaymentIntents.Request.Confirm.PaymentMethodOptions>? = nil,
        radarOptions: StripeContracts5.PaymentIntents.Request.Confirm.RadarOptions? = nil,
        receiptEmail: Stripe.Change<String>? = nil,
        returnUrl: String? = nil,
        setupFutureUsage: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.SetupFutureUsage>? = nil,
        shipping: Stripe.Change<StripeContracts5.PaymentIntents.Request.Confirm.Shipping>? = nil,
        useStripeSdk: Bool? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.PaymentIntent {
        try await self.contract.paymentIntents.confirm(
            intent: self.intent,
            StripeContracts5.PaymentIntents.Request.ConfirmHeaders(idempotencyKey: idempotencyKey),
            StripeContracts5.PaymentIntents.Request.Confirm(
                allowedPaymentMethodTypes: allowedPaymentMethodTypes,
                amountDetails: amountDetails,
                amountToConfirm: amountToConfirm,
                captureMethod: captureMethod,
                clientSecret: clientSecret,
                confirmationToken: confirmationToken,
                errorOnRequiresAction: errorOnRequiresAction,
                excludedPaymentMethodTypes: excludedPaymentMethodTypes,
                expand: expand,
                hooks: hooks,
                mandate: mandate,
                mandateData: mandateData,
                offSession: offSession,
                paymentDetails: paymentDetails,
                paymentMethod: paymentMethod,
                paymentMethodData: paymentMethodData,
                paymentMethodOptions: paymentMethodOptions,
                radarOptions: radarOptions,
                receiptEmail: receiptEmail,
                returnUrl: returnUrl,
                setupFutureUsage: setupFutureUsage,
                shipping: shipping,
                useStripeSdk: useStripeSdk
            )
        )
    }

    public func incrementAuthorization(
        amount: Int64,
        amountDetails: StripeContracts5.PaymentIntents.Request.IncrementAuthorization.AmountDetails? = nil,
        applicationFeeAmount: Int64? = nil,
        description: String? = nil,
        expand: [String]? = nil,
        hooks: StripeContracts5.PaymentIntents.Request.IncrementAuthorization.Hooks? = nil,
        metadata: [String: String]? = nil,
        paymentDetails: StripeContracts5.PaymentIntents.Request.IncrementAuthorization.PaymentDetails? = nil,
        statementDescriptor: String? = nil,
        transferData: StripeContracts5.PaymentIntents.Request.IncrementAuthorization.TransferData? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.PaymentIntent {
        try await self.contract.paymentIntents.incrementAuthorization(
            intent: self.intent,
            StripeContracts5.PaymentIntents.Request.IncrementAuthorizationHeaders(idempotencyKey: idempotencyKey),
            StripeContracts5.PaymentIntents.Request.IncrementAuthorization(
                amount: amount,
                amountDetails: amountDetails,
                applicationFeeAmount: applicationFeeAmount,
                description: description,
                expand: expand,
                hooks: hooks,
                metadata: metadata,
                paymentDetails: paymentDetails,
                statementDescriptor: statementDescriptor,
                transferData: transferData
            )
        )
    }

    public func verifyMicrodeposits(
        amounts: [Int64]? = nil,
        clientSecret: String? = nil,
        descriptorCode: String? = nil,
        expand: [String]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.PaymentIntent {
        try await self.contract.paymentIntents.verifyMicrodeposits(
            intent: self.intent,
            StripeContracts5.PaymentIntents.Request.VerifyMicrodepositsHeaders(idempotencyKey: idempotencyKey),
            StripeContracts5.PaymentIntents.Request.VerifyMicrodeposits(amounts: amounts, clientSecret: clientSecret, descriptorCode: descriptorCode, expand: expand)
        )
    }
}
