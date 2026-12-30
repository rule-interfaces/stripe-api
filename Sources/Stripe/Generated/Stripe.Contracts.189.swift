public import Stripe_Calls_1
public import Stripe_Contracts_7
public import Stripe_Types

extension Stripe.Path.Source {
    public struct SourceTransactions: Sendable {
        package let contract: StripeContracts.API
        package let source: String
    }
}

extension Stripe.Path.Source {
    public var sourceTransactions: Stripe.Path.Source.SourceTransactions { .init(contract: contract, source: source) }
}

extension Stripe.Path.Source.SourceTransactions {
    public func list(
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts7.Sources.SourceTransactions.Reply.List {
        try await self.contract.sources.sourceTransactions.list(
            source: self.source,
            StripeContracts7.Sources.SourceTransactions.Request.ListQuery(endingBefore: endingBefore, expand: expand, limit: limit, startingAfter: startingAfter)
        )
    }
}
