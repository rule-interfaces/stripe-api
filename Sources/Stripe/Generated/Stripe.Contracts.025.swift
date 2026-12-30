public import Stripe_Calls_1
public import Stripe_Contracts_9
public import Stripe_Types
public import Stripe_Types_6

extension Stripe.Path.Treasury.FinancialAccount {
    public struct Features: Sendable {
        package let contract: StripeContracts.API
        package let financialAccount: String
    }
}

extension Stripe.Path.Treasury.FinancialAccount {
    public var features: Stripe.Path.Treasury.FinancialAccount.Features { .init(contract: contract, financialAccount: financialAccount) }
}

extension Stripe.Path.Treasury.FinancialAccount.Features {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.TreasuryFinancialAccountFeatures {
        try await self.contract.treasury.financialAccounts.features.get(financialAccount: self.financialAccount, StripeContracts9.Treasury.FinancialAccounts.Features.Request.GetQuery(expand: expand))
    }

    public func update(
        cardIssuing: StripeContracts9.Treasury.FinancialAccounts.Features.Request.Update.CardIssuing? = nil,
        depositInsurance: StripeContracts9.Treasury.FinancialAccounts.Features.Request.Update.DepositInsurance? = nil,
        expand: [String]? = nil,
        financialAddresses: StripeContracts9.Treasury.FinancialAccounts.Features.Request.Update.FinancialAddresses? = nil,
        inboundTransfers: StripeContracts9.Treasury.FinancialAccounts.Features.Request.Update.InboundTransfers? = nil,
        intraStripeFlows: StripeContracts9.Treasury.FinancialAccounts.Features.Request.Update.IntraStripeFlows? = nil,
        outboundPayments: StripeContracts9.Treasury.FinancialAccounts.Features.Request.Update.OutboundPayments? = nil,
        outboundTransfers: StripeContracts9.Treasury.FinancialAccounts.Features.Request.Update.OutboundTransfers? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.TreasuryFinancialAccountFeatures {
        try await self.contract.treasury.financialAccounts.features.update(
            financialAccount: self.financialAccount,
            StripeContracts9.Treasury.FinancialAccounts.Features.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts9.Treasury.FinancialAccounts.Features.Request.Update(
                cardIssuing: cardIssuing,
                depositInsurance: depositInsurance,
                expand: expand,
                financialAddresses: financialAddresses,
                inboundTransfers: inboundTransfers,
                intraStripeFlows: intraStripeFlows,
                outboundPayments: outboundPayments,
                outboundTransfers: outboundTransfers
            )
        )
    }
}
