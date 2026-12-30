public import Stripe_Calls_1
public import Stripe_Contracts_3
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path.Customer {
    public struct Card: Sendable {
        package let contract: StripeContracts.API
        package let customer: String
        package let id: String
    }
}

extension Stripe.Path.Customer {
    public func card(_ id: String) -> Stripe.Path.Customer.Card { .init(contract: contract, customer: customer, id: id) }
}

extension Stripe.Path.Customer.Card {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.Card {
        try await self.contract.customers.cards.get(customer: self.customer, id: self.id, StripeContracts3.Customers.Cards.Request.GetQuery(expand: expand))
    }

    public func update(
        accountHolderName: String? = nil,
        accountHolderType: StripeContracts3.Customers.Cards.Request.Update.AccountHolderType? = nil,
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
        owner: StripeContracts3.Customers.Cards.Request.Update.Owner? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts3.Customers.Cards.Reply.Update {
        try await self.contract.customers.cards.update(
            customer: self.customer,
            id: self.id,
            StripeContracts3.Customers.Cards.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts3.Customers.Cards.Request.Update(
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

    public func delete(expand: [String]? = nil) async throws(Stripe.Failure) -> StripeContracts3.Customers.Cards.Reply.Delete {
        try await self.contract.customers.cards.delete(customer: self.customer, id: self.id, StripeContracts3.Customers.Cards.Request.Delete(expand: expand))
    }
}
