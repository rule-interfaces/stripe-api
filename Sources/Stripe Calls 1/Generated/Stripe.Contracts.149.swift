public import Stripe_Contracts_7
public import Stripe_Types
public import Stripe_Types_5

extension Stripe.Path.Reporting {
    public struct ReportRuns: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.Reporting {
    public var reportRuns: Stripe.Path.Reporting.ReportRuns { .init(contract: contract) }
}

extension Stripe.Path.Reporting.ReportRuns {
    public func list(
        created: StripeContracts7.Reporting.ReportRuns.Request.ListQuery.Created? = nil,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts7.Reporting.ReportRuns.Reply.List {
        try await self.contract.reporting.reportRuns.list(
            StripeContracts7.Reporting.ReportRuns.Request.ListQuery(created: created, endingBefore: endingBefore, expand: expand, limit: limit, startingAfter: startingAfter)
        )
    }

    public func create(
        reportType: String,
        expand: [String]? = nil,
        parameters: StripeContracts7.Reporting.ReportRuns.Request.Create.Parameters? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.ReportingReportRun {
        try await self.contract.reporting.reportRuns.create(
            StripeContracts7.Reporting.ReportRuns.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts7.Reporting.ReportRuns.Request.Create(reportType: reportType, expand: expand, parameters: parameters)
        )
    }
}
