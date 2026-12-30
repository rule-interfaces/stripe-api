public import Stripe_Calls_1
import Stripe_Contracts_7
public import Stripe_Types
public import Stripe_Types_5

extension Stripe.Path.Source {
    public struct SourceTransaction: Sendable {
        package let contract: StripeContracts.API
        package let source: String
        package let sourceTransaction: String
    }
}

extension Stripe.Path.Source {
    public func sourceTransaction(_ sourceTransaction: String) -> Stripe.Path.Source.SourceTransaction { .init(contract: contract, source: source, sourceTransaction: sourceTransaction) }
}

extension Stripe.Path.Source.SourceTransaction {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.SourceTransaction {
        try await self.contract.sources.sourceTransactions.get(
            source: self.source,
            sourceTransaction: self.sourceTransaction,
            StripeContracts7.Sources.SourceTransactions.Request.GetQuery(expand: expand)
        )
    }
}
