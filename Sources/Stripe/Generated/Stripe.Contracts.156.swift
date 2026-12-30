public import Stripe_Calls_1
public import Stripe_Contracts_4
public import Stripe_Types
public import Stripe_Types_1
public import Stripe_Types_7

extension Stripe.Path {
    public struct Invoice: Sendable {
        package let contract: StripeContracts.API
        package let invoice: String
    }
}

extension Stripe.Path {
    public func invoice(_ invoice: String) -> Stripe.Path.Invoice { .init(contract: contract, invoice: invoice) }
}

extension Stripe.Path.Invoice {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.Invoice {
        try await self.contract.invoices.get(invoice: self.invoice, StripeContracts4.Invoices.Request.GetQuery(expand: expand))
    }

    public func update(
        accountTaxIds: Stripe.Change<[String]>? = nil,
        applicationFeeAmount: Int64? = nil,
        autoAdvance: Bool? = nil,
        automaticTax: StripeContracts4.Invoices.Request.Update.AutomaticTax? = nil,
        automaticallyFinalizesAt: Int64? = nil,
        collectionMethod: StripeContracts4.Invoices.Request.Update.CollectionMethod? = nil,
        customFields: Stripe.Change<[StripeContracts4.Invoices.Request.Update.CustomFields]>? = nil,
        daysUntilDue: Int64? = nil,
        defaultPaymentMethod: String? = nil,
        defaultSource: Stripe.Change<String>? = nil,
        defaultTaxRates: Stripe.Change<[String]>? = nil,
        description: String? = nil,
        discounts: Stripe.Change<[StripeContracts4.Invoices.Request.Update.Discounts]>? = nil,
        dueDate: Int64? = nil,
        effectiveAt: Stripe.Change<Int64>? = nil,
        expand: [String]? = nil,
        footer: String? = nil,
        issuer: StripeContracts4.Invoices.Request.Update.Issuer? = nil,
        metadata: Stripe.Change<[String: String]>? = nil,
        number: Stripe.Change<String>? = nil,
        onBehalfOf: Stripe.Change<String>? = nil,
        paymentSettings: StripeContracts4.Invoices.Request.Update.PaymentSettings? = nil,
        rendering: StripeContracts4.Invoices.Request.Update.Rendering? = nil,
        shippingCost: Stripe.Change<StripeContracts4.Invoices.Request.Update.ShippingCost>? = nil,
        shippingDetails: Stripe.Change<StripeContracts4.Invoices.Request.Update.ShippingDetails>? = nil,
        statementDescriptor: String? = nil,
        transferData: Stripe.Change<StripeContracts4.Invoices.Request.Update.TransferData>? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.Invoice {
        try await self.contract.invoices.update(
            invoice: self.invoice,
            StripeContracts4.Invoices.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts4.Invoices.Request.Update(
                accountTaxIds: accountTaxIds,
                applicationFeeAmount: applicationFeeAmount,
                autoAdvance: autoAdvance,
                automaticTax: automaticTax,
                automaticallyFinalizesAt: automaticallyFinalizesAt,
                collectionMethod: collectionMethod,
                customFields: customFields,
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
                issuer: issuer,
                metadata: metadata,
                number: number,
                onBehalfOf: onBehalfOf,
                paymentSettings: paymentSettings,
                rendering: rendering,
                shippingCost: shippingCost,
                shippingDetails: shippingDetails,
                statementDescriptor: statementDescriptor,
                transferData: transferData
            )
        )
    }

    public func delete() async throws(Stripe.Failure) -> Stripe.DeletedInvoice { try await self.contract.invoices.delete(invoice: self.invoice) }

    public func addLines(
        lines: [StripeContracts4.Invoices.Request.AddLines.Lines],
        expand: [String]? = nil,
        invoiceMetadata: Stripe.Change<[String: String]>? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.Invoice {
        try await self.contract.invoices.addLines(
            invoice: self.invoice,
            StripeContracts4.Invoices.Request.AddLinesHeaders(idempotencyKey: idempotencyKey),
            StripeContracts4.Invoices.Request.AddLines(lines: lines, expand: expand, invoiceMetadata: invoiceMetadata)
        )
    }

    public func attachPayment(expand: [String]? = nil, paymentIntent: String? = nil, paymentRecord: String? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.Invoice {
        try await self.contract.invoices.attachPayment(
            invoice: self.invoice,
            StripeContracts4.Invoices.Request.AttachPaymentHeaders(idempotencyKey: idempotencyKey),
            StripeContracts4.Invoices.Request.AttachPayment(expand: expand, paymentIntent: paymentIntent, paymentRecord: paymentRecord)
        )
    }

    public func finalize(autoAdvance: Bool? = nil, expand: [String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.Invoice {
        try await self.contract.invoices.finalize(
            invoice: self.invoice,
            StripeContracts4.Invoices.Request.FinalizeHeaders(idempotencyKey: idempotencyKey),
            StripeContracts4.Invoices.Request.Finalize(autoAdvance: autoAdvance, expand: expand)
        )
    }

    public func markUncollectible(expand: [String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.Invoice {
        try await self.contract.invoices.markUncollectible(
            invoice: self.invoice,
            StripeContracts4.Invoices.Request.MarkUncollectibleHeaders(idempotencyKey: idempotencyKey),
            StripeContracts4.Invoices.Request.MarkUncollectible(expand: expand)
        )
    }

    public func pay(
        expand: [String]? = nil,
        forgive: Bool? = nil,
        mandate: Stripe.Change<String>? = nil,
        offSession: Bool? = nil,
        paidOutOfBand: Bool? = nil,
        paymentMethod: String? = nil,
        source: String? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.Invoice {
        try await self.contract.invoices.pay(
            invoice: self.invoice,
            StripeContracts4.Invoices.Request.PayHeaders(idempotencyKey: idempotencyKey),
            StripeContracts4.Invoices.Request.Pay(
                expand: expand,
                forgive: forgive,
                mandate: mandate,
                offSession: offSession,
                paidOutOfBand: paidOutOfBand,
                paymentMethod: paymentMethod,
                source: source
            )
        )
    }

    public func removeLines(
        lines: [StripeContracts4.Invoices.Request.RemoveLines.Lines],
        expand: [String]? = nil,
        invoiceMetadata: Stripe.Change<[String: String]>? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.Invoice {
        try await self.contract.invoices.removeLines(
            invoice: self.invoice,
            StripeContracts4.Invoices.Request.RemoveLinesHeaders(idempotencyKey: idempotencyKey),
            StripeContracts4.Invoices.Request.RemoveLines(lines: lines, expand: expand, invoiceMetadata: invoiceMetadata)
        )
    }

    public func send(expand: [String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.Invoice {
        try await self.contract.invoices.send(
            invoice: self.invoice,
            StripeContracts4.Invoices.Request.SendHeaders(idempotencyKey: idempotencyKey),
            StripeContracts4.Invoices.Request.Send(expand: expand)
        )
    }

    public func updateLines(
        lines: [StripeContracts4.Invoices.Request.UpdateLines.Lines],
        expand: [String]? = nil,
        invoiceMetadata: Stripe.Change<[String: String]>? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.Invoice {
        try await self.contract.invoices.updateLines(
            invoice: self.invoice,
            StripeContracts4.Invoices.Request.UpdateLinesHeaders(idempotencyKey: idempotencyKey),
            StripeContracts4.Invoices.Request.UpdateLines(lines: lines, expand: expand, invoiceMetadata: invoiceMetadata)
        )
    }

    public func void(expand: [String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.Invoice {
        try await self.contract.invoices.void(
            invoice: self.invoice,
            StripeContracts4.Invoices.Request.VoidHeaders(idempotencyKey: idempotencyKey),
            StripeContracts4.Invoices.Request.Void(expand: expand)
        )
    }
}
