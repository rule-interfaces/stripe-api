public import Stripe_Calls_1
public import Stripe_Contracts_6
public import Stripe_Types

extension Stripe.Path {
    public struct PaymentLink: Sendable {
        package let contract: StripeContracts.API
        package let paymentLink: String
    }
}

extension Stripe.Path {
    public func paymentLink(_ paymentLink: String) -> Stripe.Path.PaymentLink { .init(contract: contract, paymentLink: paymentLink) }
}

extension Stripe.Path.PaymentLink {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.PaymentLink {
        try await self.contract.paymentLinks.get(paymentLink: self.paymentLink, StripeContracts6.PaymentLinks.Request.GetQuery(expand: expand))
    }

    public func update(
        active: Bool? = nil,
        afterCompletion: StripeContracts6.PaymentLinks.Request.Update.AfterCompletion? = nil,
        allowPromotionCodes: Bool? = nil,
        applicationFeeAmount: Stripe.Change<Int64>? = nil,
        applicationFeePercent: Stripe.Change<Double>? = nil,
        automaticTax: StripeContracts6.PaymentLinks.Request.Update.AutomaticTax? = nil,
        billingAddressCollection: StripeContracts6.PaymentLinks.Request.Update.BillingAddressCollection? = nil,
        consentCollection: StripeContracts6.PaymentLinks.Request.Update.ConsentCollection? = nil,
        customFields: Stripe.Change<[StripeContracts6.PaymentLinks.Request.Update.CustomFields]>? = nil,
        customText: StripeContracts6.PaymentLinks.Request.Update.CustomText? = nil,
        customerCreation: StripeContracts6.PaymentLinks.Request.Update.CustomerCreation? = nil,
        expand: [String]? = nil,
        inactiveMessage: Stripe.Change<String>? = nil,
        invoiceCreation: StripeContracts6.PaymentLinks.Request.Update.InvoiceCreation? = nil,
        lineItems: [StripeContracts6.PaymentLinks.Request.Update.LineItems]? = nil,
        metadata: [String: String]? = nil,
        nameCollection: Stripe.Change<StripeContracts6.PaymentLinks.Request.Update.NameCollection>? = nil,
        onBehalfOf: Stripe.Change<String>? = nil,
        optionalItems: Stripe.Change<[StripeContracts6.PaymentLinks.Request.Update.OptionalItems]>? = nil,
        paymentIntentData: StripeContracts6.PaymentLinks.Request.Update.PaymentIntentData? = nil,
        paymentMethodCollection: StripeContracts6.PaymentLinks.Request.Update.PaymentMethodCollection? = nil,
        paymentMethodOptions: Stripe.Change<StripeContracts6.PaymentLinks.Request.Update.PaymentMethodOptions>? = nil,
        paymentMethodTypes: Stripe.Change<[StripeContracts6.PaymentLinks.Request.Update.PaymentMethodTypes]>? = nil,
        phoneNumberCollection: StripeContracts6.PaymentLinks.Request.Update.PhoneNumberCollection? = nil,
        restrictions: Stripe.Change<StripeContracts6.PaymentLinks.Request.Update.Restrictions>? = nil,
        shippingAddressCollection: Stripe.Change<StripeContracts6.PaymentLinks.Request.Update.ShippingAddressCollection>? = nil,
        shippingOptions: Stripe.Change<[StripeContracts6.PaymentLinks.Request.Update.ShippingOptions]>? = nil,
        submitType: StripeContracts6.PaymentLinks.Request.Update.SubmitType? = nil,
        subscriptionData: StripeContracts6.PaymentLinks.Request.Update.SubscriptionData? = nil,
        taxIdCollection: StripeContracts6.PaymentLinks.Request.Update.TaxIdCollection? = nil,
        transferData: Stripe.Change<StripeContracts6.PaymentLinks.Request.Update.TransferData>? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.PaymentLink {
        try await self.contract.paymentLinks.update(
            paymentLink: self.paymentLink,
            StripeContracts6.PaymentLinks.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts6.PaymentLinks.Request.Update(
                active: active,
                afterCompletion: afterCompletion,
                allowPromotionCodes: allowPromotionCodes,
                applicationFeeAmount: applicationFeeAmount,
                applicationFeePercent: applicationFeePercent,
                automaticTax: automaticTax,
                billingAddressCollection: billingAddressCollection,
                consentCollection: consentCollection,
                customFields: customFields,
                customText: customText,
                customerCreation: customerCreation,
                expand: expand,
                inactiveMessage: inactiveMessage,
                invoiceCreation: invoiceCreation,
                lineItems: lineItems,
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
