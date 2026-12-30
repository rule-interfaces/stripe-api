public import Stripe_Contracts_7
public import Stripe_Types

extension Stripe.Path.Reporting {
    public struct ReportTypes: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.Reporting {
    public var reportTypes: Stripe.Path.Reporting.ReportTypes { .init(contract: contract) }
}

extension Stripe.Path.Reporting.ReportTypes {
    public func list(expand: [String]? = nil) async throws(Stripe.Failure) -> StripeContracts7.Reporting.ReportTypes.Reply.List {
        try await self.contract.reporting.reportTypes.list(StripeContracts7.Reporting.ReportTypes.Request.ListQuery(expand: expand))
    }
}
