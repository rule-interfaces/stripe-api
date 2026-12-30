public import Coder
public import ISO_4217
public import Stripe_Calls_1
public import Stripe_Contracts_3
public import Stripe_Types
public import Stripe_Types_1
public import Stripe_Types_6
public import Stripe_Types_7

extension Stripe.Path {
    public struct Customer: Sendable {
        package let contract: StripeContracts.API
        package let customer: String
    }
}

extension Stripe.Path {
    public func customer(_ customer: String) -> Stripe.Path.Customer { .init(contract: contract, customer: customer) }
}

extension Stripe.Path.Customer {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> StripeContracts3.Customers.Reply.Get {
        try await self.contract.customers.get(customer: self.customer, StripeContracts3.Customers.Request.GetQuery(expand: expand))
    }

    public func update(
        address: Stripe.Change<StripeContracts3.Customers.Request.Update.Address>? = nil,
        balance: Int64? = nil,
        bankAccount: StripeContracts3.Customers.Request.Update.BankAccount? = nil,
        businessName: Stripe.Change<String>? = nil,
        card: StripeContracts3.Customers.Request.Update.Card? = nil,
        cashBalance: StripeContracts3.Customers.Request.Update.CashBalance? = nil,
        defaultAlipayAccount: String? = nil,
        defaultBankAccount: String? = nil,
        defaultCard: String? = nil,
        defaultSource: String? = nil,
        description: String? = nil,
        email: String? = nil,
        expand: [String]? = nil,
        individualName: Stripe.Change<String>? = nil,
        invoicePrefix: String? = nil,
        invoiceSettings: StripeContracts3.Customers.Request.Update.InvoiceSettings? = nil,
        metadata: Stripe.Change<[String: String]>? = nil,
        name: String? = nil,
        nextInvoiceSequence: Int64? = nil,
        phone: String? = nil,
        preferredLocales: [String]? = nil,
        shipping: Stripe.Change<StripeContracts3.Customers.Request.Update.Shipping>? = nil,
        source: String? = nil,
        tax: StripeContracts3.Customers.Request.Update.Tax? = nil,
        taxExempt: Stripe.Change<StripeContracts3.Customers.Request.Update.TaxExempt>? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.Customer {
        try await self.contract.customers.update(
            customer: self.customer,
            StripeContracts3.Customers.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts3.Customers.Request.Update(
                address: address,
                balance: balance,
                bankAccount: bankAccount,
                businessName: businessName,
                card: card,
                cashBalance: cashBalance,
                defaultAlipayAccount: defaultAlipayAccount,
                defaultBankAccount: defaultBankAccount,
                defaultCard: defaultCard,
                defaultSource: defaultSource,
                description: description,
                email: email,
                expand: expand,
                individualName: individualName,
                invoicePrefix: invoicePrefix,
                invoiceSettings: invoiceSettings,
                metadata: metadata,
                name: name,
                nextInvoiceSequence: nextInvoiceSequence,
                phone: phone,
                preferredLocales: preferredLocales,
                shipping: shipping,
                source: source,
                tax: tax,
                taxExempt: taxExempt
            )
        )
    }

    public func delete() async throws(Stripe.Failure) -> Stripe.DeletedCustomer { try await self.contract.customers.delete(customer: self.customer) }

    public func fundingInstructions(
        bankTransfer: StripeContracts3.Customers.Request.FundingInstructions.BankTransfer,
        currency: Coder::Coder.Text<ISO.`4217`.Code>,
        expand: [String]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.FundingInstructions {
        try await self.contract.customers.fundingInstructions(
            customer: self.customer,
            StripeContracts3.Customers.Request.FundingInstructionsHeaders(idempotencyKey: idempotencyKey),
            StripeContracts3.Customers.Request.FundingInstructions(bankTransfer: bankTransfer, currency: currency, expand: expand)
        )
    }
}
