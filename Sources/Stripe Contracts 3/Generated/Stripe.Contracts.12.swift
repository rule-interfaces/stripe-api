public import Coder
import Coder_Macros
public import Decimal
public import Form
import Form_Decimal
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_Decimal
public import JSON_Macros
public import Stripe_Types
public import Stripe_Types_6

extension StripeContracts3.Climate {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Orders: Orders.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts3.Climate.Orders.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts3.Climate.Orders.Reply.List
            func create(_ headers: StripeContracts3.Climate.Orders.Request.CreateHeaders, _ request: StripeContracts3.Climate.Orders.Request.Create) async throws(Stripe.Failure) -> Stripe.ClimateOrder
            func get(order: String, _ query: StripeContracts3.Climate.Orders.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.ClimateOrder
            func update(
                order: String,
                _ headers: StripeContracts3.Climate.Orders.Request.UpdateHeaders,
                _ request: StripeContracts3.Climate.Orders.Request.Update
            ) async throws(Stripe.Failure) -> Stripe.ClimateOrder
            func cancel(
                order: String,
                _ headers: StripeContracts3.Climate.Orders.Request.CancelHeaders,
                _ request: StripeContracts3.Climate.Orders.Request.Cancel
            ) async throws(Stripe.Failure) -> Stripe.ClimateOrder
        }
    }
}

extension StripeContracts3.Climate.Orders: HTTP.Interface {}

extension StripeContracts3.Climate.Orders.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/climate/orders"
        HTTP.Query.form(StripeContracts3.Climate.Orders.Request.ListQuery.self)
    }
}

extension StripeContracts3.Climate.Orders.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/climate/orders"
        HTTP.Header.record(StripeContracts3.Climate.Orders.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts3.Climate.Orders.Request.Create.self)
    }
}

extension StripeContracts3.Climate.Orders.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/climate/orders"
        \.order
        HTTP.Query.form(StripeContracts3.Climate.Orders.Request.GetQuery.self)
    }
}

extension StripeContracts3.Climate.Orders.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/climate/orders"
        \.order
        HTTP.Header.record(StripeContracts3.Climate.Orders.Request.UpdateHeaders.self)
        HTTP.Body.form(StripeContracts3.Climate.Orders.Request.Update.self)
    }
}

extension StripeContracts3.Climate.Orders.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/climate/orders"
        \.order
        "cancel"
        HTTP.Header.record(StripeContracts3.Climate.Orders.Request.CancelHeaders.self)
        HTTP.Body.form(StripeContracts3.Climate.Orders.Request.Cancel.self)
    }
}

extension StripeContracts3.Climate.Orders {
    public enum Request {}
}

extension StripeContracts3.Climate.Orders.Request {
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

extension StripeContracts3.Climate.Orders.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts3.Climate.Orders.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var product: String
        public var amount: Int64?
        public var beneficiary: StripeContracts3.Climate.Orders.Request.Create.Beneficiary?
        public var currency: String?
        public var expand: [String]?
        public var metadata: [String: String]?
        public var metricTons: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(
            product: String,
            amount: Int64? = nil,
            beneficiary: StripeContracts3.Climate.Orders.Request.Create.Beneficiary? = nil,
            currency: String? = nil,
            expand: [String]? = nil,
            metadata: [String: String]? = nil,
            metricTons: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil
        ) {
            self.product = product
            self.amount = amount
            self.beneficiary = beneficiary
            self.currency = currency
            self.expand = expand
            self.metadata = metadata
            self.metricTons = metricTons
        }
    }
}

extension StripeContracts3.Climate.Orders.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts3.Climate.Orders.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts3.Climate.Orders.Request {
    @Form(keys: .snake)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var beneficiary: Stripe.Change<StripeContracts3.Climate.Orders.Request.Update.Beneficiary>?
        public var expand: [String]?
        public var metadata: [String: String]?

        public init(beneficiary: Stripe.Change<StripeContracts3.Climate.Orders.Request.Update.Beneficiary>? = nil, expand: [String]? = nil, metadata: [String: String]? = nil) {
            self.beneficiary = beneficiary
            self.expand = expand
            self.metadata = metadata
        }
    }
}

extension StripeContracts3.Climate.Orders.Request {
    public struct CancelHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts3.Climate.Orders.Request {
    @Form(keys: .snake)
    public struct Cancel: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts3.Climate.Orders {
    public enum Reply {}
}

extension StripeContracts3.Climate.Orders.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.ClimateOrder]
        public var hasMore: Bool
        public let object: StripeContracts3.Climate.Orders.Reply.List.Object
        public var url: String

        public init(data: [Stripe.ClimateOrder], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.ClimateOrder], hasMore: Bool, object: StripeContracts3.Climate.Orders.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts3.Climate.Orders.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts3.Climate.Orders.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts3.Climate.Orders.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts3.Climate.Orders.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts3.Climate.Orders.Request.Create {
    @Form(keys: .snake)
    public struct Beneficiary: Hashable, Sendable, Form.Coded {
        public var publicName: String

        public init(publicName: String) {
            self.publicName = publicName
        }
    }
}

extension StripeContracts3.Climate.Orders.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts3.Climate.Orders.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts3.Climate.Orders.Request.Update {
    @Form(keys: .snake)
    public struct Beneficiary: Hashable, Sendable, Form.Coded {
        public var publicName: Stripe.Change<String>

        public init(publicName: Stripe.Change<String>) {
            self.publicName = publicName
        }
    }
}

extension StripeContracts3.Climate.Orders.Request.CancelHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts3.Climate.Orders.Request.CancelHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
