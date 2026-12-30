public import Stripe_Calls_1
public import Stripe_Contracts_3
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path.Customer {
    public struct Source: Sendable {
        package let contract: StripeContracts.API
        package let customer: String
        package let id: String
    }
}

extension Stripe.Path.Customer {
    public func source(_ id: String) -> Stripe.Path.Customer.Source { .init(contract: contract, customer: customer, id: id) }
}

extension Stripe.Path.Customer.Source {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.PaymentSource {
        try await self.contract.customers.sources.get(customer: self.customer, id: self.id, StripeContracts3.Customers.Sources.Request.GetQuery(expand: expand))
    }

    public func update(
        accountHolderName: String? = nil,
        accountHolderType: StripeContracts3.Customers.Sources.Request.Update.AccountHolderType? = nil,
        addressCity: String? = nil,
        addressCountry: String? = nil,
        addressLine1: String? = nil,
        addressLine2: String? = nil,
        addressState: String? = nil,
        addressZip: String? = nil,
        expMonth: String? = nil,
        expYear: String? = nil,
        expand: [String]? = nil,
        metadata: Stripe.Change<[String: String]>? = nil,
        name: String? = nil,
        owner: StripeContracts3.Customers.Sources.Request.Update.Owner? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts3.Customers.Sources.Reply.Update {
        try await self.contract.customers.sources.update(
            customer: self.customer,
            id: self.id,
            StripeContracts3.Customers.Sources.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts3.Customers.Sources.Request.Update(
                accountHolderName: accountHolderName,
                accountHolderType: accountHolderType,
                addressCity: addressCity,
                addressCountry: addressCountry,
                addressLine1: addressLine1,
                addressLine2: addressLine2,
                addressState: addressState,
                addressZip: addressZip,
                expMonth: expMonth,
                expYear: expYear,
                expand: expand,
                metadata: metadata,
                name: name,
                owner: owner
            )
        )
    }

    public func delete(expand: [String]? = nil) async throws(Stripe.Failure) -> StripeContracts3.Customers.Sources.Reply.Delete {
        try await self.contract.customers.sources.delete(customer: self.customer, id: self.id, StripeContracts3.Customers.Sources.Request.Delete(expand: expand))
    }

    public func verify(amounts: [Int64]? = nil, expand: [String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.BankAccount {
        try await self.contract.customers.sources.verify(
            customer: self.customer,
            id: self.id,
            StripeContracts3.Customers.Sources.Request.VerifyHeaders(idempotencyKey: idempotencyKey),
            StripeContracts3.Customers.Sources.Request.Verify(amounts: amounts, expand: expand)
        )
    }
}
