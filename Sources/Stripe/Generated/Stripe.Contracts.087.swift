public import Stripe_Calls_1
import Stripe_Contracts_1
import Stripe_Contracts_11
public import Stripe_Types
public import Stripe_Types_4

extension Stripe.Path.V2.MoneyManagement {
    public struct PayoutMethod: Sendable {
        package let contract: StripeContracts.API
        package let id: String
    }
}

extension Stripe.Path.V2.MoneyManagement {
    public func payoutMethod(_ id: String) -> Stripe.Path.V2.MoneyManagement.PayoutMethod { .init(contract: contract, id: id) }
}

extension Stripe.Path.V2.MoneyManagement.PayoutMethod {
    public func get() async throws(Stripe.Failure) -> Stripe.V2MoneyManagementPayoutMethod { try await self.contract.v2.moneyManagement.payoutMethods.get(id: self.id) }

    public func archive(idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.V2MoneyManagementPayoutMethod {
        try await self.contract.v2.moneyManagement.payoutMethods.archive(id: self.id, StripeContracts1.V2.MoneyManagement.PayoutMethods.Request.ArchiveHeaders(idempotencyKey: idempotencyKey))
    }

    public func unarchive(idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.V2MoneyManagementPayoutMethod {
        try await self.contract.v2.moneyManagement.payoutMethods.unarchive(id: self.id, StripeContracts1.V2.MoneyManagement.PayoutMethods.Request.UnarchiveHeaders(idempotencyKey: idempotencyKey))
    }
}
