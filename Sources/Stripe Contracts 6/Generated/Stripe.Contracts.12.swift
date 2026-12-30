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
public import Stripe_Types_6

extension StripeContracts6.ProductCatalog {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TrialOffers: TrialOffers.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts6.ProductCatalog.TrialOffers.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts6.ProductCatalog.TrialOffers.Reply.List
            func create(
                _ headers: StripeContracts6.ProductCatalog.TrialOffers.Request.CreateHeaders,
                _ request: StripeContracts6.ProductCatalog.TrialOffers.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.ProductCatalogTrialOffer
            func get(id: String, _ query: StripeContracts6.ProductCatalog.TrialOffers.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.ProductCatalogTrialOffer
            func update(
                id: String,
                _ headers: StripeContracts6.ProductCatalog.TrialOffers.Request.UpdateHeaders,
                _ request: StripeContracts6.ProductCatalog.TrialOffers.Request.Update
            ) async throws(Stripe.Failure) -> Stripe.ProductCatalogTrialOffer
        }
    }
}

extension StripeContracts6.ProductCatalog.TrialOffers: HTTP.Interface {}

extension StripeContracts6.ProductCatalog.TrialOffers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/product_catalog/trial_offers"
        HTTP.Query.form(StripeContracts6.ProductCatalog.TrialOffers.Request.ListQuery.self)
    }
}

extension StripeContracts6.ProductCatalog.TrialOffers.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/product_catalog/trial_offers"
        HTTP.Header.record(StripeContracts6.ProductCatalog.TrialOffers.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts6.ProductCatalog.TrialOffers.Request.Create.self)
    }
}

extension StripeContracts6.ProductCatalog.TrialOffers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/product_catalog/trial_offers"
        \.id
        HTTP.Query.form(StripeContracts6.ProductCatalog.TrialOffers.Request.GetQuery.self)
    }
}

extension StripeContracts6.ProductCatalog.TrialOffers.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/product_catalog/trial_offers"
        \.id
        HTTP.Header.record(StripeContracts6.ProductCatalog.TrialOffers.Request.UpdateHeaders.self)
        HTTP.Body.form(StripeContracts6.ProductCatalog.TrialOffers.Request.Update.self)
    }
}

extension StripeContracts6.ProductCatalog.TrialOffers {
    public enum Request {}
}

extension StripeContracts6.ProductCatalog.TrialOffers.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var active: Bool?
        public var created: StripeContracts6.ProductCatalog.TrialOffers.Request.ListQuery.Created?
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var prices: [String]?
        public var startingAfter: String?

        public init(
            active: Bool? = nil,
            created: StripeContracts6.ProductCatalog.TrialOffers.Request.ListQuery.Created? = nil,
            endingBefore: String? = nil,
            expand: [String]? = nil,
            limit: Int64? = nil,
            prices: [String]? = nil,
            startingAfter: String? = nil
        ) {
            self.active = active
            self.created = created
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.prices = prices
            self.startingAfter = startingAfter
        }
    }
}

extension StripeContracts6.ProductCatalog.TrialOffers.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts6.ProductCatalog.TrialOffers.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var duration: StripeContracts6.ProductCatalog.TrialOffers.Request.Create.Duration
        public var endBehavior: StripeContracts6.ProductCatalog.TrialOffers.Request.Create.EndBehavior
        public var price: String
        public var active: Bool?
        public var expand: [String]?
        public var nickname: String?

        public init(
            duration: StripeContracts6.ProductCatalog.TrialOffers.Request.Create.Duration,
            endBehavior: StripeContracts6.ProductCatalog.TrialOffers.Request.Create.EndBehavior,
            price: String,
            active: Bool? = nil,
            expand: [String]? = nil,
            nickname: String? = nil
        ) {
            self.duration = duration
            self.endBehavior = endBehavior
            self.price = price
            self.active = active
            self.expand = expand
            self.nickname = nickname
        }
    }
}

