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
public import Stripe_Types_5

extension StripeContracts8.Tax {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Locations: Locations.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts8.Tax.Locations.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts8.Tax.Locations.Reply.List
            func create(_ headers: StripeContracts8.Tax.Locations.Request.CreateHeaders, _ request: StripeContracts8.Tax.Locations.Request.Create) async throws(Stripe.Failure) -> Stripe.TaxLocation
            func get(location: String, _ query: StripeContracts8.Tax.Locations.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.TaxLocation
        }
    }
}

extension StripeContracts8.Tax.Locations: HTTP.Interface {}

extension StripeContracts8.Tax.Locations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/tax/locations"
        HTTP.Query.form(StripeContracts8.Tax.Locations.Request.ListQuery.self)
    }
}

extension StripeContracts8.Tax.Locations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/tax/locations"
        HTTP.Header.record(StripeContracts8.Tax.Locations.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts8.Tax.Locations.Request.Create.self)
    }
}

extension StripeContracts8.Tax.Locations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/tax/locations"
        \.location
        HTTP.Query.form(StripeContracts8.Tax.Locations.Request.GetQuery.self)
    }
}

extension StripeContracts8.Tax.Locations {
    public enum Request {}
}

extension StripeContracts8.Tax.Locations.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Tax.Locations.Request.ListQuery.TypeValue
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var startingAfter: String?

        public init(endingBefore: String? = nil, expand: [String]? = nil, limit: Int64? = nil, startingAfter: String? = nil) {
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.startingAfter = startingAfter
            self.type = .performance
        }

        private init(type: StripeContracts8.Tax.Locations.Request.ListQuery.TypeValue, endingBefore: String?, expand: [String]?, limit: Int64?, startingAfter: String?) {
            self.type = type
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.startingAfter = startingAfter
        }
    }
}

extension StripeContracts8.Tax.Locations.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts8.Tax.Locations.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var address: StripeContracts8.Tax.Locations.Request.Create.Address
        public let type: StripeContracts8.Tax.Locations.Request.Create.TypeValue
        public var description: String?
        public var expand: [String]?

        public init(address: StripeContracts8.Tax.Locations.Request.Create.Address, description: String? = nil, expand: [String]? = nil) {
            self.address = address
            self.description = description
            self.expand = expand
            self.type = .performance
        }

        private init(address: StripeContracts8.Tax.Locations.Request.Create.Address, type: StripeContracts8.Tax.Locations.Request.Create.TypeValue, description: String?, expand: [String]?) {
            self.address = address
            self.type = type
            self.description = description
            self.expand = expand
        }
    }
}

extension StripeContracts8.Tax.Locations.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts8.Tax.Locations {
    public enum Reply {}
}

extension StripeContracts8.Tax.Locations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.TaxLocation]
        public var hasMore: Bool
        public let object: StripeContracts8.Tax.Locations.Reply.List.Object
        public var url: String

        public init(data: [Stripe.TaxLocation], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.TaxLocation], hasMore: Bool, object: StripeContracts8.Tax.Locations.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts8.Tax.Locations.Request.ListQuery.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Locations.Request.ListQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case performance
    }
}

extension StripeContracts8.Tax.Locations.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Locations.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts8.Tax.Locations.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts8.Tax.Locations.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts8.Tax.Locations.Request.Create.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Locations.Request.Create {
    @Form(keys: .snake)
    public struct Address: Hashable, Sendable, Form.Coded {
        public var country: String
        public var city: Stripe.Change<String>?
        public var line1: Stripe.Change<String>?
        public var line2: Stripe.Change<String>?
        public var postalCode: Stripe.Change<String>?
        public var state: Stripe.Change<String>?

        public init(
            country: String,
            city: Stripe.Change<String>? = nil,
            line1: Stripe.Change<String>? = nil,
            line2: Stripe.Change<String>? = nil,
            postalCode: Stripe.Change<String>? = nil,
            state: Stripe.Change<String>? = nil
        ) {
            self.country = country
            self.city = city
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
        }
    }
}

extension StripeContracts8.Tax.Locations.Request.Create {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case performance
    }
}
