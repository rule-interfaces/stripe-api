import Stripe_Contracts_7
public import Stripe_Types
public import Stripe_Types_2

extension Stripe.Path.Reporting {
    public struct ReportType: Sendable {
        package let contract: StripeContracts.API
        package let reportType: String
    }
}

extension Stripe.Path.Reporting {
    public func reportType(_ reportType: String) -> Stripe.Path.Reporting.ReportType { .init(contract: contract, reportType: reportType) }
}

extension Stripe.Path.Reporting.ReportType {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.ReportingReportType {
        try await self.contract.reporting.reportTypes.get(reportType: self.reportType, StripeContracts7.Reporting.ReportTypes.Request.GetQuery(expand: expand))
    }
}
