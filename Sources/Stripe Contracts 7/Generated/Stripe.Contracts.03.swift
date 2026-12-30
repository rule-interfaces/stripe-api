public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stripe_Types
public import Stripe_Types_2

extension StripeContracts7.Reporting {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ReportTypes: ReportTypes.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts7.Reporting.ReportTypes.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts7.Reporting.ReportTypes.Reply.List
            func get(reportType: String, _ query: StripeContracts7.Reporting.ReportTypes.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.ReportingReportType
        }
    }
}

extension StripeContracts7.Reporting.ReportTypes: HTTP.Interface {}

extension StripeContracts7.Reporting.ReportTypes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/reporting/report_types"
        HTTP.Query.form(StripeContracts7.Reporting.ReportTypes.Request.ListQuery.self)
    }
}

extension StripeContracts7.Reporting.ReportTypes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/reporting/report_types"
        \.reportType
        HTTP.Query.form(StripeContracts7.Reporting.ReportTypes.Request.GetQuery.self)
    }
}

extension StripeContracts7.Reporting.ReportTypes {
    public enum Request {}
}

extension StripeContracts7.Reporting.ReportTypes.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts7.Reporting.ReportTypes.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts7.Reporting.ReportTypes {
    public enum Reply {}
}

extension StripeContracts7.Reporting.ReportTypes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.ReportingReportType]
        public var hasMore: Bool
        public let object: StripeContracts7.Reporting.ReportTypes.Reply.List.Object
        public var url: String

        public init(data: [Stripe.ReportingReportType], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.ReportingReportType], hasMore: Bool, object: StripeContracts7.Reporting.ReportTypes.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts7.Reporting.ReportTypes.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts7.Reporting.ReportTypes.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}
