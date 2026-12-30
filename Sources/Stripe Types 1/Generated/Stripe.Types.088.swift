public import Coder
public import ISO_4217
public import JSON
import JSON_ISO_4217
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FinancialReportingFinanceReportRunRunParameters: Hashable, Sendable, JSON.Coded {
        public var columns: [String]?
        public var connectedAccount: String?
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>?
        public var intervalEnd: Int64?
        public var intervalStart: Int64?
        public var payout: String?
        public var reportingCategory: String?
        public var taxInvoiceMonth: String?
        public var timezone: String?

        public init(
            columns: [String]? = nil,
            connectedAccount: String? = nil,
            currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            intervalEnd: Int64? = nil,
            intervalStart: Int64? = nil,
            payout: String? = nil,
            reportingCategory: String? = nil,
            taxInvoiceMonth: String? = nil,
            timezone: String? = nil
        ) {
            self.columns = columns
            self.connectedAccount = connectedAccount
            self.currency = currency
            self.intervalEnd = intervalEnd
            self.intervalStart = intervalStart
            self.payout = payout
            self.reportingCategory = reportingCategory
            self.taxInvoiceMonth = taxInvoiceMonth
            self.timezone = timezone
        }
    }
}
