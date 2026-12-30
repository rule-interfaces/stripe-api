public import Coder
public import ISO_4217
public import Stripe_Calls_1
public import Stripe_Contracts_3
public import Stripe_Types

extension Stripe.Path.Customer {
    public struct BalanceTransactions: Sendable {
        package let contract: StripeContracts.API
        package let customer: String
    }
}

extension Stripe.Path.Customer {
    public var balanceTransactions: Stripe.Path.Customer.BalanceTransactions { .init(contract: contract, customer: customer) }
}

extension Stripe.Path.Customer.BalanceTransactions {
    public func list(
        created: StripeContracts3.Customers.BalanceTransactions.Request.ListQuery.Created? = nil,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        invoice: String? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts3.Customers.BalanceTransactions.Reply.List {
        try await self.contract.customers.balanceTransactions.list(
            customer: self.customer,
            StripeContracts3.Customers.BalanceTransactions.Request.ListQuery(created: created, endingBefore: endingBefore, expand: expand, invoice: invoice, limit: limit, startingAfter: startingAfter)
        )
    }

    public func create(
        amount: Int64,
        currency: Coder::Coder.Text<ISO.`4217`.Code>,
        description: String? = nil,
        expand: [String]? = nil,
        metadata: Stripe.Change<[String: String]>? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.CustomerBalanceTransaction {
        try await self.contract.customers.balanceTransactions.create(
            customer: self.customer,
            StripeContracts3.Customers.BalanceTransactions.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts3.Customers.BalanceTransactions.Request.Create(amount: amount, currency: currency, description: description, expand: expand, metadata: metadata)
        )
    }
}
