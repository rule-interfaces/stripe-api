public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportingReportRun: Hashable, Sendable, JSON.Coded {
        public var created: Int64
        public var id: String
        public var livemode: Bool
        public let object: Stripe.ReportingReportRun.Object
        public var parameters: Stripe.FinancialReportingFinanceReportRunRunParameters
        public var reportType: String
        public var status: String
        public var error: String?
        public var result: Stripe.File?
        public var succeededAt: Int64?

        public init(
            created: Int64,
            id: String,
            livemode: Bool,
            parameters: Stripe.FinancialReportingFinanceReportRunRunParameters,
            reportType: String,
            status: String,
            error: String? = nil,
            result: Stripe.File? = nil,
            succeededAt: Int64? = nil
        ) {
            self.created = created
            self.id = id
            self.livemode = livemode
            self.parameters = parameters
            self.reportType = reportType
            self.status = status
            self.error = error
            self.result = result
            self.succeededAt = succeededAt
            self.object = .reportingReportRun
        }

        private init(
            created: Int64,
            id: String,
            livemode: Bool,
            object: Stripe.ReportingReportRun.Object,
            parameters: Stripe.FinancialReportingFinanceReportRunRunParameters,
            reportType: String,
            status: String,
            error: String?,
            result: Stripe.File?,
            succeededAt: Int64?
        ) {
            self.created = created
            self.id = id
            self.livemode = livemode
            self.object = object
            self.parameters = parameters
            self.reportType = reportType
            self.status = status
            self.error = error
            self.result = result
            self.succeededAt = succeededAt
        }
    }
}

extension Stripe.ReportingReportRun.Object {
    public var description: String { rawValue }
}

extension Stripe.ReportingReportRun {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case reportingReportRun = "reporting.report_run"
    }
}
