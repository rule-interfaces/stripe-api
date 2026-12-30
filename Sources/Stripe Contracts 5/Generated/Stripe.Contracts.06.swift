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

extension StripeContracts5.Issuing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PhysicalBundles: PhysicalBundles.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts5.Issuing.PhysicalBundles.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts5.Issuing.PhysicalBundles.Reply.List
            func get(physicalBundle: String, _ query: StripeContracts5.Issuing.PhysicalBundles.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.IssuingPhysicalBundle
        }
    }
}

extension StripeContracts5.Issuing.PhysicalBundles: HTTP.Interface {}

extension StripeContracts5.Issuing.PhysicalBundles.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/issuing/physical_bundles"
        HTTP.Query.form(StripeContracts5.Issuing.PhysicalBundles.Request.ListQuery.self)
    }
}

extension StripeContracts5.Issuing.PhysicalBundles.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/issuing/physical_bundles"
        \.physicalBundle
        HTTP.Query.form(StripeContracts5.Issuing.PhysicalBundles.Request.GetQuery.self)
    }
}

extension StripeContracts5.Issuing.PhysicalBundles {
    public enum Request {}
}

extension StripeContracts5.Issuing.PhysicalBundles.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var startingAfter: String?
        public var status: StripeContracts5.Issuing.PhysicalBundles.Request.ListQuery.Status?
        public var type: StripeContracts5.Issuing.PhysicalBundles.Request.ListQuery.TypeValue?

        public init(
            endingBefore: String? = nil,
            expand: [String]? = nil,
            limit: Int64? = nil,
            startingAfter: String? = nil,
            status: StripeContracts5.Issuing.PhysicalBundles.Request.ListQuery.Status? = nil,
            type: StripeContracts5.Issuing.PhysicalBundles.Request.ListQuery.TypeValue? = nil
        ) {
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.startingAfter = startingAfter
            self.status = status
            self.type = type
        }
    }
}

extension StripeContracts5.Issuing.PhysicalBundles.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts5.Issuing.PhysicalBundles {
    public enum Reply {}
}

extension StripeContracts5.Issuing.PhysicalBundles.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.IssuingPhysicalBundle]
        public var hasMore: Bool
        public let object: StripeContracts5.Issuing.PhysicalBundles.Reply.List.Object
        public var url: String

        public init(data: [Stripe.IssuingPhysicalBundle], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.IssuingPhysicalBundle], hasMore: Bool, object: StripeContracts5.Issuing.PhysicalBundles.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts5.Issuing.PhysicalBundles.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension StripeContracts5.Issuing.PhysicalBundles.Request.ListQuery.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts5.Issuing.PhysicalBundles.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case inactive
        case review
    }
}

extension StripeContracts5.Issuing.PhysicalBundles.Request.ListQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case custom
        case standard
    }
}

extension StripeContracts5.Issuing.PhysicalBundles.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts5.Issuing.PhysicalBundles.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}
