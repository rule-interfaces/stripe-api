import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stripe_Types
public import Stripe_Types_1
public import Stripe_Types_6

extension StripeContracts9.TestHelpers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TestClocks: TestClocks.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts9.TestHelpers.TestClocks.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts9.TestHelpers.TestClocks.Reply.List
            func create(
                _ headers: StripeContracts9.TestHelpers.TestClocks.Request.CreateHeaders,
                _ request: StripeContracts9.TestHelpers.TestClocks.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.TestHelpersTestClock
            func get(testClock: String, _ query: StripeContracts9.TestHelpers.TestClocks.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.TestHelpersTestClock
            func delete(testClock: String) async throws(Stripe.Failure) -> Stripe.DeletedTestHelpersTestClock
            func advance(
                testClock: String,
                _ headers: StripeContracts9.TestHelpers.TestClocks.Request.AdvanceHeaders,
                _ request: StripeContracts9.TestHelpers.TestClocks.Request.Advance
            ) async throws(Stripe.Failure) -> Stripe.TestHelpersTestClock
        }
    }
}

extension StripeContracts9.TestHelpers.TestClocks: HTTP.Interface {}

extension StripeContracts9.TestHelpers.TestClocks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/test_helpers/test_clocks"
        HTTP.Query.form(StripeContracts9.TestHelpers.TestClocks.Request.ListQuery.self)
    }
}

extension StripeContracts9.TestHelpers.TestClocks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/test_helpers/test_clocks"
        HTTP.Header.record(StripeContracts9.TestHelpers.TestClocks.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts9.TestHelpers.TestClocks.Request.Create.self)
    }
}

extension StripeContracts9.TestHelpers.TestClocks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/test_helpers/test_clocks"
        \.testClock
        HTTP.Query.form(StripeContracts9.TestHelpers.TestClocks.Request.GetQuery.self)
    }
}

extension StripeContracts9.TestHelpers.TestClocks.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/test_helpers/test_clocks"
        \.testClock
    }
}

extension StripeContracts9.TestHelpers.TestClocks.Advance: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/test_helpers/test_clocks"
        \.testClock
        "advance"
        HTTP.Header.record(StripeContracts9.TestHelpers.TestClocks.Request.AdvanceHeaders.self)
        HTTP.Body.form(StripeContracts9.TestHelpers.TestClocks.Request.Advance.self)
    }
}

extension StripeContracts9.TestHelpers.TestClocks {
    public enum Request {}
}

extension StripeContracts9.TestHelpers.TestClocks.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var startingAfter: String?

        public init(endingBefore: String? = nil, expand: [String]? = nil, limit: Int64? = nil, startingAfter: String? = nil) {
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.startingAfter = startingAfter
        }
    }
}

extension StripeContracts9.TestHelpers.TestClocks.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.TestHelpers.TestClocks.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var frozenTime: Int64
        public var customer: String?
        public var expand: [String]?
        public var name: String?

        public init(frozenTime: Int64, customer: String? = nil, expand: [String]? = nil, name: String? = nil) {
            self.frozenTime = frozenTime
            self.customer = customer
            self.expand = expand
            self.name = name
        }
    }
}

extension StripeContracts9.TestHelpers.TestClocks.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts9.TestHelpers.TestClocks.Request {
    public struct AdvanceHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.TestHelpers.TestClocks.Request {
    @Form(keys: .snake)
    public struct Advance: Hashable, Sendable, Form.Coded {
        public var frozenTime: Int64
        public var expand: [String]?

        public init(frozenTime: Int64, expand: [String]? = nil) {
            self.frozenTime = frozenTime
            self.expand = expand
        }
    }
}

extension StripeContracts9.TestHelpers.TestClocks {
    public enum Reply {}
}

extension StripeContracts9.TestHelpers.TestClocks.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.TestHelpersTestClock]
        public var hasMore: Bool
        public let object: StripeContracts9.TestHelpers.TestClocks.Reply.List.Object
        public var url: String

        public init(data: [Stripe.TestHelpersTestClock], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.TestHelpersTestClock], hasMore: Bool, object: StripeContracts9.TestHelpers.TestClocks.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts9.TestHelpers.TestClocks.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts9.TestHelpers.TestClocks.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts9.TestHelpers.TestClocks.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts9.TestHelpers.TestClocks.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.TestHelpers.TestClocks.Request.AdvanceHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts9.TestHelpers.TestClocks.Request.AdvanceHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
