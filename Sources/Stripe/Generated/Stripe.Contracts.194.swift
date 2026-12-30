public import Stripe_Calls_1
public import Stripe_Contracts_7
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path {
    public struct Subscription: Sendable {
        package let contract: StripeContracts.API
        package let subscription: String
    }
}

extension Stripe.Path {
    public func subscription(_ subscription: String) -> Stripe.Path.Subscription { .init(contract: contract, subscription: subscription) }
}

extension Stripe.Path.Subscription {
    public func migrate(
        billingMode: StripeContracts7.Subscriptions.Request.Migrate.BillingMode,
        expand: [String]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.Subscription {
        try await self.contract.subscriptions.migrate(
            subscription: self.subscription,
            StripeContracts7.Subscriptions.Request.MigrateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts7.Subscriptions.Request.Migrate(billingMode: billingMode, expand: expand)
        )
    }

    public func pause(
        billFor: StripeContracts7.Subscriptions.Request.Pause.BillFor? = nil,
        expand: [String]? = nil,
        invoicingBehavior: StripeContracts7.Subscriptions.Request.Pause.InvoicingBehavior? = nil,
        type: String? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.Subscription {
        try await self.contract.subscriptions.pause(
            subscription: self.subscription,
            StripeContracts7.Subscriptions.Request.PauseHeaders(idempotencyKey: idempotencyKey),
            StripeContracts7.Subscriptions.Request.Pause(billFor: billFor, expand: expand, invoicingBehavior: invoicingBehavior, type: type)
        )
    }

    public func resume(
        billingCycleAnchor: StripeContracts7.Subscriptions.Request.Resume.BillingCycleAnchor? = nil,
        expand: [String]? = nil,
        paymentBehavior: StripeContracts7.Subscriptions.Request.Resume.PaymentBehavior? = nil,
        prorationBehavior: StripeContracts7.Subscriptions.Request.Resume.ProrationBehavior? = nil,
        prorationDate: Int64? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.Subscription {
        try await self.contract.subscriptions.resume(
            subscription: self.subscription,
            StripeContracts7.Subscriptions.Request.ResumeHeaders(idempotencyKey: idempotencyKey),
            StripeContracts7.Subscriptions.Request.Resume(
                billingCycleAnchor: billingCycleAnchor,
                expand: expand,
                paymentBehavior: paymentBehavior,
                prorationBehavior: prorationBehavior,
                prorationDate: prorationDate
            )
        )
    }

    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.Subscription {
        try await self.contract.subscriptions.get(subscription: self.subscription, StripeContracts7.Subscriptions.Request.GetQuery(expand: expand))
    }

    public func update(
        addInvoiceItems: [StripeContracts7.Subscriptions.Request.Update.AddInvoiceItems]? = nil,
        applicationFeePercent: Stripe.Change<Double>? = nil,
        automaticTax: StripeContracts7.Subscriptions.Request.Update.AutomaticTax? = nil,
        billingCycleAnchor: StripeContracts7.Subscriptions.Request.Update.BillingCycleAnchor? = nil,
        billingSchedules: Stripe.Change<[StripeContracts7.Subscriptions.Request.Update.BillingSchedules]>? = nil,
        billingThresholds: Stripe.Change<StripeContracts7.Subscriptions.Request.Update.BillingThresholds>? = nil,
        cancelAt: Stripe.Change<StripeContracts7.Subscriptions.Request.Update.CancelAt>? = nil,
        cancelAtPeriodEnd: Bool? = nil,
        cancellationDetails: StripeContracts7.Subscriptions.Request.Update.CancellationDetails? = nil,
        collectionMethod: StripeContracts7.Subscriptions.Request.Update.CollectionMethod? = nil,
        daysUntilDue: Int64? = nil,
        defaultPaymentMethod: String? = nil,
        defaultSource: Stripe.Change<String>? = nil,
        defaultTaxRates: Stripe.Change<[String]>? = nil,
        description: Stripe.Change<String>? = nil,
        discounts: Stripe.Change<[StripeContracts7.Subscriptions.Request.Update.Discounts]>? = nil,
        expand: [String]? = nil,
        invoiceSettings: StripeContracts7.Subscriptions.Request.Update.InvoiceSettings? = nil,
        items: [StripeContracts7.Subscriptions.Request.Update.Items]? = nil,
        metadata: Stripe.Change<[String: String]>? = nil,
        offSession: Bool? = nil,
        onBehalfOf: Stripe.Change<String>? = nil,
        pauseCollection: Stripe.Change<StripeContracts7.Subscriptions.Request.Update.PauseCollection>? = nil,
        paymentBehavior: StripeContracts7.Subscriptions.Request.Update.PaymentBehavior? = nil,
        paymentSettings: StripeContracts7.Subscriptions.Request.Update.PaymentSettings? = nil,
        pendingInvoiceItemInterval: Stripe.Change<StripeContracts7.Subscriptions.Request.Update.PendingInvoiceItemInterval>? = nil,
        prorationBehavior: StripeContracts7.Subscriptions.Request.Update.ProrationBehavior? = nil,
        prorationDate: Int64? = nil,
        transferData: Stripe.Change<StripeContracts7.Subscriptions.Request.Update.TransferData>? = nil,
        trialEnd: StripeContracts7.Subscriptions.Request.Update.TrialEnd? = nil,
        trialFromPlan: Bool? = nil,
        trialSettings: StripeContracts7.Subscriptions.Request.Update.TrialSettings? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.Subscription {
        try await self.contract.subscriptions.update(
            subscription: self.subscription,
            StripeContracts7.Subscriptions.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts7.Subscriptions.Request.Update(
                addInvoiceItems: addInvoiceItems,
                applicationFeePercent: applicationFeePercent,
                automaticTax: automaticTax,
                billingCycleAnchor: billingCycleAnchor,
                billingSchedules: billingSchedules,
                billingThresholds: billingThresholds,
                cancelAt: cancelAt,
                cancelAtPeriodEnd: cancelAtPeriodEnd,
                cancellationDetails: cancellationDetails,
                collectionMethod: collectionMethod,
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

    public func delete(
        cancellationDetails: StripeContracts7.Subscriptions.Request.Delete.CancellationDetails? = nil,
        expand: [String]? = nil,
        invoiceNow: Bool? = nil,
        prorate: Bool? = nil
    ) async throws(Stripe.Failure) -> Stripe.Subscription {
        try await self.contract.subscriptions.delete(
            subscription: self.subscription,
            StripeContracts7.Subscriptions.Request.Delete(cancellationDetails: cancellationDetails, expand: expand, invoiceNow: invoiceNow, prorate: prorate)
        )
    }
}
