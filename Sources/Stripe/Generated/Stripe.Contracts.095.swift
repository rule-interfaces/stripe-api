public import Stripe_Calls_1
import Stripe_Contracts_11
public import Stripe_Contracts_2
public import Stripe_Types

extension Stripe.Path.V2.Signals {
    public struct AccountSignals: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.V2.Signals {
    public var accountSignals: Stripe.Path.V2.Signals.AccountSignals { .init(contract: contract) }
}

extension Stripe.Path.V2.Signals.AccountSignals {
    public func list(
        accountDetails: StripeContracts2.V2.Signals.AccountSignals.Request.ListQuery.AccountDetails,
        type: [StripeContracts2.V2.Signals.AccountSignals.Request.ListQuery.TypeValue],
        created: StripeContracts2.V2.Signals.AccountSignals.Request.ListQuery.Created? = nil,
        latestPerType: Bool? = nil,
        limit: Int64? = nil,
        page: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts2.V2.Signals.AccountSignals.Reply.List {
        try await self.contract.v2.signals.accountSignals.list(
            StripeContracts2.V2.Signals.AccountSignals.Request.ListQuery(accountDetails: accountDetails, type: type, created: created, latestPerType: latestPerType, limit: limit, page: page)
        )
    }
}
