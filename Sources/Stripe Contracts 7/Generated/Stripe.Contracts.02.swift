public import Coder
import Coder_Macros
public import Form
import Form_ISO_4217
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import ISO_4217
public import Interface
public import JSON
import JSON_ISO_4217
public import JSON_Macros
public import Stripe_Types
public import Stripe_Types_5

extension StripeContracts7.Reporting {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ReportRuns: ReportRuns.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts7.Reporting.ReportRuns.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts7.Reporting.ReportRuns.Reply.List
            func create(
                _ headers: StripeContracts7.Reporting.ReportRuns.Request.CreateHeaders,
                _ request: StripeContracts7.Reporting.ReportRuns.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.ReportingReportRun
            func get(reportRun: String, _ query: StripeContracts7.Reporting.ReportRuns.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.ReportingReportRun
        }
    }
}

extension StripeContracts7.Reporting.ReportRuns: HTTP.Interface {}

extension StripeContracts7.Reporting.ReportRuns.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/reporting/report_runs"
        HTTP.Query.form(StripeContracts7.Reporting.ReportRuns.Request.ListQuery.self)
    }
}

extension StripeContracts7.Reporting.ReportRuns.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/reporting/report_runs"
        HTTP.Header.record(StripeContracts7.Reporting.ReportRuns.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts7.Reporting.ReportRuns.Request.Create.self)
    }
}

extension StripeContracts7.Reporting.ReportRuns.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/reporting/report_runs"
        \.reportRun
        HTTP.Query.form(StripeContracts7.Reporting.ReportRuns.Request.GetQuery.self)
    }
}

extension StripeContracts7.Reporting.ReportRuns {
    public enum Request {}
}

extension StripeContracts7.Reporting.ReportRuns.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var created: StripeContracts7.Reporting.ReportRuns.Request.ListQuery.Created?
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var startingAfter: String?

        public init(
            created: StripeContracts7.Reporting.ReportRuns.Request.ListQuery.Created? = nil,
            endingBefore: String? = nil,
            expand: [String]? = nil,
            limit: Int64? = nil,
            startingAfter: String? = nil
        ) {
            self.created = created
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.startingAfter = startingAfter
        }
    }
}

extension StripeContracts7.Reporting.ReportRuns.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts7.Reporting.ReportRuns.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var reportType: String
        public var expand: [String]?
        public var parameters: StripeContracts7.Reporting.ReportRuns.Request.Create.Parameters?

        public init(reportType: String, expand: [String]? = nil, parameters: StripeContracts7.Reporting.ReportRuns.Request.Create.Parameters? = nil) {
            self.reportType = reportType
            self.expand = expand
            self.parameters = parameters
        }
    }
}

extension StripeContracts7.Reporting.ReportRuns.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts7.Reporting.ReportRuns {
    public enum Reply {}
}

extension StripeContracts7.Reporting.ReportRuns.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.ReportingReportRun]
        public var hasMore: Bool
        public let object: StripeContracts7.Reporting.ReportRuns.Reply.List.Object
        public var url: String

        public init(data: [Stripe.ReportingReportRun], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.ReportingReportRun], hasMore: Bool, object: StripeContracts7.Reporting.ReportRuns.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts7.Reporting.ReportRuns.Request.ListQuery.Created {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(StripeContracts7.Reporting.ReportRuns.Request.ListQuery.Created.RangeQuerySpecs.fields, node) { return .rangeQuerySpecs(value) }
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .rangeQuerySpecs(let value): try StripeContracts7.Reporting.ReportRuns.Request.ListQuery.Created.RangeQuerySpecs.fields.serialize(value, into: &node)
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension StripeContracts7.Reporting.ReportRuns.Request.ListQuery.Created {
    @Form(keys: .snake)
    public struct RangeQuerySpecs: Hashable, Sendable, Form.Coded {
        public var gt: Int64?
        public var gte: Int64?
        public var lt: Int64?
        public var lte: Int64?

        public init(gt: Int64? = nil, gte: Int64? = nil, lt: Int64? = nil, lte: Int64? = nil) {
            self.gt = gt
            self.gte = gte
            self.lt = lt
            self.lte = lte
        }
    }
}

extension StripeContracts7.Reporting.ReportRuns.Request.ListQuery {
    public indirect enum Created: Hashable, Sendable, Form.Coded {
        case rangeQuerySpecs(StripeContracts7.Reporting.ReportRuns.Request.ListQuery.Created.RangeQuerySpecs)
        case integer(Int64)
    }
}

extension StripeContracts7.Reporting.ReportRuns.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts7.Reporting.ReportRuns.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts7.Reporting.ReportRuns.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts7.Reporting.ReportRuns.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts7.Reporting.ReportRuns.Request.Create.Parameters.ReportingCategory {
    public var description: String { rawValue }
}

extension StripeContracts7.Reporting.ReportRuns.Request.Create.Parameters {
    public enum ReportingCategory: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case advance
        case advanceFunding = "advance_funding"
        case anticipationRepayment = "anticipation_repayment"
        case charge
        case chargeFailure = "charge_failure"
        case climateOrderPurchase = "climate_order_purchase"
        case climateOrderRefund = "climate_order_refund"
        case connectCollectionTransfer = "connect_collection_transfer"
        case connectReservedFunds = "connect_reserved_funds"
        case contribution
        case dispute
        case disputeReversal = "dispute_reversal"
        case fee
        case financingPaydown = "financing_paydown"
        case financingPaydownReversal = "financing_paydown_reversal"
        case financingPayout = "financing_payout"
        case financingPayoutReversal = "financing_payout_reversal"
        case issuingAuthorizationHold = "issuing_authorization_hold"
        case issuingAuthorizationRelease = "issuing_authorization_release"
        case issuingDispute = "issuing_dispute"
        case issuingTransaction = "issuing_transaction"
        case networkCost = "network_cost"
        case otherAdjustment = "other_adjustment"
        case partialCaptureReversal = "partial_capture_reversal"
        case payout
        case payoutReversal = "payout_reversal"
        case platformEarning = "platform_earning"
        case platformEarningRefund = "platform_earning_refund"
        case refund
        case refundFailure = "refund_failure"
        case riskReservedFunds = "risk_reserved_funds"
        case tax
        case topup
        case topupReversal = "topup_reversal"
        case transfer
        case transferReversal = "transfer_reversal"
        case unreconciledCustomerFunds = "unreconciled_customer_funds"
    }
}

extension StripeContracts7.Reporting.ReportRuns.Request.Create {
    @Form(keys: .snake)
    public struct Parameters: Hashable, Sendable, Form.Coded {
        public var columns: [String]?
        public var connectedAccount: String?
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>?
        public var intervalEnd: Int64?
        public var intervalStart: Int64?
        public var payout: String?
        public var reportingCategory: StripeContracts7.Reporting.ReportRuns.Request.Create.Parameters.ReportingCategory?
        public var taxInvoiceMonth: String?
        public var timezone: String?

        public init(
            columns: [String]? = nil,
            connectedAccount: String? = nil,
            currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            intervalEnd: Int64? = nil,
            intervalStart: Int64? = nil,
            payout: String? = nil,
            reportingCategory: StripeContracts7.Reporting.ReportRuns.Request.Create.Parameters.ReportingCategory? = nil,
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
