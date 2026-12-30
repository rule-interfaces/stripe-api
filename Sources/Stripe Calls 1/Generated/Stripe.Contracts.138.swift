public import Stripe_Contracts_6
public import Stripe_Types

extension Stripe.Path {
    public struct Quotes: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var quotes: Stripe.Path.Quotes { .init(contract: contract) }
}

extension Stripe.Path.Quotes {
    public func list(
        customer: String? = nil,
        customerAccount: String? = nil,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil,
        status: StripeContracts6.Quotes.Request.ListQuery.Status? = nil,
        testClock: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts6.Quotes.Reply.List {
        try await self.contract.quotes.list(
            StripeContracts6.Quotes.Request.ListQuery(
                customer: customer,
                customerAccount: customerAccount,
                endingBefore: endingBefore,
                expand: expand,
                limit: limit,
                startingAfter: startingAfter,
                status: status,
                testClock: testClock
            )
        )
    }

    public func create(
        applicationFeeAmount: Stripe.Change<Int64>? = nil,
        applicationFeePercent: Stripe.Change<Double>? = nil,
        automaticTax: StripeContracts6.Quotes.Request.Create.AutomaticTax? = nil,
        collectionMethod: StripeContracts6.Quotes.Request.Create.CollectionMethod? = nil,
        customer: String? = nil,
        customerAccount: String? = nil,
        defaultTaxRates: Stripe.Change<[String]>? = nil,
        description: Stripe.Change<String>? = nil,
        discounts: Stripe.Change<[StripeContracts6.Quotes.Request.Create.Discounts]>? = nil,
        expand: [String]? = nil,
        expiresAt: Int64? = nil,
        footer: Stripe.Change<String>? = nil,
        fromQuote: StripeContracts6.Quotes.Request.Create.FromQuote? = nil,
        header: Stripe.Change<String>? = nil,
        invoiceSettings: StripeContracts6.Quotes.Request.Create.InvoiceSettings? = nil,
        lineItems: [StripeContracts6.Quotes.Request.Create.LineItems]? = nil,
        metadata: [String: String]? = nil,
        onBehalfOf: Stripe.Change<String>? = nil,
        subscriptionData: StripeContracts6.Quotes.Request.Create.SubscriptionData? = nil,
        testClock: String? = nil,
        transferData: Stripe.Change<StripeContracts6.Quotes.Request.Create.TransferData>? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.Quote {
        try await self.contract.quotes.create(
            StripeContracts6.Quotes.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts6.Quotes.Request.Create(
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
                fromQuote: fromQuote,
                header: header,
                invoiceSettings: invoiceSettings,
                lineItems: lineItems,
                metadata: metadata,
                onBehalfOf: onBehalfOf,
                subscriptionData: subscriptionData,
                testClock: testClock,
                transferData: transferData
            )
        )
    }
}