extension StripeContracts6.ProductCatalog.TrialOffers.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts6.ProductCatalog.TrialOffers.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts6.ProductCatalog.TrialOffers.Request {
    @Form(keys: .snake)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var active: Bool?
        public var expand: [String]?

        public init(active: Bool? = nil, expand: [String]? = nil) {
            self.active = active
            self.expand = expand
        }
    }
}

extension StripeContracts6.ProductCatalog.TrialOffers {
    public enum Reply {}
}

extension StripeContracts6.ProductCatalog.TrialOffers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.ProductCatalogTrialOffer]
        public var hasMore: Bool
        public let object: StripeContracts6.ProductCatalog.TrialOffers.Reply.List.Object
        public var url: String

        public init(data: [Stripe.ProductCatalogTrialOffer], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.ProductCatalogTrialOffer], hasMore: Bool, object: StripeContracts6.ProductCatalog.TrialOffers.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts6.ProductCatalog.TrialOffers.Request.ListQuery.Created {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(StripeContracts6.ProductCatalog.TrialOffers.Request.ListQuery.Created.RangeQuerySpecs.fields, node) { return .rangeQuerySpecs(value) }
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .rangeQuerySpecs(let value): try StripeContracts6.ProductCatalog.TrialOffers.Request.ListQuery.Created.RangeQuerySpecs.fields.serialize(value, into: &node)
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension StripeContracts6.ProductCatalog.TrialOffers.Request.ListQuery.Created {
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

extension StripeContracts6.ProductCatalog.TrialOffers.Request.ListQuery {
    public indirect enum Created: Hashable, Sendable, Form.Coded {
        case rangeQuerySpecs(StripeContracts6.ProductCatalog.TrialOffers.Request.ListQuery.Created.RangeQuerySpecs)
        case integer(Int64)
    }
}

extension StripeContracts6.ProductCatalog.TrialOffers.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts6.ProductCatalog.TrialOffers.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts6.ProductCatalog.TrialOffers.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts6.ProductCatalog.TrialOffers.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts6.ProductCatalog.TrialOffers.Request.Create.Duration.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts6.ProductCatalog.TrialOffers.Request.Create.Duration {
    @Form(keys: .snake)
    public struct Relative: Hashable, Sendable, Form.Coded {
        public var iterations: Int64

        public init(iterations: Int64) {
            self.iterations = iterations
        }
    }
}

extension StripeContracts6.ProductCatalog.TrialOffers.Request.Create.Duration {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case relative
    }
}

extension StripeContracts6.ProductCatalog.TrialOffers.Request.Create.EndBehavior {
    @Form(keys: .snake)
    public struct Transition: Hashable, Sendable, Form.Coded {
        public var price: String

        public init(price: String) {
            self.price = price
        }
    }
}

extension StripeContracts6.ProductCatalog.TrialOffers.Request.Create {
    @Form(keys: .snake)
    public struct Duration: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts6.ProductCatalog.TrialOffers.Request.Create.Duration.TypeValue
        public var relative: StripeContracts6.ProductCatalog.TrialOffers.Request.Create.Duration.Relative?

        public init(relative: StripeContracts6.ProductCatalog.TrialOffers.Request.Create.Duration.Relative? = nil) {
            self.relative = relative
            self.type = .relative
        }

        private init(type: StripeContracts6.ProductCatalog.TrialOffers.Request.Create.Duration.TypeValue, relative: StripeContracts6.ProductCatalog.TrialOffers.Request.Create.Duration.Relative?) {
            self.type = type
            self.relative = relative
        }
    }
}

extension StripeContracts6.ProductCatalog.TrialOffers.Request.Create {
    @Form(keys: .snake)
    public struct EndBehavior: Hashable, Sendable, Form.Coded {
        public var transition: StripeContracts6.ProductCatalog.TrialOffers.Request.Create.EndBehavior.Transition

        public init(transition: StripeContracts6.ProductCatalog.TrialOffers.Request.Create.EndBehavior.Transition) {
            self.transition = transition
        }
    }
}

extension StripeContracts6.ProductCatalog.TrialOffers.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts6.ProductCatalog.TrialOffers.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
