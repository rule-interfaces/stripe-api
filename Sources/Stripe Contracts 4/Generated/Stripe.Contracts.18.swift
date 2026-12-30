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
public import Stripe_Types_5

extension StripeContracts4.Identity {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct VerificationReports: VerificationReports.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts4.Identity.VerificationReports.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts4.Identity.VerificationReports.Reply.List
            func get(report: String, _ query: StripeContracts4.Identity.VerificationReports.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.IdentityVerificationReport
        }
    }
}

extension StripeContracts4.Identity.VerificationReports: HTTP.Interface {}

extension StripeContracts4.Identity.VerificationReports.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/identity/verification_reports"
        HTTP.Query.form(StripeContracts4.Identity.VerificationReports.Request.ListQuery.self)
    }
}

extension StripeContracts4.Identity.VerificationReports.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/identity/verification_reports"
        \.report
        HTTP.Query.form(StripeContracts4.Identity.VerificationReports.Request.GetQuery.self)
    }
}

extension StripeContracts4.Identity.VerificationReports {
    public enum Request {}
}

extension StripeContracts4.Identity.VerificationReports.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var clientReferenceId: String?
        public var created: StripeContracts4.Identity.VerificationReports.Request.ListQuery.Created?
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var startingAfter: String?
        public var type: StripeContracts4.Identity.VerificationReports.Request.ListQuery.TypeValue?
        public var verificationSession: String?

        public init(
            clientReferenceId: String? = nil,
            created: StripeContracts4.Identity.VerificationReports.Request.ListQuery.Created? = nil,
            endingBefore: String? = nil,
            expand: [String]? = nil,
            limit: Int64? = nil,
            startingAfter: String? = nil,
            type: StripeContracts4.Identity.VerificationReports.Request.ListQuery.TypeValue? = nil,
            verificationSession: String? = nil
        ) {
            self.clientReferenceId = clientReferenceId
            self.created = created
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.startingAfter = startingAfter
            self.type = type
            self.verificationSession = verificationSession
        }
    }
}

extension StripeContracts4.Identity.VerificationReports.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts4.Identity.VerificationReports {
    public enum Reply {}
}

extension StripeContracts4.Identity.VerificationReports.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.IdentityVerificationReport]
        public var hasMore: Bool
        public let object: StripeContracts4.Identity.VerificationReports.Reply.List.Object
        public var url: String

        public init(data: [Stripe.IdentityVerificationReport], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.IdentityVerificationReport], hasMore: Bool, object: StripeContracts4.Identity.VerificationReports.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts4.Identity.VerificationReports.Request.ListQuery.Created {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(StripeContracts4.Identity.VerificationReports.Request.ListQuery.Created.RangeQuerySpecs.fields, node) { return .rangeQuerySpecs(value) }
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .rangeQuerySpecs(let value): try StripeContracts4.Identity.VerificationReports.Request.ListQuery.Created.RangeQuerySpecs.fields.serialize(value, into: &node)
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension StripeContracts4.Identity.VerificationReports.Request.ListQuery.Created {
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

extension StripeContracts4.Identity.VerificationReports.Request.ListQuery.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts4.Identity.VerificationReports.Request.ListQuery {
    public indirect enum Created: Hashable, Sendable, Form.Coded {
        case rangeQuerySpecs(StripeContracts4.Identity.VerificationReports.Request.ListQuery.Created.RangeQuerySpecs)
        case integer(Int64)
    }
}

extension StripeContracts4.Identity.VerificationReports.Request.ListQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case document
        case idNumber = "id_number"
    }
}

extension StripeContracts4.Identity.VerificationReports.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts4.Identity.VerificationReports.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}
