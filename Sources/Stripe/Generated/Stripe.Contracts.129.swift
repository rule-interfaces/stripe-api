public import Stripe_Calls_1
public import Stripe_Contracts_3
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path.Customer {
    public struct BankAccounts: Sendable {
        package let contract: StripeContracts.API
        package let customer: String
    }
}

extension Stripe.Path.Customer {
    public var bankAccounts: Stripe.Path.Customer.BankAccounts { .init(contract: contract, customer: customer) }
}

extension Stripe.Path.Customer.BankAccounts {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts3.Customers.BankAccounts.Reply.List {
        try await self.contract.customers.bankAccounts.list(
            customer: self.customer,
            StripeContracts3.Customers.BankAccounts.Request.ListQuery(endingBefore: endingBefore, expand: expand, limit: limit, startingAfter: startingAfter)
        )
    }

    public func create(
        alipayAccount: String? = nil,
        bankAccount: StripeContracts3.Customers.BankAccounts.Request.Create.BankAccount? = nil,
        card: StripeContracts3.Customers.BankAccounts.Request.Create.Card? = nil,
        expand: [String]? = nil,
        metadata: [String: String]? = nil,
        source: String? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.PaymentSource {
        try await self.contract.customers.bankAccounts.create(
            customer: self.customer,
            StripeContracts3.Customers.BankAccounts.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts3.Customers.BankAccounts.Request.Create(alipayAccount: alipayAccount, bankAccount: bankAccount, card: card, expand: expand, metadata: metadata, source: source)
        )
    }
}
