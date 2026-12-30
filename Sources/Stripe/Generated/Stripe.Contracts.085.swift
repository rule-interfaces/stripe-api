public import Stripe_Calls_1
public import Stripe_Contracts_1
import Stripe_Contracts_11
public import Stripe_Types
public import Stripe_Types_5

extension Stripe.Path.V2.MoneyManagement {
    public struct OutboundSetupIntent: Sendable {
        package let contract: StripeContracts.API
        package let id: String
    }
}

extension Stripe.Path.V2.MoneyManagement {
    public func outboundSetupIntent(_ id: String) -> Stripe.Path.V2.MoneyManagement.OutboundSetupIntent { .init(contract: contract, id: id) }
}

extension Stripe.Path.V2.MoneyManagement.OutboundSetupIntent {
    public func get() async throws(Stripe.Failure) -> Stripe.V2MoneyManagementOutboundSetupIntent { try await self.contract.v2.moneyManagement.outboundSetupIntents.get(id: self.id) }

    public func update(
        payoutMethod: String? = nil,
        payoutMethodData: StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Request.Update.PayoutMethodData? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.V2MoneyManagementOutboundSetupIntent {
        try await self.contract.v2.moneyManagement.outboundSetupIntents.update(
            id: self.id,
            StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Request.Update(payoutMethod: payoutMethod, payoutMethodData: payoutMethodData)
        )
    }

    public func cancel(idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.V2MoneyManagementOutboundSetupIntent {
        try await self.contract.v2.moneyManagement.outboundSetupIntents.cancel(
            id: self.id,
            StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Request.CancelHeaders(idempotencyKey: idempotencyKey)
        )
    }
}
