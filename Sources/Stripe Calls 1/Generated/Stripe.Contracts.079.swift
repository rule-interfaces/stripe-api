public import Stripe_Contracts_4
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path.FinancialConnections {
    public struct Account: Sendable {
        package let contract: StripeContracts.API
        package let account: String
    }
}

extension Stripe.Path.FinancialConnections {
    public func account(_ account: String) -> Stripe.Path.FinancialConnections.Account { .init(contract: contract, account: account) }
}

extension Stripe.Path.FinancialConnections.Account {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.FinancialConnectionsAccount {
        try await self.contract.financialConnections.accounts.get(account: self.account, StripeContracts4.FinancialConnections.Accounts.Request.GetQuery(expand: expand))
    }

    public func disconnect(expand: [String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.FinancialConnectionsAccount {
        try await self.contract.financialConnections.accounts.disconnect(
            account: self.account,
            StripeContracts4.FinancialConnections.Accounts.Request.DisconnectHeaders(idempotencyKey: idempotencyKey),
            StripeContracts4.FinancialConnections.Accounts.Request.Disconnect(expand: expand)
        )
    }

    public func refresh(
        features: [StripeContracts4.FinancialConnections.Accounts.Request.Refresh.Features],
        expand: [String]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.FinancialConnectionsAccount {
        try await self.contract.financialConnections.accounts.refresh(
            account: self.account,
            StripeContracts4.FinancialConnections.Accounts.Request.RefreshHeaders(idempotencyKey: idempotencyKey),
            StripeContracts4.FinancialConnections.Accounts.Request.Refresh(features: features, expand: expand)
        )
    }

    public func subscribe(features: [String], expand: [String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.FinancialConnectionsAccount {
        try await self.contract.financialConnections.accounts.subscribe(
            account: self.account,
            StripeContracts4.FinancialConnections.Accounts.Request.SubscribeHeaders(idempotencyKey: idempotencyKey),
            StripeContracts4.FinancialConnections.Accounts.Request.Subscribe(features: features, expand: expand)
        )
    }

    public func unsubscribe(features: [String], expand: [String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.FinancialConnectionsAccount {
        try await self.contract.financialConnections.accounts.unsubscribe(
            account: self.account,
            StripeContracts4.FinancialConnections.Accounts.Request.UnsubscribeHeaders(idempotencyKey: idempotencyKey),
            StripeContracts4.FinancialConnections.Accounts.Request.Unsubscribe(features: features, expand: expand)
        )
    }
}
