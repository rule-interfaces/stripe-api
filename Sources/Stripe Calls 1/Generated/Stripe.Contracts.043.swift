public import Coder
public import ISO_4217
public import Stripe_Contracts_3
public import Stripe_Types

extension Stripe.Path.Checkout {
    public struct Sessions: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.Checkout {
    public var sessions: Stripe.Path.Checkout.Sessions { .init(contract: contract) }
}

extension Stripe.Path.Checkout.Sessions {
    public func list(
        created: StripeContracts3.Checkout.Sessions.Request.ListQuery.Created? = nil,
        customer: String? = nil,
        customerAccount: String? = nil,
        customerDetails: StripeContracts3.Checkout.Sessions.Request.ListQuery.CustomerDetails? = nil,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        paymentIntent: String? = nil,
        paymentLink: String? = nil,
        startingAfter: String? = nil,
        status: StripeContracts3.Checkout.Sessions.Request.ListQuery.Status? = nil,
        subscription: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts3.Checkout.Sessions.Reply.List {
        try await self.contract.checkout.sessions.list(
            StripeContracts3.Checkout.Sessions.Request.ListQuery(
                created: created,
                customer: customer,
                customerAccount: customerAccount,
                customerDetails: customerDetails,
                endingBefore: endingBefore,
                expand: expand,
                limit: limit,
                paymentIntent: paymentIntent,
                paymentLink: paymentLink,
                startingAfter: startingAfter,
                status: status,
                subscription: subscription
            )
        )
    }

    public func create(
        adaptivePricing: StripeContracts3.Checkout.Sessions.Request.Create.AdaptivePricing? = nil,
        afterExpiration: StripeContracts3.Checkout.Sessions.Request.Create.AfterExpiration? = nil,
        allowPromotionCodes: Bool? = nil,
        allowedPaymentMethodTypes: [StripeContracts3.Checkout.Sessions.Request.Create.AllowedPaymentMethodTypes]? = nil,
        automaticTax: StripeContracts3.Checkout.Sessions.Request.Create.AutomaticTax? = nil,
        billingAddressCollection: StripeContracts3.Checkout.Sessions.Request.Create.BillingAddressCollection? = nil,
        brandingSettings: StripeContracts3.Checkout.Sessions.Request.Create.BrandingSettings? = nil,
        cancelUrl: String? = nil,
        clientReferenceId: String? = nil,
        consentCollection: StripeContracts3.Checkout.Sessions.Request.Create.ConsentCollection? = nil,
        currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
        customFields: [StripeContracts3.Checkout.Sessions.Request.Create.CustomFields]? = nil,
        customText: StripeContracts3.Checkout.Sessions.Request.Create.CustomText? = nil,
        customer: String? = nil,
        customerAccount: String? = nil,
        customerCreation: StripeContracts3.Checkout.Sessions.Request.Create.CustomerCreation? = nil,
        customerEmail: String? = nil,
        customerUpdate: StripeContracts3.Checkout.Sessions.Request.Create.CustomerUpdate? = nil,
        discounts: [StripeContracts3.Checkout.Sessions.Request.Create.Discounts]? = nil,
        excludedPaymentMethodTypes: [StripeContracts3.Checkout.Sessions.Request.Create.ExcludedPaymentMethodTypes]? = nil,
        expand: [String]? = nil,
        expiresAt: Int64? = nil,
        integrationIdentifier: String? = nil,
        invoiceCreation: StripeContracts3.Checkout.Sessions.Request.Create.InvoiceCreation? = nil,
        lineItems: [StripeContracts3.Checkout.Sessions.Request.Create.LineItems]? = nil,
        locale: StripeContracts3.Checkout.Sessions.Request.Create.Locale? = nil,
        managedPayments: StripeContracts3.Checkout.Sessions.Request.Create.ManagedPayments? = nil,
        metadata: [String: String]? = nil,
        mode: StripeContracts3.Checkout.Sessions.Request.Create.Mode? = nil,
        nameCollection: StripeContracts3.Checkout.Sessions.Request.Create.NameCollection? = nil,
        optionalItems: [StripeContracts3.Checkout.Sessions.Request.Create.OptionalItems]? = nil,
        originContext: StripeContracts3.Checkout.Sessions.Request.Create.OriginContext? = nil,
        paymentIntentData: StripeContracts3.Checkout.Sessions.Request.Create.PaymentIntentData? = nil,
        paymentMethodCollection: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodCollection? = nil,
        paymentMethodConfiguration: String? = nil,
        paymentMethodData: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodData? = nil,
        paymentMethodOptions: StripeContracts3.Checkout.Sessions.Request.Create.PaymentMethodOptions? = nil,
        permissions: StripeContracts3.Checkout.Sessions.Request.Create.Permissions? = nil,
        phoneNumberCollection: StripeContracts3.Checkout.Sessions.Request.Create.PhoneNumberCollection? = nil,
        redirectOnCompletion: StripeContracts3.Checkout.Sessions.Request.Create.RedirectOnCompletion? = nil,
        returnUrl: String? = nil,
        savedPaymentMethodOptions: StripeContracts3.Checkout.Sessions.Request.Create.SavedPaymentMethodOptions? = nil,
        setupIntentData: StripeContracts3.Checkout.Sessions.Request.Create.SetupIntentData? = nil,
        shippingAddressCollection: StripeContracts3.Checkout.Sessions.Request.Create.ShippingAddressCollection? = nil,
        shippingOptions: [StripeContracts3.Checkout.Sessions.Request.Create.ShippingOptions]? = nil,
        submitType: StripeContracts3.Checkout.Sessions.Request.Create.SubmitType? = nil,
        subscriptionData: StripeContracts3.Checkout.Sessions.Request.Create.SubscriptionData? = nil,
        successUrl: String? = nil,
        taxIdCollection: StripeContracts3.Checkout.Sessions.Request.Create.TaxIdCollection? = nil,
        uiMode: StripeContracts3.Checkout.Sessions.Request.Create.UiMode? = nil,
        walletOptions: StripeContracts3.Checkout.Sessions.Request.Create.WalletOptions? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.CheckoutSession {
        try await self.contract.checkout.sessions.create(
            StripeContracts3.Checkout.Sessions.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts3.Checkout.Sessions.Request.Create(
                adaptivePricing: adaptivePricing,
                afterExpiration: afterExpiration,
                allowPromotionCodes: allowPromotionCodes,
                allowedPaymentMethodTypes: allowedPaymentMethodTypes,
                automaticTax: automaticTax,
                billingAddressCollection: billingAddressCollection,
                brandingSettings: brandingSettings,
                cancelUrl: cancelUrl,
                clientReferenceId: clientReferenceId,
                consentCollection: consentCollection,
                currency: currency,
                customFields: customFields,
                customText: customText,
                customer: customer,
                customerAccount: customerAccount,
                customerCreation: customerCreation,
                customerEmail: customerEmail,
                customerUpdate: customerUpdate,
                discounts: discounts,
                excludedPaymentMethodTypes: excludedPaymentMethodTypes,
                expand: expand,
                expiresAt: expiresAt,
                integrationIdentifier: integrationIdentifier,
                invoiceCreation: invoiceCreation,
                lineItems: lineItems,
                locale: locale,
                managedPayments: managedPayments,
                metadata: metadata,
                mode: mode,
                nameCollection: nameCollection,
                optionalItems: optionalItems,
                originContext: originContext,
                paymentIntentData: paymentIntentData,
                paymentMethodCollection: paymentMethodCollection,
                paymentMethodConfiguration: paymentMethodConfiguration,
                paymentMethodData: paymentMethodData,
                paymentMethodOptions: paymentMethodOptions,
                permissions: permissions,
                phoneNumberCollection: phoneNumberCollection,
                redirectOnCompletion: redirectOnCompletion,
                returnUrl: returnUrl,
                savedPaymentMethodOptions: savedPaymentMethodOptions,
                setupIntentData: setupIntentData,
                shippingAddressCollection: shippingAddressCollection,
                shippingOptions: shippingOptions,
                submitType: submitType,
                subscriptionData: subscriptionData,
                successUrl: successUrl,
                taxIdCollection: taxIdCollection,
                uiMode: uiMode,
                walletOptions: walletOptions
            )
        )
    }
}
