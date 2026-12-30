public import Stripe_Calls_1
public import Stripe_Contracts_1
import Stripe_Contracts_11
public import Stripe_Types
public import Stripe_Types_5

extension Stripe.Path.V2.MoneyManagement {
    public struct OutboundSetupIntents: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.V2.MoneyManagement {
    public var outboundSetupIntents: Stripe.Path.V2.MoneyManagement.OutboundSetupIntents { .init(contract: contract) }
}

extension Stripe.Path.V2.MoneyManagement.OutboundSetupIntents {
    public func list(limit: Int64? = nil, page: String? = nil) async throws(Stripe.Failure) -> StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Reply.List {
        try await self.contract.v2.moneyManagement.outboundSetupIntents.list(StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Request.ListQuery(limit: limit, page: page))
    }

    public func create(
        payoutMethod: String? = nil,
        payoutMethodData: StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Request.Create.PayoutMethodData? = nil,
        usageIntent: StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Request.Create.UsageIntent? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.V2MoneyManagementOutboundSetupIntent {
        try await self.contract.v2.moneyManagement.outboundSetupIntents.create(
            StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Request.Create(payoutMethod: payoutMethod, payoutMethodData: payoutMethodData, usageIntent: usageIntent)
        )
    }
}
