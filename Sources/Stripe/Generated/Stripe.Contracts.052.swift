public import Stripe_Calls_1
import Stripe_Contracts_1
import Stripe_Contracts_11
public import Stripe_Types
public import Stripe_Types_4

extension Stripe.Path.V2.Core.Vault {
    public struct GbBankAccount: Sendable {
        package let contract: StripeContracts.API
        package let id: String
    }
}

extension Stripe.Path.V2.Core.Vault {
    public func gbBankAccount(_ id: String) -> Stripe.Path.V2.Core.Vault.GbBankAccount { .init(contract: contract, id: id) }
}

extension Stripe.Path.V2.Core.Vault.GbBankAccount {
    public func get() async throws(Stripe.Failure) -> Stripe.V2CoreVaultGbBankAccount { try await self.contract.v2.core.vault.gbBankAccounts.get(id: self.id) }

    public func archive(idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.V2CoreVaultGbBankAccount {
        try await self.contract.v2.core.vault.gbBankAccounts.archive(id: self.id, StripeContracts1.V2.Core.Vault.GbBankAccounts.Request.ArchiveHeaders(idempotencyKey: idempotencyKey))
    }

    public func unarchive(idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.V2CoreVaultGbBankAccount {
        try await self.contract.v2.core.vault.gbBankAccounts.unarchive(id: self.id, StripeContracts1.V2.Core.Vault.GbBankAccounts.Request.UnarchiveHeaders(idempotencyKey: idempotencyKey))
    }
}
