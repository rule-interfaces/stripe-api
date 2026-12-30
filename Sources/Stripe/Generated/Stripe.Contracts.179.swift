public import Stripe_Calls_1
public import Stripe_Contracts_6
public import Stripe_Types

extension Stripe.Path {
    public struct Quote: Sendable {
        package let contract: StripeContracts.API
        package let quote: String
    }
}

extension Stripe.Path {
    public func quote(_ quote: String) -> Stripe.Path.Quote { .init(contract: contract, quote: quote) }
}

extension Stripe.Path.Quote {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.Quote {
        try await self.contract.quotes.get(quote: self.quote, StripeContracts6.Quotes.Request.GetQuery(expand: expand))
    }

    public func update(
        applicationFeeAmount: Stripe.Change<Int64>? = nil,
        applicationFeePercent: Stripe.Change<Double>? = nil,
        automaticTax: StripeContracts6.Quotes.Request.Update.AutomaticTax? = nil,
        collectionMethod: StripeContracts6.Quotes.Request.Update.CollectionMethod? = nil,
        customer: String? = nil,
        customerAccount: String? = nil,
        defaultTaxRates: Stripe.Change<[String]>? = nil,
        description: Stripe.Change<String>? = nil,
        discounts: Stripe.Change<[StripeContracts6.Quotes.Request.Update.Discounts]>? = nil,
        expand: [String]? = nil,
        expiresAt: Int64? = nil,
        footer: Stripe.Change<String>? = nil,
        header: Stripe.Change<String>? = nil,
        invoiceSettings: StripeContracts6.Quotes.Request.Update.InvoiceSettings? = nil,
        lineItems: [StripeContracts6.Quotes.Request.Update.LineItems]? = nil,
        metadata: [String: String]? = nil,
        onBehalfOf: Stripe.Change<String>? = nil,
        subscriptionData: StripeContracts6.Quotes.Request.Update.SubscriptionData? = nil,
        transferData: Stripe.Change<StripeContracts6.Quotes.Request.Update.TransferData>? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.Quote {
        try await self.contract.quotes.update(
            quote: self.quote,
            StripeContracts6.Quotes.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts6.Quotes.Request.Update(
                applicationFeeAmount: applicationFeeAmount,
                applicationFeePercent: applicationFeePercent,
                automaticTax: automaticTax,
                collectionMethod: collectionMethod,
                customer: customer,
                customerAccount: customerAccount,
                defaultTaxRates: defaultTaxRates,
                description: description,
                discounts: discounts,
                expand: expand,
                expiresAt: expiresAt,
                footer: footer,
                header: header,
                invoiceSettings: invoiceSettings,
                lineItems: lineItems,
                metadata: metadata,
                onBehalfOf: onBehalfOf,
                subscriptionData: subscriptionData,
                transferData: transferData
            )
        )
    }

    public func accept(expand: [String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.Quote {
        try await self.contract.quotes.accept(quote: self.quote, StripeContracts6.Quotes.Request.AcceptHeaders(idempotencyKey: idempotencyKey), StripeContracts6.Quotes.Request.Accept(expand: expand))
    }

    public func cancel(expand: [String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.Quote {
        try await self.contract.quotes.cancel(quote: self.quote, StripeContracts6.Quotes.Request.CancelHeaders(idempotencyKey: idempotencyKey), StripeContracts6.Quotes.Request.Cancel(expand: expand))
    }

    public func finalize(expand: [String]? = nil, expiresAt: Int64? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.Quote {
        try await self.contract.quotes.finalize(
            quote: self.quote,
            StripeContracts6.Quotes.Request.FinalizeHeaders(idempotencyKey: idempotencyKey),
            StripeContracts6.Quotes.Request.Finalize(expand: expand, expiresAt: expiresAt)
        )
    }
}
