public import Stripe_Calls_1
public import Stripe_Contracts_3
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path.Customer {
    public struct TaxIds: Sendable {
        package let contract: StripeContracts.API
        package let customer: String
    }
}

extension Stripe.Path.Customer {
    public var taxIds: Stripe.Path.Customer.TaxIds { .init(contract: contract, customer: customer) }
}

extension Stripe.Path.Customer.TaxIds {
    public func list(
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts3.Customers.TaxIds.Reply.List {
        try await self.contract.customers.taxIds.list(
            customer: self.customer,
            StripeContracts3.Customers.TaxIds.Request.ListQuery(endingBefore: endingBefore, expand: expand, limit: limit, startingAfter: startingAfter)
        )
    }

    public func create(
        type: StripeContracts3.Customers.TaxIds.Request.Create.TypeValue,
        value: String,
        expand: [String]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.TaxId {
        try await self.contract.customers.taxIds.create(
            customer: self.customer,
            StripeContracts3.Customers.TaxIds.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts3.Customers.TaxIds.Request.Create(type: type, value: value, expand: expand)
        )
    }
}
