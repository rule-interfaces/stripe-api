public import Stripe_Calls_1
public import Stripe_Contracts_1
import Stripe_Contracts_11
public import Stripe_Types

extension Stripe.Path.V2.MoneyManagement {
    public struct Adjustments: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.V2.MoneyManagement {
    public var adjustments: Stripe.Path.V2.MoneyManagement.Adjustments { .init(contract: contract) }
}

extension Stripe.Path.V2.MoneyManagement.Adjustments {
    public func list(
        adjustedFlow: String? = nil,
        created: StripeContracts1.V2.MoneyManagement.Adjustments.Request.ListQuery.Created? = nil,
        limit: Int64? = nil,
        page: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts1.V2.MoneyManagement.Adjustments.Reply.List {
        try await self.contract.v2.moneyManagement.adjustments.list(
            StripeContracts1.V2.MoneyManagement.Adjustments.Request.ListQuery(adjustedFlow: adjustedFlow, created: created, limit: limit, page: page)
        )
    }
}
