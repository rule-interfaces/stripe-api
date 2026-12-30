public import Stripe_Calls_1
public import Stripe_Contracts_1
import Stripe_Contracts_11
public import Stripe_Types
public import Stripe_Types_4

extension Stripe.Path.V2.Core.Vault {
    public struct UsBankAccounts: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.V2.Core.Vault {
    public var usBankAccounts: Stripe.Path.V2.Core.Vault.UsBankAccounts { .init(contract: contract) }
}

extension Stripe.Path.V2.Core.Vault.UsBankAccounts {
    public func list(
        limit: Int64? = nil,
        page: String? = nil,
        verificationStatus: StripeContracts1.V2.Core.Vault.UsBankAccounts.Request.ListQuery.VerificationStatus? = nil
    ) async throws(Stripe.Failure) -> StripeContracts1.V2.Core.Vault.UsBankAccounts.Reply.List {
        try await self.contract.v2.core.vault.usBankAccounts.list(StripeContracts1.V2.Core.Vault.UsBankAccounts.Request.ListQuery(limit: limit, page: page, verificationStatus: verificationStatus))
    }

    public func create(
        accountNumber: String,
        currency: String,
        bankAccountType: StripeContracts1.V2.Core.Vault.UsBankAccounts.Request.Create.BankAccountType? = nil,
        fedwireRoutingNumber: String? = nil,
        routingNumber: String? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.V2CoreVaultUsBankAccount {
        try await self.contract.v2.core.vault.usBankAccounts.create(
            StripeContracts1.V2.Core.Vault.UsBankAccounts.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts1.V2.Core.Vault.UsBankAccounts.Request.Create(
                accountNumber: accountNumber,
                currency: currency,
                bankAccountType: bankAccountType,
                fedwireRoutingNumber: fedwireRoutingNumber,
                routingNumber: routingNumber
            )
        )
    }
}
