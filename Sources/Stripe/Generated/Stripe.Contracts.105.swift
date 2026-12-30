public import Stripe_Calls_1
public import Stripe_Contracts_2
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path.AccountStep {
    public struct ExternalAccounts: Sendable {
        package let contract: StripeContracts.API
        package let account: String
    }
}

extension Stripe.Path.AccountStep {
    public var externalAccounts: Stripe.Path.AccountStep.ExternalAccounts { .init(contract: contract, account: account) }
}

extension Stripe.Path.AccountStep.ExternalAccounts {
    public func list(
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        object: StripeContracts2.Accounts.ExternalAccounts.Request.ListQuery.Object? = nil,
        startingAfter: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts2.Accounts.ExternalAccounts.Reply.List {
        try await self.contract.accounts.externalAccounts.list(
            account: self.account,
            StripeContracts2.Accounts.ExternalAccounts.Request.ListQuery(endingBefore: endingBefore, expand: expand, limit: limit, object: object, startingAfter: startingAfter)
        )
    }

    public func create(
        bankAccount: StripeContracts2.Accounts.ExternalAccounts.Request.Create.BankAccount? = nil,
        defaultForCurrency: Bool? = nil,
        expand: [String]? = nil,
        externalAccount: String? = nil,
        metadata: [String: String]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.ExternalAccount {
        try await self.contract.accounts.externalAccounts.create(
            account: self.account,
            StripeContracts2.Accounts.ExternalAccounts.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts2.Accounts.ExternalAccounts.Request.Create(
                bankAccount: bankAccount,
                defaultForCurrency: defaultForCurrency,
                expand: expand,
                externalAccount: externalAccount,
                metadata: metadata
            )
        )
    }
}
