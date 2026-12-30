public import Stripe_Calls_1
public import Stripe_Contracts_3
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path.Customer {
    public struct Subscription: Sendable {
        package let contract: StripeContracts.API
        package let customer: String
        package let subscription: String
    }
}

extension Stripe.Path.Customer {
    public func subscription(_ subscription: String) -> Stripe.Path.Customer.Subscription { .init(contract: contract, customer: customer, subscription: subscription) }
}

extension Stripe.Path.Customer.Subscription {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.Subscription {
        try await self.contract.customers.subscriptions.get(customer: self.customer, subscription: self.subscription, StripeContracts3.Customers.Subscriptions.Request.GetQuery(expand: expand))
    }

    public func update(
        addInvoiceItems: [StripeContracts3.Customers.Subscriptions.Request.Update.AddInvoiceItems]? = nil,
        applicationFeePercent: Stripe.Change<Double>? = nil,
        automaticTax: StripeContracts3.Customers.Subscriptions.Request.Update.AutomaticTax? = nil,
        billingCycleAnchor: StripeContracts3.Customers.Subscriptions.Request.Update.BillingCycleAnchor? = nil,
        billingThresholds: Stripe.Change<StripeContracts3.Customers.Subscriptions.Request.Update.BillingThresholds>? = nil,
        cancelAt: Stripe.Change<StripeContracts3.Customers.Subscriptions.Request.Update.CancelAt>? = nil,
        cancelAtPeriodEnd: Bool? = nil,
        cancellationDetails: StripeContracts3.Customers.Subscriptions.Request.Update.CancellationDetails? = nil,
        collectionMethod: StripeContracts3.Customers.Subscriptions.Request.Update.CollectionMethod? = nil,
        daysUntilDue: Int64? = nil,
        defaultPaymentMethod: String? = nil,
        defaultSource: Stripe.Change<String>? = nil,
        defaultTaxRates: Stripe.Change<[String]>? = nil,
        discounts: Stripe.Change<[StripeContracts3.Customers.Subscriptions.Request.Update.Discounts]>? = nil,
        expand: [String]? = nil,
        invoiceSettings: StripeContracts3.Customers.Subscriptions.Request.Update.InvoiceSettings? = nil,
        items: [StripeContracts3.Customers.Subscriptions.Request.Update.Items]? = nil,
        metadata: Stripe.Change<[String: String]>? = nil,
        offSession: Bool? = nil,
        pauseCollection: Stripe.Change<StripeContracts3.Customers.Subscriptions.Request.Update.PauseCollection>? = nil,
        paymentBehavior: StripeContracts3.Customers.Subscriptions.Request.Update.PaymentBehavior? = nil,
        paymentSettings: StripeContracts3.Customers.Subscriptions.Request.Update.PaymentSettings? = nil,
        pendingInvoiceItemInterval: Stripe.Change<StripeContracts3.Customers.Subscriptions.Request.Update.PendingInvoiceItemInterval>? = nil,
        prorationBehavior: StripeContracts3.Customers.Subscriptions.Request.Update.ProrationBehavior? = nil,
        prorationDate: Int64? = nil,
        transferData: Stripe.Change<StripeContracts3.Customers.Subscriptions.Request.Update.TransferData>? = nil,
        trialEnd: StripeContracts3.Customers.Subscriptions.Request.Update.TrialEnd? = nil,
        trialFromPlan: Bool? = nil,
        trialSettings: StripeContracts3.Customers.Subscriptions.Request.Update.TrialSettings? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.Subscription {
        try await self.contract.customers.subscriptions.update(
            customer: self.customer,
            subscription: self.subscription,
            StripeContracts3.Customers.Subscriptions.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts3.Customers.Subscriptions.Request.Update(
                addInvoiceItems: addInvoiceItems,
                applicationFeePercent: applicationFeePercent,
                automaticTax: automaticTax,
                billingCycleAnchor: billingCycleAnchor,
                billingThresholds: billingThresholds,
                cancelAt: cancelAt,
                cancelAtPeriodEnd: cancelAtPeriodEnd,
                cancellationDetails: cancellationDetails,
                collectionMethod: collectionMethod,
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
                pauseCollection: pauseCollection,
                paymentBehavior: paymentBehavior,
                paymentSettings: paymentSettings,
                pendingInvoiceItemInterval: pendingInvoiceItemInterval,
                prorationBehavior: prorationBehavior,
                prorationDate: prorationDate,
                transferData: transferData,
                trialEnd: trialEnd,
                trialFromPlan: trialFromPlan,
                trialSettings: trialSettings
            )
        )
    }

    public func delete(expand: [String]? = nil, invoiceNow: Bool? = nil, prorate: Bool? = nil) async throws(Stripe.Failure) -> Stripe.Subscription {
        try await self.contract.customers.subscriptions.delete(
            customer: self.customer,
            subscription: self.subscription,
            StripeContracts3.Customers.Subscriptions.Request.Delete(expand: expand, invoiceNow: invoiceNow, prorate: prorate)
        )
    }
}
