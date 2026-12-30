public import Stripe_Calls_1
public import Stripe_Contracts_2
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path.AccountStep {
    public struct BankAccounts: Sendable {
        package let contract: StripeContracts.API
        package let account: String
    }
}

extension Stripe.Path.AccountStep {
    public var bankAccounts: Stripe.Path.AccountStep.BankAccounts { .init(contract: contract, account: account) }
}

extension Stripe.Path.AccountStep.BankAccounts {
    public func create(
        bankAccount: StripeContracts2.Accounts.BankAccounts.Request.Create.BankAccount? = nil,
        defaultForCurrency: Bool? = nil,
        expand: [String]? = nil,
        externalAccount: String? = nil,
        metadata: [String: String]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.ExternalAccount {
        try await self.contract.accounts.bankAccounts.create(
            account: self.account,
            StripeContracts2.Accounts.BankAccounts.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts2.Accounts.BankAccounts.Request.Create(
                bankAccount: bankAccount,
                defaultForCurrency: defaultForCurrency,
                expand: expand,
                externalAccount: externalAccount,
                metadata: metadata
            )
        )
    }
}
