public import Coder
public import ISO_4217
public import Stripe_Contracts_4
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path {
    public struct Invoices: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var invoices: Stripe.Path.Invoices { .init(contract: contract) }
}

extension Stripe.Path.Invoices {
    public func list(
        collectionMethod: StripeContracts4.Invoices.Request.ListQuery.CollectionMethod? = nil,
        created: StripeContracts4.Invoices.Request.ListQuery.Created? = nil,
        customer: String? = nil,
        customerAccount: String? = nil,
        dueDate: StripeContracts4.Invoices.Request.ListQuery.DueDate? = nil,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil,
        status: StripeContracts4.Invoices.Request.ListQuery.Status? = nil,
        subscription: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts4.Invoices.Reply.List {
        try await self.contract.invoices.list(
            StripeContracts4.Invoices.Request.ListQuery(
                collectionMethod: collectionMethod,
                created: created,
                customer: customer,
                customerAccount: customerAccount,
                dueDate: dueDate,
                endingBefore: endingBefore,
                expand: expand,
                limit: limit,
                startingAfter: startingAfter,
                status: status,
                subscription: subscription
            )
        )
    }

    public func create(
        accountTaxIds: Stripe.Change<[String]>? = nil,
        applicationFeeAmount: Int64? = nil,
        autoAdvance: Bool? = nil,
        automaticTax: StripeContracts4.Invoices.Request.Create.AutomaticTax? = nil,
        automaticallyFinalizesAt: Int64? = nil,
        collectionMethod: StripeContracts4.Invoices.Request.Create.CollectionMethod? = nil,
        currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
        customFields: Stripe.Change<[StripeContracts4.Invoices.Request.Create.CustomFields]>? = nil,
        customer: String? = nil,
        customerAccount: String? = nil,
        daysUntilDue: Int64? = nil,
        defaultPaymentMethod: String? = nil,
        defaultSource: String? = nil,
        defaultTaxRates: [String]? = nil,
        description: String? = nil,
        discounts: Stripe.Change<[StripeContracts4.Invoices.Request.Create.Discounts]>? = nil,
        dueDate: Int64? = nil,
        effectiveAt: Int64? = nil,
        expand: [String]? = nil,
        footer: String? = nil,
        fromInvoice: StripeContracts4.Invoices.Request.Create.FromInvoice? = nil,
        issuer: StripeContracts4.Invoices.Request.Create.Issuer? = nil,
        metadata: Stripe.Change<[String: String]>? = nil,
        number: String? = nil,
        onBehalfOf: String? = nil,
        paymentSettings: StripeContracts4.Invoices.Request.Create.PaymentSettings? = nil,
        pendingInvoiceItemsBehavior: StripeContracts4.Invoices.Request.Create.PendingInvoiceItemsBehavior? = nil,
        rendering: StripeContracts4.Invoices.Request.Create.Rendering? = nil,
        shippingCost: StripeContracts4.Invoices.Request.Create.ShippingCost? = nil,
        shippingDetails: StripeContracts4.Invoices.Request.Create.ShippingDetails? = nil,
        statementDescriptor: String? = nil,
        subscription: String? = nil,
        transferData: StripeContracts4.Invoices.Request.Create.TransferData? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.Invoice {
        try await self.contract.invoices.create(
            StripeContracts4.Invoices.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts4.Invoices.Request.Create(
                accountTaxIds: accountTaxIds,
                applicationFeeAmount: applicationFeeAmount,
                autoAdvance: autoAdvance,
                automaticTax: automaticTax,
                automaticallyFinalizesAt: automaticallyFinalizesAt,
                collectionMethod: collectionMethod,
                currency: currency,
                customFields: customFields,
                customer: customer,
                customerAccount: customerAccount,
                daysUntilDue: daysUntilDue,
                defaultPaymentMethod: defaultPaymentMethod,
                defaultSource: defaultSource,
                defaultTaxRates: defaultTaxRates,
                description: description,
                discounts: discounts,
                dueDate: dueDate,
                effectiveAt: effectiveAt,
                expand: expand,
                footer: footer,
                fromInvoice: fromInvoice,
                issuer: issuer,
                metadata: metadata,
                number: number,
                onBehalfOf: onBehalfOf,
                paymentSettings: paymentSettings,
                pendingInvoiceItemsBehavior: pendingInvoiceItemsBehavior,
                rendering: rendering,
                shippingCost: shippingCost,
                shippingDetails: shippingDetails,
                statementDescriptor: statementDescriptor,
                subscription: subscription,
                transferData: transferData
            )
        )
    }
}
