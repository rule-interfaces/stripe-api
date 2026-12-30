public import Stripe_Calls_1
public import Stripe_Contracts_1
import Stripe_Contracts_11
public import Stripe_Types
public import Stripe_Types_4

extension Stripe.Path.V2.Core.Vault {
    public struct GbBankAccounts: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.V2.Core.Vault {
    public var gbBankAccounts: Stripe.Path.V2.Core.Vault.GbBankAccounts { .init(contract: contract) }
}

extension Stripe.Path.V2.Core.Vault.GbBankAccounts {
    public func list(limit: Int64? = nil, page: String? = nil) async throws(Stripe.Failure) -> StripeContracts1.V2.Core.Vault.GbBankAccounts.Reply.List {
        try await self.contract.v2.core.vault.gbBankAccounts.list(StripeContracts1.V2.Core.Vault.GbBankAccounts.Request.ListQuery(limit: limit, page: page))
    }

    public func create(
        currency: String,
        accountNumber: String? = nil,
        bankAccountType: StripeContracts1.V2.Core.Vault.GbBankAccounts.Request.Create.BankAccountType? = nil,
        iban: String? = nil,
        sortCode: String? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.V2CoreVaultGbBankAccount {
        try await self.contract.v2.core.vault.gbBankAccounts.create(
            StripeContracts1.V2.Core.Vault.GbBankAccounts.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts1.V2.Core.Vault.GbBankAccounts.Request.Create(currency: currency, accountNumber: accountNumber, bankAccountType: bankAccountType, iban: iban, sortCode: sortCode)
        )
    }
}
