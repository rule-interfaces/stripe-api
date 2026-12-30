public import Stripe_Calls_1
public import Stripe_Contracts_3
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path.Customer {
    public struct Sources: Sendable {
        package let contract: StripeContracts.API
        package let customer: String
    }
}

extension Stripe.Path.Customer {
    public var sources: Stripe.Path.Customer.Sources { .init(contract: contract, customer: customer) }
}

extension Stripe.Path.Customer.Sources {
    public func list(
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        object: String? = nil,
        startingAfter: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts3.Customers.Sources.Reply.List {
        try await self.contract.customers.sources.list(
            customer: self.customer,
            StripeContracts3.Customers.Sources.Request.ListQuery(endingBefore: endingBefore, expand: expand, limit: limit, object: object, startingAfter: startingAfter)
        )
    }

    public func create(
        alipayAccount: String? = nil,
        bankAccount: StripeContracts3.Customers.Sources.Request.Create.BankAccount? = nil,
        card: StripeContracts3.Customers.Sources.Request.Create.Card? = nil,
        expand: [String]? = nil,
        metadata: [String: String]? = nil,
        source: String? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.PaymentSource {
        try await self.contract.customers.sources.create(
            customer: self.customer,
            StripeContracts3.Customers.Sources.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts3.Customers.Sources.Request.Create(alipayAccount: alipayAccount, bankAccount: bankAccount, card: card, expand: expand, metadata: metadata, source: source)
        )
    }
}
