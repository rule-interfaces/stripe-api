public import Coder
public import ISO_4217
public import Stripe_Contracts_4
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path.Invoices {
    public struct CreatePreview: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.Invoices {
    public var createPreview: Stripe.Path.Invoices.CreatePreview { .init(contract: contract) }
}

extension Stripe.Path.Invoices.CreatePreview {
    public func create(
        automaticTax: StripeContracts4.Invoices.CreatePreview.Request.Create.AutomaticTax? = nil,
        currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
        customer: String? = nil,
        customerAccount: String? = nil,
        customerDetails: StripeContracts4.Invoices.CreatePreview.Request.Create.CustomerDetails? = nil,
        discounts: Stripe.Change<[StripeContracts4.Invoices.CreatePreview.Request.Create.Discounts]>? = nil,
        expand: [String]? = nil,
        invoiceItems: [StripeContracts4.Invoices.CreatePreview.Request.Create.InvoiceItems]? = nil,
        issuer: StripeContracts4.Invoices.CreatePreview.Request.Create.Issuer? = nil,
        onBehalfOf: Stripe.Change<String>? = nil,
        previewMode: StripeContracts4.Invoices.CreatePreview.Request.Create.PreviewMode? = nil,
        schedule: String? = nil,
        scheduleDetails: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails? = nil,
        subscription: String? = nil,
        subscriptionDetails: StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.Invoice {
        try await self.contract.invoices.createPreview.create(
            StripeContracts4.Invoices.CreatePreview.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts4.Invoices.CreatePreview.Request.Create(
                automaticTax: automaticTax,
                currency: currency,
                customer: customer,
                customerAccount: customerAccount,
                customerDetails: customerDetails,
                discounts: discounts,
                expand: expand,
                invoiceItems: invoiceItems,
                issuer: issuer,
                onBehalfOf: onBehalfOf,
                previewMode: previewMode,
                schedule: schedule,
                scheduleDetails: scheduleDetails,
                subscription: subscription,
                subscriptionDetails: subscriptionDetails
            )
        )
    }
}
