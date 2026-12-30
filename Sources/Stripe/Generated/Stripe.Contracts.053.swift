public import Stripe_Calls_1
import Stripe_Contracts_1
import Stripe_Contracts_11
public import Stripe_Types
public import Stripe_Types_4

extension Stripe.Path.V2.Core.Vault {
    public struct UsBankAccount: Sendable {
        package let contract: StripeContracts.API
        package let id: String
    }
}

extension Stripe.Path.V2.Core.Vault {
    public func usBankAccount(_ id: String) -> Stripe.Path.V2.Core.Vault.UsBankAccount { .init(contract: contract, id: id) }
}

extension Stripe.Path.V2.Core.Vault.UsBankAccount {
    public func get() async throws(Stripe.Failure) -> Stripe.V2CoreVaultUsBankAccount { try await self.contract.v2.core.vault.usBankAccounts.get(id: self.id) }

    public func update(fedwireRoutingNumber: String? = nil, routingNumber: String? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.V2CoreVaultUsBankAccount {
        try await self.contract.v2.core.vault.usBankAccounts.update(
            id: self.id,
            StripeContracts1.V2.Core.Vault.UsBankAccounts.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts1.V2.Core.Vault.UsBankAccounts.Request.Update(fedwireRoutingNumber: fedwireRoutingNumber, routingNumber: routingNumber)
        )
    }

    public func archive(idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.V2CoreVaultUsBankAccount {
        try await self.contract.v2.core.vault.usBankAccounts.archive(id: self.id, StripeContracts1.V2.Core.Vault.UsBankAccounts.Request.ArchiveHeaders(idempotencyKey: idempotencyKey))
    }

    public func confirmMicrodeposits(amounts: [Int64]? = nil, descriptorCode: String? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.V2CoreVaultUsBankAccount {
        try await self.contract.v2.core.vault.usBankAccounts.confirmMicrodeposits(
            id: self.id,
            StripeContracts1.V2.Core.Vault.UsBankAccounts.Request.ConfirmMicrodepositsHeaders(idempotencyKey: idempotencyKey),
            StripeContracts1.V2.Core.Vault.UsBankAccounts.Request.ConfirmMicrodeposits(amounts: amounts, descriptorCode: descriptorCode)
        )
    }

    public func sendMicrodeposits(idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.V2CoreVaultUsBankAccount {
        try await self.contract.v2.core.vault.usBankAccounts.sendMicrodeposits(
            id: self.id,
            StripeContracts1.V2.Core.Vault.UsBankAccounts.Request.SendMicrodepositsHeaders(idempotencyKey: idempotencyKey)
        )
    }

    public func unarchive(idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.V2CoreVaultUsBankAccount {
        try await self.contract.v2.core.vault.usBankAccounts.unarchive(id: self.id, StripeContracts1.V2.Core.Vault.UsBankAccounts.Request.UnarchiveHeaders(idempotencyKey: idempotencyKey))
    }
}
