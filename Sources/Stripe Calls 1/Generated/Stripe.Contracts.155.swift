public import Stripe_Contracts_7
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path {
    public struct SetupIntents: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var setupIntents: Stripe.Path.SetupIntents { .init(contract: contract) }
}

extension Stripe.Path.SetupIntents {
    public func list(
        attachToSelf: Bool? = nil,
        created: StripeContracts7.SetupIntents.Request.ListQuery.Created? = nil,
        customer: String? = nil,
        customerAccount: String? = nil,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        paymentMethod: String? = nil,
        startingAfter: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts7.SetupIntents.Reply.List {
        try await self.contract.setupIntents.list(
            StripeContracts7.SetupIntents.Request.ListQuery(
                attachToSelf: attachToSelf,
                created: created,
                customer: customer,
                customerAccount: customerAccount,
                endingBefore: endingBefore,
                expand: expand,
                limit: limit,
                paymentMethod: paymentMethod,
                startingAfter: startingAfter
            )
        )
    }

    public func create(
        allowedPaymentMethodTypes: [StripeContracts7.SetupIntents.Request.Create.AllowedPaymentMethodTypes]? = nil,
        attachToSelf: Bool? = nil,
        automaticPaymentMethods: StripeContracts7.SetupIntents.Request.Create.AutomaticPaymentMethods? = nil,
        confirm: Bool? = nil,
        confirmationToken: String? = nil,
        customer: String? = nil,
        customerAccount: String? = nil,
        description: String? = nil,
        excludedPaymentMethodTypes: [StripeContracts7.SetupIntents.Request.Create.ExcludedPaymentMethodTypes]? = nil,
        expand: [String]? = nil,
        flowDirections: [StripeContracts7.SetupIntents.Request.Create.FlowDirections]? = nil,
        mandateData: Stripe.Change<StripeContracts7.SetupIntents.Request.Create.MandateData>? = nil,
        metadata: [String: String]? = nil,
        onBehalfOf: String? = nil,
        paymentMethod: String? = nil,
        paymentMethodConfiguration: String? = nil,
        paymentMethodData: StripeContracts7.SetupIntents.Request.Create.PaymentMethodData? = nil,
        paymentMethodOptions: StripeContracts7.SetupIntents.Request.Create.PaymentMethodOptions? = nil,
        radarOptions: StripeContracts7.SetupIntents.Request.Create.RadarOptions? = nil,
        returnUrl: String? = nil,
        singleUse: StripeContracts7.SetupIntents.Request.Create.SingleUse? = nil,
        usage: StripeContracts7.SetupIntents.Request.Create.Usage? = nil,
        useStripeSdk: Bool? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.SetupIntent {
        try await self.contract.setupIntents.create(
            StripeContracts7.SetupIntents.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts7.SetupIntents.Request.Create(
                allowedPaymentMethodTypes: allowedPaymentMethodTypes,
                attachToSelf: attachToSelf,
                automaticPaymentMethods: automaticPaymentMethods,
                confirm: confirm,
                confirmationToken: confirmationToken,
                customer: customer,
                customerAccount: customerAccount,
                description: description,
                excludedPaymentMethodTypes: excludedPaymentMethodTypes,
                expand: expand,
                flowDirections: flowDirections,
                mandateData: mandateData,
                metadata: metadata,
                onBehalfOf: onBehalfOf,
                paymentMethod: paymentMethod,
                paymentMethodConfiguration: paymentMethodConfiguration,
                paymentMethodData: paymentMethodData,
                paymentMethodOptions: paymentMethodOptions,
                radarOptions: radarOptions,
                returnUrl: returnUrl,
                singleUse: singleUse,
                usage: usage,
                useStripeSdk: useStripeSdk
            )
        )
    }
}
