public import Stripe_Contracts_3
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path {
    public struct Customers: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var customers: Stripe.Path.Customers { .init(contract: contract) }
}

extension Stripe.Path.Customers {
    public func list(
        created: StripeContracts3.Customers.Request.ListQuery.Created? = nil,
        email: String? = nil,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil,
        testClock: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts3.Customers.Reply.List {
        try await self.contract.customers.list(
            StripeContracts3.Customers.Request.ListQuery(created: created, email: email, endingBefore: endingBefore, expand: expand, limit: limit, startingAfter: startingAfter, testClock: testClock)
        )
    }

    public func create(
        address: Stripe.Change<StripeContracts3.Customers.Request.Create.Address>? = nil,
        balance: Int64? = nil,
        businessName: Stripe.Change<String>? = nil,
        cashBalance: StripeContracts3.Customers.Request.Create.CashBalance? = nil,
        description: String? = nil,
        email: String? = nil,
        expand: [String]? = nil,
        individualName: Stripe.Change<String>? = nil,
        invoicePrefix: String? = nil,
        invoiceSettings: StripeContracts3.Customers.Request.Create.InvoiceSettings? = nil,
        metadata: Stripe.Change<[String: String]>? = nil,
        name: String? = nil,
        nextInvoiceSequence: Int64? = nil,
        paymentMethod: String? = nil,
        phone: String? = nil,
        preferredLocales: [String]? = nil,
        shipping: Stripe.Change<StripeContracts3.Customers.Request.Create.Shipping>? = nil,
        source: String? = nil,
        tax: StripeContracts3.Customers.Request.Create.Tax? = nil,
        taxExempt: Stripe.Change<StripeContracts3.Customers.Request.Create.TaxExempt>? = nil,
        taxIdData: [StripeContracts3.Customers.Request.Create.TaxIdData]? = nil,
        testClock: String? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.Customer {
        try await self.contract.customers.create(
            StripeContracts3.Customers.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts3.Customers.Request.Create(
                address: address,
                balance: balance,
                businessName: businessName,
                cashBalance: cashBalance,
                description: description,
                email: email,
                expand: expand,
                individualName: individualName,
                invoicePrefix: invoicePrefix,
                invoiceSettings: invoiceSettings,
                metadata: metadata,
                name: name,
                nextInvoiceSequence: nextInvoiceSequence,
                paymentMethod: paymentMethod,
                phone: phone,
                preferredLocales: preferredLocales,
                shipping: shipping,
                source: source,
                tax: tax,
                taxExempt: taxExempt,
                taxIdData: taxIdData,
                testClock: testClock
            )
        )
    }
}
