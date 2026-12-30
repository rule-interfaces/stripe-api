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
public import Stripe_Types_1
public import Stripe_Types_4

extension StripeContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Coupons: Coupons.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts3.Coupons.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts3.Coupons.Reply.List
            func create(_ headers: StripeContracts3.Coupons.Request.CreateHeaders, _ request: StripeContracts3.Coupons.Request.Create) async throws(Stripe.Failure) -> Stripe.Coupon
            func get(coupon: String, _ query: StripeContracts3.Coupons.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.Coupon
            func update(coupon: String, _ headers: StripeContracts3.Coupons.Request.UpdateHeaders, _ request: StripeContracts3.Coupons.Request.Update) async throws(Stripe.Failure) -> Stripe.Coupon
            func delete(coupon: String) async throws(Stripe.Failure) -> Stripe.DeletedCoupon
        }
    }
}

extension StripeContracts3.Coupons: HTTP.Interface {}

extension StripeContracts3.Coupons.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/coupons"
        HTTP.Query.form(StripeContracts3.Coupons.Request.ListQuery.self)
    }
}

extension StripeContracts3.Coupons.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/coupons"
        HTTP.Header.record(StripeContracts3.Coupons.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts3.Coupons.Request.Create.self)
    }
}

extension StripeContracts3.Coupons.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/coupons"
        \.coupon
        HTTP.Query.form(StripeContracts3.Coupons.Request.GetQuery.self)
    }
}

extension StripeContracts3.Coupons.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/coupons"
        \.coupon
        HTTP.Header.record(StripeContracts3.Coupons.Request.UpdateHeaders.self)
        HTTP.Body.form(StripeContracts3.Coupons.Request.Update.self)
    }
}

extension StripeContracts3.Coupons.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/coupons"
        \.coupon
    }
}

extension StripeContracts3.Coupons {
    public enum Request {}
}

extension StripeContracts3.Coupons.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var created: StripeContracts3.Coupons.Request.ListQuery.Created?
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var startingAfter: String?

        public init(created: StripeContracts3.Coupons.Request.ListQuery.Created? = nil, endingBefore: String? = nil, expand: [String]? = nil, limit: Int64? = nil, startingAfter: String? = nil) {
            self.created = created
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.startingAfter = startingAfter
        }
    }
}

extension StripeContracts3.Coupons.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts3.Coupons.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var amountOff: Int64?
        public var appliesTo: StripeContracts3.Coupons.Request.Create.AppliesTo?
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>?
        public var currencyOptions: [String: StripeContracts3.Coupons.Request.Create.CurrencyOptions]?
        public var duration: StripeContracts3.Coupons.Request.Create.Duration?
        public var durationInMonths: Int64?
        public var expand: [String]?
        public var id: String?
        public var maxRedemptions: Int64?
        public var metadata: Stripe.Change<[String: String]>?
        public var name: String?
        public var percentOff: Double?
        public var redeemBy: Int64?

        public init(
            amountOff: Int64? = nil,
            appliesTo: StripeContracts3.Coupons.Request.Create.AppliesTo? = nil,
            currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            currencyOptions: [String: StripeContracts3.Coupons.Request.Create.CurrencyOptions]? = nil,
            duration: StripeContracts3.Coupons.Request.Create.Duration? = nil,
            durationInMonths: Int64? = nil,
            expand: [String]? = nil,
            id: String? = nil,
            maxRedemptions: Int64? = nil,
            metadata: Stripe.Change<[String: String]>? = nil,
            name: String? = nil,
            percentOff: Double? = nil,
            redeemBy: Int64? = nil
        ) {
            self.amountOff = amountOff
            self.appliesTo = appliesTo
            self.currency = currency
            self.currencyOptions = currencyOptions
            self.duration = duration
            self.durationInMonths = durationInMonths
            self.expand = expand
            self.id = id
            self.maxRedemptions = maxRedemptions
            self.metadata = metadata
            self.name = name
            self.percentOff = percentOff
            self.redeemBy = redeemBy
        }
    }
}

extension StripeContracts3.Coupons.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts3.Coupons.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts3.Coupons.Request {
    @Form(keys: .snake)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var currencyOptions: [String: StripeContracts3.Coupons.Request.Update.CurrencyOptions]?
        public var expand: [String]?
        public var metadata: Stripe.Change<[String: String]>?
        public var name: String?

        public init(
            currencyOptions: [String: StripeContracts3.Coupons.Request.Update.CurrencyOptions]? = nil,
            expand: [String]? = nil,
            metadata: Stripe.Change<[String: String]>? = nil,
            name: String? = nil
        ) {
            self.currencyOptions = currencyOptions
            self.expand = expand
            self.metadata = metadata
            self.name = name
        }
    }
}

extension StripeContracts3.Coupons {
    public enum Reply {}
}

extension StripeContracts3.Coupons.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.Coupon]
        public var hasMore: Bool
        public let object: StripeContracts3.Coupons.Reply.List.Object
        public var url: String

        public init(data: [Stripe.Coupon], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.Coupon], hasMore: Bool, object: StripeContracts3.Coupons.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts3.Coupons.Request.ListQuery.Created {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(StripeContracts3.Coupons.Request.ListQuery.Created.RangeQuerySpecs.fields, node) { return .rangeQuerySpecs(value) }
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .rangeQuerySpecs(let value): try StripeContracts3.Coupons.Request.ListQuery.Created.RangeQuerySpecs.fields.serialize(value, into: &node)
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension StripeContracts3.Coupons.Request.ListQuery.Created {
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

extension StripeContracts3.Coupons.Request.ListQuery {
    public indirect enum Created: Hashable, Sendable, Form.Coded {
        case rangeQuerySpecs(StripeContracts3.Coupons.Request.ListQuery.Created.RangeQuerySpecs)
        case integer(Int64)
    }
}

extension StripeContracts3.Coupons.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts3.Coupons.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts3.Coupons.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts3.Coupons.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts3.Coupons.Request.Create.Duration {
    public var description: String { rawValue }
}

extension StripeContracts3.Coupons.Request.Create {
    @Form(keys: .snake)
    public struct AppliesTo: Hashable, Sendable, Form.Coded {
        public var products: [String]?

        public init(products: [String]? = nil) {
            self.products = products
        }
    }
}

extension StripeContracts3.Coupons.Request.Create {
    @Form(keys: .snake)
    public struct CurrencyOptions: Hashable, Sendable, Form.Coded {
        public var amountOff: Int64

        public init(amountOff: Int64) {
            self.amountOff = amountOff
        }
    }
}

extension StripeContracts3.Coupons.Request.Create {
    public enum Duration: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case forever
        case once
        case repeating
    }
}

extension StripeContracts3.Coupons.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts3.Coupons.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts3.Coupons.Request.Update {
    @Form(keys: .snake)
    public struct CurrencyOptions: Hashable, Sendable, Form.Coded {
        public var amountOff: Int64

        public init(amountOff: Int64) {
            self.amountOff = amountOff
        }
    }
}
