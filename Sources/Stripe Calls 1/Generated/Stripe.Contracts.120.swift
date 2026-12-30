public import Coder
public import ISO_4217
public import Stripe_Contracts_5
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path {
    public struct PaymentIntents: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var paymentIntents: Stripe.Path.PaymentIntents { .init(contract: contract) }
}

extension Stripe.Path.PaymentIntents {
    public func list(
        created: StripeContracts5.PaymentIntents.Request.ListQuery.Created? = nil,
        customer: String? = nil,
        customerAccount: String? = nil,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts5.PaymentIntents.Reply.List {
        try await self.contract.paymentIntents.list(
            StripeContracts5.PaymentIntents.Request.ListQuery(
                created: created,
                customer: customer,
                customerAccount: customerAccount,
                endingBefore: endingBefore,
                expand: expand,
                limit: limit,
                startingAfter: startingAfter
            )
        )
    }

    public func create(
        amount: Int64,
        currency: Coder::Coder.Text<ISO.`4217`.Code>,
        allowedPaymentMethodTypes: [StripeContracts5.PaymentIntents.Request.Create.AllowedPaymentMethodTypes]? = nil,
        amountDetails: StripeContracts5.PaymentIntents.Request.Create.AmountDetails? = nil,
        applicationFeeAmount: Int64? = nil,
        automaticPaymentMethods: StripeContracts5.PaymentIntents.Request.Create.AutomaticPaymentMethods? = nil,
        captureMethod: StripeContracts5.PaymentIntents.Request.Create.CaptureMethod? = nil,
        confirm: Bool? = nil,
        confirmationMethod: StripeContracts5.PaymentIntents.Request.Create.ConfirmationMethod? = nil,
        confirmationToken: String? = nil,
        customer: String? = nil,
        customerAccount: String? = nil,
        description: String? = nil,
        errorOnRequiresAction: Bool? = nil,
        excludedPaymentMethodTypes: [StripeContracts5.PaymentIntents.Request.Create.ExcludedPaymentMethodTypes]? = nil,
        expand: [String]? = nil,
        hooks: StripeContracts5.PaymentIntents.Request.Create.Hooks? = nil,
        mandate: String? = nil,
        mandateData: Stripe.Change<StripeContracts5.PaymentIntents.Request.Create.MandateData>? = nil,
        metadata: [String: String]? = nil,
        offSession: StripeContracts5.PaymentIntents.Request.Create.OffSession? = nil,
        onBehalfOf: String? = nil,
        paymentDetails: StripeContracts5.PaymentIntents.Request.Create.PaymentDetails? = nil,
        paymentMethod: String? = nil,
        paymentMethodConfiguration: String? = nil,
        paymentMethodData: StripeContracts5.PaymentIntents.Request.Create.PaymentMethodData? = nil,
        paymentMethodOptions: Stripe.Looped<StripeContracts5.PaymentIntents.Request.Create.PaymentMethodOptions>? = nil,
        radarOptions: StripeContracts5.PaymentIntents.Request.Create.RadarOptions? = nil,
        receiptEmail: String? = nil,
        returnUrl: String? = nil,
        setupFutureUsage: StripeContracts5.PaymentIntents.Request.Create.SetupFutureUsage? = nil,
        shipping: StripeContracts5.PaymentIntents.Request.Create.Shipping? = nil,
        statementDescriptor: String? = nil,
        statementDescriptorSuffix: String? = nil,
        transferData: StripeContracts5.PaymentIntents.Request.Create.TransferData? = nil,
        transferGroup: String? = nil,
        useStripeSdk: Bool? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.PaymentIntent {
        try await self.contract.paymentIntents.create(
            StripeContracts5.PaymentIntents.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts5.PaymentIntents.Request.Create(
                amount: amount,
                currency: currency,
                allowedPaymentMethodTypes: allowedPaymentMethodTypes,
                amountDetails: amountDetails,
                applicationFeeAmount: applicationFeeAmount,
                automaticPaymentMethods: automaticPaymentMethods,
                captureMethod: captureMethod,
                confirm: confirm,
                confirmationMethod: confirmationMethod,
                confirmationToken: confirmationToken,
                customer: customer,
                customerAccount: customerAccount,
                description: description,
                errorOnRequiresAction: errorOnRequiresAction,
                excludedPaymentMethodTypes: excludedPaymentMethodTypes,
                expand: expand,
                hooks: hooks,
                mandate: mandate,
                mandateData: mandateData,
                metadata: metadata,
                offSession: offSession,
                onBehalfOf: onBehalfOf,
                paymentDetails: paymentDetails,
                paymentMethod: paymentMethod,
                paymentMethodConfiguration: paymentMethodConfiguration,
                paymentMethodData: paymentMethodData,
                paymentMethodOptions: paymentMethodOptions,
                radarOptions: radarOptions,
                receiptEmail: receiptEmail,
                returnUrl: returnUrl,
                setupFutureUsage: setupFutureUsage,
                shipping: shipping,
                statementDescriptor: statementDescriptor,
                statementDescriptorSuffix: statementDescriptorSuffix,
                transferData: transferData,
                transferGroup: transferGroup,
                useStripeSdk: useStripeSdk
            )
        )
    }
}
