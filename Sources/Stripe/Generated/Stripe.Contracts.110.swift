public import Stripe_Calls_1
public import Stripe_Contracts_2
public import Stripe_Types
public import Stripe_Types_4
public import Stripe_Types_7

extension Stripe.Path.AccountStep {
    public struct BankAccount: Sendable {
        package let contract: StripeContracts.API
        package let account: String
        package let id: String
    }
}

extension Stripe.Path.AccountStep {
    public func bankAccount(_ id: String) -> Stripe.Path.AccountStep.BankAccount { .init(contract: contract, account: account, id: id) }
}

extension Stripe.Path.AccountStep.BankAccount {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.ExternalAccount {
        try await self.contract.accounts.bankAccounts.get(account: self.account, id: self.id, StripeContracts2.Accounts.BankAccounts.Request.GetQuery(expand: expand))
    }

    public func update(
        accountHolderName: String? = nil,
        accountHolderType: Stripe.Change<StripeContracts2.Accounts.BankAccounts.Request.Update.AccountHolderType>? = nil,
        accountType: StripeContracts2.Accounts.BankAccounts.Request.Update.AccountType? = nil,
        addressCity: String? = nil,
        addressCountry: String? = nil,
        addressLine1: String? = nil,
        addressLine2: String? = nil,
        addressState: String? = nil,
        addressZip: String? = nil,
        defaultForCurrency: Bool? = nil,
        documents: StripeContracts2.Accounts.BankAccounts.Request.Update.Documents? = nil,
        expMonth: String? = nil,
        expYear: String? = nil,
        expand: [String]? = nil,
        metadata: Stripe.Change<[String: String]>? = nil,
        name: String? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.ExternalAccount {
        try await self.contract.accounts.bankAccounts.update(
            account: self.account,
            id: self.id,
            StripeContracts2.Accounts.BankAccounts.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts2.Accounts.BankAccounts.Request.Update(
                accountHolderName: accountHolderName,
                accountHolderType: accountHolderType,
                accountType: accountType,
                addressCity: addressCity,
                addressCountry: addressCountry,
                addressLine1: addressLine1,
                addressLine2: addressLine2,
                addressState: addressState,
                addressZip: addressZip,
                defaultForCurrency: defaultForCurrency,
                documents: documents,
                expMonth: expMonth,
                expYear: expYear,
                expand: expand,
                metadata: metadata,
                name: name
            )
        )
    }

    public func delete() async throws(Stripe.Failure) -> Stripe.DeletedExternalAccount { try await self.contract.accounts.bankAccounts.delete(account: self.account, id: self.id) }
}
