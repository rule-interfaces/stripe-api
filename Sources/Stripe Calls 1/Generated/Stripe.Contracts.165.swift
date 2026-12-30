public import Coder
public import ISO_4217
public import Stripe_Contracts_7
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path {
    public struct Subscriptions: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var subscriptions: Stripe.Path.Subscriptions { .init(contract: contract) }
}

extension Stripe.Path.Subscriptions {
    public func list(
        automaticTax: StripeContracts7.Subscriptions.Request.ListQuery.AutomaticTax? = nil,
        collectionMethod: StripeContracts7.Subscriptions.Request.ListQuery.CollectionMethod? = nil,
        created: StripeContracts7.Subscriptions.Request.ListQuery.Created? = nil,
        currentPeriodEnd: StripeContracts7.Subscriptions.Request.ListQuery.CurrentPeriodEnd? = nil,
        currentPeriodStart: StripeContracts7.Subscriptions.Request.ListQuery.CurrentPeriodStart? = nil,
        customer: String? = nil,
        customerAccount: String? = nil,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        price: String? = nil,
        startingAfter: String? = nil,
        status: StripeContracts7.Subscriptions.Request.ListQuery.Status? = nil,
        testClock: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts7.Subscriptions.Reply.List {
        try await self.contract.subscriptions.list(
            StripeContracts7.Subscriptions.Request.ListQuery(
                automaticTax: automaticTax,
                collectionMethod: collectionMethod,
                created: created,
                currentPeriodEnd: currentPeriodEnd,
                currentPeriodStart: currentPeriodStart,
                customer: customer,
                customerAccount: customerAccount,
                endingBefore: endingBefore,
                expand: expand,
                limit: limit,
                price: price,
                startingAfter: startingAfter,
                status: status,
                testClock: testClock
            )
        )
    }

    public func create(
        addInvoiceItems: [StripeContracts7.Subscriptions.Request.Create.AddInvoiceItems]? = nil,
        applicationFeePercent: Stripe.Change<Double>? = nil,
        automaticTax: StripeContracts7.Subscriptions.Request.Create.AutomaticTax? = nil,
        backdateStartDate: Int64? = nil,
        billingCycleAnchor: Int64? = nil,
        billingCycleAnchorConfig: StripeContracts7.Subscriptions.Request.Create.BillingCycleAnchorConfig? = nil,
        billingMode: StripeContracts7.Subscriptions.Request.Create.BillingMode? = nil,
        billingSchedules: [StripeContracts7.Subscriptions.Request.Create.BillingSchedules]? = nil,
        billingThresholds: Stripe.Change<StripeContracts7.Subscriptions.Request.Create.BillingThresholds>? = nil,
        cancelAt: StripeContracts7.Subscriptions.Request.Create.CancelAt? = nil,
        cancelAtPeriodEnd: Bool? = nil,
        collectionMethod: StripeContracts7.Subscriptions.Request.Create.CollectionMethod? = nil,
        currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
        customer: String? = nil,
        customerAccount: String? = nil,
        daysUntilDue: Int64? = nil,
        defaultPaymentMethod: String? = nil,
        defaultSource: String? = nil,
        defaultTaxRates: Stripe.Change<[String]>? = nil,
        description: String? = nil,
        discounts: Stripe.Change<[StripeContracts7.Subscriptions.Request.Create.Discounts]>? = nil,
        expand: [String]? = nil,
        invoiceSettings: StripeContracts7.Subscriptions.Request.Create.InvoiceSettings? = nil,
        items: [StripeContracts7.Subscriptions.Request.Create.Items]? = nil,
        metadata: Stripe.Change<[String: String]>? = nil,
        offSession: Bool? = nil,
        onBehalfOf: Stripe.Change<String>? = nil,
        paymentBehavior: StripeContracts7.Subscriptions.Request.Create.PaymentBehavior? = nil,
        paymentSettings: StripeContracts7.Subscriptions.Request.Create.PaymentSettings? = nil,
        pendingInvoiceItemInterval: Stripe.Change<StripeContracts7.Subscriptions.Request.Create.PendingInvoiceItemInterval>? = nil,
        prorationBehavior: StripeContracts7.Subscriptions.Request.Create.ProrationBehavior? = nil,
        transferData: StripeContracts7.Subscriptions.Request.Create.TransferData? = nil,
        trialEnd: StripeContracts7.Subscriptions.Request.Create.TrialEnd? = nil,
        trialFromPlan: Bool? = nil,
        trialPeriodDays: Int64? = nil,
        trialSettings: StripeContracts7.Subscriptions.Request.Create.TrialSettings? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.Subscription {
        try await self.contract.subscriptions.create(
            StripeContracts7.Subscriptions.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts7.Subscriptions.Request.Create(
                addInvoiceItems: addInvoiceItems,
                applicationFeePercent: applicationFeePercent,
                automaticTax: automaticTax,
                backdateStartDate: backdateStartDate,
                billingCycleAnchor: billingCycleAnchor,
                billingCycleAnchorConfig: billingCycleAnchorConfig,
                billingMode: billingMode,
                billingSchedules: billingSchedules,
                billingThresholds: billingThresholds,
                cancelAt: cancelAt,
                cancelAtPeriodEnd: cancelAtPeriodEnd,
                collectionMethod: collectionMethod,
                currency: currency,
                customer: customer,
                customerAccount: customerAccount,
                daysUntilDue: daysUntilDue,
                defaultPaymentMethod: defaultPaymentMethod,
                defaultSource: defaultSource,
                defaultTaxRates: defaultTaxRates,
                description: description,
                discounts: discounts,
                expand: expand,
                invoiceSettings: invoiceSettings,
                items: items,
                metadata: metadata,
                offSession: offSession,
                onBehalfOf: onBehalfOf,
                paymentBehavior: paymentBehavior,
                paymentSettings: paymentSettings,
                pendingInvoiceItemInterval: pendingInvoiceItemInterval,
                prorationBehavior: prorationBehavior,
                transferData: transferData,
                trialEnd: trialEnd,
                trialFromPlan: trialFromPlan,
                trialPeriodDays: trialPeriodDays,
                trialSettings: trialSettings
            )
        )
    }
}
