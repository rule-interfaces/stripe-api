public import Stripe_Calls_1
public import Stripe_Contracts_9
public import Stripe_Types
public import Stripe_Types_6

extension Stripe.Path.Treasury {
    public struct FinancialAccounts: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.Treasury {
    public var financialAccounts: Stripe.Path.Treasury.FinancialAccounts { .init(contract: contract) }
}

extension Stripe.Path.Treasury.FinancialAccounts {
    public func list(
        created: StripeContracts9.Treasury.FinancialAccounts.Request.ListQuery.Created? = nil,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil,
        status: StripeContracts9.Treasury.FinancialAccounts.Request.ListQuery.Status? = nil
    ) async throws(Stripe.Failure) -> StripeContracts9.Treasury.FinancialAccounts.Reply.List {
        try await self.contract.treasury.financialAccounts.list(
            StripeContracts9.Treasury.FinancialAccounts.Request.ListQuery(created: created, endingBefore: endingBefore, expand: expand, limit: limit, startingAfter: startingAfter, status: status)
        )
    }

    public func create(
        supportedCurrencies: [String],
        expand: [String]? = nil,
        features: StripeContracts9.Treasury.FinancialAccounts.Request.Create.Features? = nil,
        metadata: [String: String]? = nil,
        nickname: Stripe.Change<String>? = nil,
        platformRestrictions: StripeContracts9.Treasury.FinancialAccounts.Request.Create.PlatformRestrictions? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.TreasuryFinancialAccount {
        try await self.contract.treasury.financialAccounts.create(
            StripeContracts9.Treasury.FinancialAccounts.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts9.Treasury.FinancialAccounts.Request.Create(
                supportedCurrencies: supportedCurrencies,
                expand: expand,
                features: features,
                metadata: metadata,
                nickname: nickname,
                platformRestrictions: platformRestrictions
            )
        )
    }
}
