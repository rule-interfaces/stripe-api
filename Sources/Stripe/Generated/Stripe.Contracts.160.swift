public import Stripe_Calls_1
public import Stripe_Contracts_5
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path {
    public struct LinkedAccount: Sendable {
        package let contract: StripeContracts.API
        package let account: String
    }
}

extension Stripe.Path {
    public func linkedAccount(_ account: String) -> Stripe.Path.LinkedAccount { .init(contract: contract, account: account) }
}

extension Stripe.Path.LinkedAccount {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.FinancialConnectionsAccount {
        try await self.contract.linkedAccounts.get(account: self.account, StripeContracts5.LinkedAccounts.Request.GetQuery(expand: expand))
    }

    public func disconnect(expand: [String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.FinancialConnectionsAccount {
        try await self.contract.linkedAccounts.disconnect(
            account: self.account,
            StripeContracts5.LinkedAccounts.Request.DisconnectHeaders(idempotencyKey: idempotencyKey),
            StripeContracts5.LinkedAccounts.Request.Disconnect(expand: expand)
        )
    }

    public func refresh(
        features: [StripeContracts5.LinkedAccounts.Request.Refresh.Features],
        expand: [String]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.FinancialConnectionsAccount {
        try await self.contract.linkedAccounts.refresh(
            account: self.account,
            StripeContracts5.LinkedAccounts.Request.RefreshHeaders(idempotencyKey: idempotencyKey),
            StripeContracts5.LinkedAccounts.Request.Refresh(features: features, expand: expand)
        )
    }
}
