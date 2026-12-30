public import Stripe_Calls_1
public import Stripe_Contracts_9
public import Stripe_Types
public import Stripe_Types_6

extension Stripe.Path.Treasury {
    public struct FinancialAccount: Sendable {
        package let contract: StripeContracts.API
        package let financialAccount: String
    }
}

extension Stripe.Path.Treasury {
    public func financialAccount(_ financialAccount: String) -> Stripe.Path.Treasury.FinancialAccount { .init(contract: contract, financialAccount: financialAccount) }
}

extension Stripe.Path.Treasury.FinancialAccount {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.TreasuryFinancialAccount {
        try await self.contract.treasury.financialAccounts.get(financialAccount: self.financialAccount, StripeContracts9.Treasury.FinancialAccounts.Request.GetQuery(expand: expand))
    }

    public func update(
        expand: [String]? = nil,
        features: StripeContracts9.Treasury.FinancialAccounts.Request.Update.Features? = nil,
        forwardingSettings: StripeContracts9.Treasury.FinancialAccounts.Request.Update.ForwardingSettings? = nil,
        metadata: [String: String]? = nil,
        nickname: Stripe.Change<String>? = nil,
        platformRestrictions: StripeContracts9.Treasury.FinancialAccounts.Request.Update.PlatformRestrictions? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.TreasuryFinancialAccount {
        try await self.contract.treasury.financialAccounts.update(
            financialAccount: self.financialAccount,
            StripeContracts9.Treasury.FinancialAccounts.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts9.Treasury.FinancialAccounts.Request.Update(
                expand: expand,
                features: features,
                forwardingSettings: forwardingSettings,
                metadata: metadata,
                nickname: nickname,
                platformRestrictions: platformRestrictions
            )
        )
    }

    public func close(
        expand: [String]? = nil,
        forwardingSettings: StripeContracts9.Treasury.FinancialAccounts.Request.Close.ForwardingSettings? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.TreasuryFinancialAccount {
        try await self.contract.treasury.financialAccounts.close(
            financialAccount: self.financialAccount,
            StripeContracts9.Treasury.FinancialAccounts.Request.CloseHeaders(idempotencyKey: idempotencyKey),
            StripeContracts9.Treasury.FinancialAccounts.Request.Close(expand: expand, forwardingSettings: forwardingSettings)
        )
    }
}
