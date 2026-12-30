public import Stripe_Calls_1
public import Stripe_Contracts_1
import Stripe_Contracts_11
public import Stripe_Types

extension Stripe.Path.V2.MoneyManagement {
    public struct PayoutMethods: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.V2.MoneyManagement {
    public var payoutMethods: Stripe.Path.V2.MoneyManagement.PayoutMethods { .init(contract: contract) }
}

extension Stripe.Path.V2.MoneyManagement.PayoutMethods {
    public func list(
        limit: Int64? = nil,
        page: String? = nil,
        usageStatus: StripeContracts1.V2.MoneyManagement.PayoutMethods.Request.ListQuery.UsageStatus? = nil
    ) async throws(Stripe.Failure) -> StripeContracts1.V2.MoneyManagement.PayoutMethods.Reply.List {
        try await self.contract.v2.moneyManagement.payoutMethods.list(StripeContracts1.V2.MoneyManagement.PayoutMethods.Request.ListQuery(limit: limit, page: page, usageStatus: usageStatus))
    }
}
