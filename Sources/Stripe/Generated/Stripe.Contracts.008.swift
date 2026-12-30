public import Stripe_Calls_1
public import Stripe_Contracts_9
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path {
    public struct Tokens: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var tokens: Stripe.Path.Tokens { .init(contract: contract) }
}

extension Stripe.Path.Tokens {
    public func create(
        account: StripeContracts9.Tokens.Request.Create.Account? = nil,
        bankAccount: StripeContracts9.Tokens.Request.Create.BankAccount? = nil,
        card: StripeContracts9.Tokens.Request.Create.Card? = nil,
        customer: String? = nil,
        cvcUpdate: StripeContracts9.Tokens.Request.Create.CvcUpdate? = nil,
        expand: [String]? = nil,
        person: StripeContracts9.Tokens.Request.Create.Person? = nil,
        pii: StripeContracts9.Tokens.Request.Create.Pii? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.Token {
        try await self.contract.tokens.create(
            StripeContracts9.Tokens.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts9.Tokens.Request.Create(account: account, bankAccount: bankAccount, card: card, customer: customer, cvcUpdate: cvcUpdate, expand: expand, person: person, pii: pii)
        )
    }
}
