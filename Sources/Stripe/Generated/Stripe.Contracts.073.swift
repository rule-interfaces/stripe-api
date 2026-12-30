public import Stripe_Calls_1
public import Stripe_Contracts_1
import Stripe_Contracts_11
public import Stripe_Types

extension Stripe.Path.V2.MoneyManagement {
    public struct ReceivedCredits: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.V2.MoneyManagement {
    public var receivedCredits: Stripe.Path.V2.MoneyManagement.ReceivedCredits { .init(contract: contract) }
}

extension Stripe.Path.V2.MoneyManagement.ReceivedCredits {
    public func list(
        created: StripeContracts1.V2.MoneyManagement.ReceivedCredits.Request.ListQuery.Created? = nil,
        limit: Int64? = nil,
        page: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts1.V2.MoneyManagement.ReceivedCredits.Reply.List {
        try await self.contract.v2.moneyManagement.receivedCredits.list(StripeContracts1.V2.MoneyManagement.ReceivedCredits.Request.ListQuery(created: created, limit: limit, page: page))
    }
}
