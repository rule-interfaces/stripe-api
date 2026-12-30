public import Stripe_Calls_1
import Stripe_Contracts_1
import Stripe_Contracts_11
public import Stripe_Types
public import Stripe_Types_4

extension Stripe.Path.V2.MoneyManagement {
    public struct OutboundPayment: Sendable {
        package let contract: StripeContracts.API
        package let id: String
    }
}

extension Stripe.Path.V2.MoneyManagement {
    public func outboundPayment(_ id: String) -> Stripe.Path.V2.MoneyManagement.OutboundPayment { .init(contract: contract, id: id) }
}

extension Stripe.Path.V2.MoneyManagement.OutboundPayment {
    public func get() async throws(Stripe.Failure) -> Stripe.V2MoneyManagementOutboundPayment { try await self.contract.v2.moneyManagement.outboundPayments.get(id: self.id) }

    public func cancel(idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.V2MoneyManagementOutboundPayment {
        try await self.contract.v2.moneyManagement.outboundPayments.cancel(id: self.id, StripeContracts1.V2.MoneyManagement.OutboundPayments.Request.CancelHeaders(idempotencyKey: idempotencyKey))
    }
}
