public import Coder
public import ISO_4217
public import Stripe_Contracts_6
public import Stripe_Types

extension Stripe.Path {
    public struct PaymentLinks: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var paymentLinks: Stripe.Path.PaymentLinks { .init(contract: contract) }
}

extension Stripe.Path.PaymentLinks {
    public func list(
        active: Bool? = nil,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts6.PaymentLinks.Reply.List {
        try await self.contract.paymentLinks.list(
            StripeContracts6.PaymentLinks.Request.ListQuery(active: active, endingBefore: endingBefore, expand: expand, limit: limit, startingAfter: startingAfter)
        )
    }

    public func create(
        lineItems: [StripeContracts6.PaymentLinks.Request.Create.LineItems],
        afterCompletion: StripeContracts6.PaymentLinks.Request.Create.AfterCompletion? = nil,
        allowPromotionCodes: Bool? = nil,
        applicationFeeAmount: Int64? = nil,
        applicationFeePercent: Double? = nil,
        automaticTax: StripeContracts6.PaymentLinks.Request.Create.AutomaticTax? = nil,
        billingAddressCollection: StripeContracts6.PaymentLinks.Request.Create.BillingAddressCollection? = nil,
        consentCollection: StripeContracts6.PaymentLinks.Request.Create.ConsentCollection? = nil,
        currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
        customFields: [StripeContracts6.PaymentLinks.Request.Create.CustomFields]? = nil,
        customText: StripeContracts6.PaymentLinks.Request.Create.CustomText? = nil,
        customerCreation: StripeContracts6.PaymentLinks.Request.Create.CustomerCreation? = nil,
        expand: [String]? = nil,
        inactiveMessage: String? = nil,
        invoiceCreation: StripeContracts6.PaymentLinks.Request.Create.InvoiceCreation? = nil,
        managedPayments: StripeContracts6.PaymentLinks.Request.Create.ManagedPayments? = nil,
        metadata: [String: String]? = nil,
        nameCollection: StripeContracts6.PaymentLinks.Request.Create.NameCollection? = nil,
        onBehalfOf: String? = nil,
        optionalItems: [StripeContracts6.PaymentLinks.Request.Create.OptionalItems]? = nil,
        paymentIntentData: StripeContracts6.PaymentLinks.Request.Create.PaymentIntentData? = nil,
        paymentMethodCollection: StripeContracts6.PaymentLinks.Request.Create.PaymentMethodCollection? = nil,
        paymentMethodOptions: StripeContracts6.PaymentLinks.Request.Create.PaymentMethodOptions? = nil,
        paymentMethodTypes: [StripeContracts6.PaymentLinks.Request.Create.PaymentMethodTypes]? = nil,
        phoneNumberCollection: StripeContracts6.PaymentLinks.Request.Create.PhoneNumberCollection? = nil,
        restrictions: StripeContracts6.PaymentLinks.Request.Create.Restrictions? = nil,
        shippingAddressCollection: StripeContracts6.PaymentLinks.Request.Create.ShippingAddressCollection? = nil,
        shippingOptions: [StripeContracts6.PaymentLinks.Request.Create.ShippingOptions]? = nil,
        submitType: StripeContracts6.PaymentLinks.Request.Create.SubmitType? = nil,
        subscriptionData: StripeContracts6.PaymentLinks.Request.Create.SubscriptionData? = nil,
        taxIdCollection: StripeContracts6.PaymentLinks.Request.Create.TaxIdCollection? = nil,
        transferData: StripeContracts6.PaymentLinks.Request.Create.TransferData? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.PaymentLink {
        try await self.contract.paymentLinks.create(
            StripeContracts6.PaymentLinks.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts6.PaymentLinks.Request.Create(
                lineItems: lineItems,
                afterCompletion: afterCompletion,
                allowPromotionCodes: allowPromotionCodes,
                applicationFeeAmount: applicationFeeAmount,
                applicationFeePercent: applicationFeePercent,
                automaticTax: automaticTax,
                billingAddressCollection: billingAddressCollection,
                consentCollection: consentCollection,
                currency: currency,
                customFields: customFields,
                customText: customText,
                customerCreation: customerCreation,
                expand: expand,
                inactiveMessage: inactiveMessage,
                invoiceCreation: invoiceCreation,
                managedPayments: managedPayments,
                metadata: metadata,
                nameCollection: nameCollection,
                onBehalfOf: onBehalfOf,
                optionalItems: optionalItems,
                paymentIntentData: paymentIntentData,
                paymentMethodCollection: paymentMethodCollection,
                paymentMethodOptions: paymentMethodOptions,
                paymentMethodTypes: paymentMethodTypes,
                phoneNumberCollection: phoneNumberCollection,
                restrictions: restrictions,
                shippingAddressCollection: shippingAddressCollection,
                shippingOptions: shippingOptions,
                submitType: submitType,
                subscriptionData: subscriptionData,
                taxIdCollection: taxIdCollection,
                transferData: transferData
            )
        )
    }
}
