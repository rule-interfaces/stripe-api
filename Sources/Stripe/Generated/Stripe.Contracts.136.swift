public import Coder
public import ISO_4217
public import Stripe_Calls_1
public import Stripe_Contracts_3
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path.Customer {
    public struct Subscriptions: Sendable {
        package let contract: StripeContracts.API
        package let customer: String
    }
}

extension Stripe.Path.Customer {
    public var subscriptions: Stripe.Path.Customer.Subscriptions { .init(contract: contract, customer: customer) }
}

extension Stripe.Path.Customer.Subscriptions {
    public func list(
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts3.Customers.Subscriptions.Reply.List {
        try await self.contract.customers.subscriptions.list(
            customer: self.customer,
            StripeContracts3.Customers.Subscriptions.Request.ListQuery(endingBefore: endingBefore, expand: expand, limit: limit, startingAfter: startingAfter)
        )
    }

    public func create(
        addInvoiceItems: [StripeContracts3.Customers.Subscriptions.Request.Create.AddInvoiceItems]? = nil,
        applicationFeePercent: Stripe.Change<Double>? = nil,
        automaticTax: StripeContracts3.Customers.Subscriptions.Request.Create.AutomaticTax? = nil,
        backdateStartDate: Int64? = nil,
        billingCycleAnchor: Int64? = nil,
        billingThresholds: Stripe.Change<StripeContracts3.Customers.Subscriptions.Request.Create.BillingThresholds>? = nil,
        cancelAt: StripeContracts3.Customers.Subscriptions.Request.Create.CancelAt? = nil,
        cancelAtPeriodEnd: Bool? = nil,
        collectionMethod: StripeContracts3.Customers.Subscriptions.Request.Create.CollectionMethod? = nil,
        currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
        daysUntilDue: Int64? = nil,
        defaultPaymentMethod: String? = nil,
        defaultSource: String? = nil,
        defaultTaxRates: Stripe.Change<[String]>? = nil,
        discounts: Stripe.Change<[StripeContracts3.Customers.Subscriptions.Request.Create.Discounts]>? = nil,
        expand: [String]? = nil,
        invoiceSettings: StripeContracts3.Customers.Subscriptions.Request.Create.InvoiceSettings? = nil,
        items: [StripeContracts3.Customers.Subscriptions.Request.Create.Items]? = nil,
        metadata: Stripe.Change<[String: String]>? = nil,
        offSession: Bool? = nil,
        paymentBehavior: StripeContracts3.Customers.Subscriptions.Request.Create.PaymentBehavior? = nil,
        paymentSettings: StripeContracts3.Customers.Subscriptions.Request.Create.PaymentSettings? = nil,
        pendingInvoiceItemInterval: Stripe.Change<StripeContracts3.Customers.Subscriptions.Request.Create.PendingInvoiceItemInterval>? = nil,
        prorationBehavior: StripeContracts3.Customers.Subscriptions.Request.Create.ProrationBehavior? = nil,
        transferData: StripeContracts3.Customers.Subscriptions.Request.Create.TransferData? = nil,
        trialEnd: StripeContracts3.Customers.Subscriptions.Request.Create.TrialEnd? = nil,
        trialFromPlan: Bool? = nil,
        trialPeriodDays: Int64? = nil,
        trialSettings: StripeContracts3.Customers.Subscriptions.Request.Create.TrialSettings? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.Subscription {
        try await self.contract.customers.subscriptions.create(
            customer: self.customer,
            StripeContracts3.Customers.Subscriptions.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts3.Customers.Subscriptions.Request.Create(
                addInvoiceItems: addInvoiceItems,
                applicationFeePercent: applicationFeePercent,
                automaticTax: automaticTax,
                backdateStartDate: backdateStartDate,
                billingCycleAnchor: billingCycleAnchor,
                billingThresholds: billingThresholds,
                cancelAt: cancelAt,
                cancelAtPeriodEnd: cancelAtPeriodEnd,
                collectionMethod: collectionMethod,
                currency: currency,
                daysUntilDue: daysUntilDue,
                defaultPaymentMethod: defaultPaymentMethod,
                defaultSource: defaultSource,
                defaultTaxRates: defaultTaxRates,
                discounts: discounts,
                expand: expand,
                invoiceSettings: invoiceSettings,
                items: items,
                metadata: metadata,
                offSession: offSession,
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
