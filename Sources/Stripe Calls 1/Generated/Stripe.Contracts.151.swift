import Stripe_Contracts_7
public import Stripe_Types
public import Stripe_Types_5

extension Stripe.Path.Reporting {
    public struct ReportRun: Sendable {
        package let contract: StripeContracts.API
        package let reportRun: String
    }
}

extension Stripe.Path.Reporting {
    public func reportRun(_ reportRun: String) -> Stripe.Path.Reporting.ReportRun { .init(contract: contract, reportRun: reportRun) }
}

extension Stripe.Path.Reporting.ReportRun {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.ReportingReportRun {
        try await self.contract.reporting.reportRuns.get(reportRun: self.reportRun, StripeContracts7.Reporting.ReportRuns.Request.GetQuery(expand: expand))
    }
}
