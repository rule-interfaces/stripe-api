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
public import Stripe_Types_7

extension StripeContracts6 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PromotionCodes: PromotionCodes.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts6.PromotionCodes.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts6.PromotionCodes.Reply.List
            func create(
                _ headers: StripeContracts6.PromotionCodes.Request.CreateHeaders,
                _ request: StripeContracts6.PromotionCodes.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.PromotionCode
            func get(promotionCode: String, _ query: StripeContracts6.PromotionCodes.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.PromotionCode
            func update(
                promotionCode: String,
                _ headers: StripeContracts6.PromotionCodes.Request.UpdateHeaders,
                _ request: StripeContracts6.PromotionCodes.Request.Update
            ) async throws(Stripe.Failure) -> Stripe.PromotionCode
        }
    }
}

extension StripeContracts6.PromotionCodes: HTTP.Interface {}

extension StripeContracts6.PromotionCodes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/promotion_codes"
        HTTP.Query.form(StripeContracts6.PromotionCodes.Request.ListQuery.self)
    }
}

extension StripeContracts6.PromotionCodes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/promotion_codes"
        HTTP.Header.record(StripeContracts6.PromotionCodes.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts6.PromotionCodes.Request.Create.self)
    }
}

extension StripeContracts6.PromotionCodes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/promotion_codes"
        \.promotionCode
        HTTP.Query.form(StripeContracts6.PromotionCodes.Request.GetQuery.self)
    }
}

extension StripeContracts6.PromotionCodes.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/promotion_codes"
        \.promotionCode
        HTTP.Header.record(StripeContracts6.PromotionCodes.Request.UpdateHeaders.self)
        HTTP.Body.form(StripeContracts6.PromotionCodes.Request.Update.self)
    }
}

extension StripeContracts6.PromotionCodes {
    public enum Request {}
}

extension StripeContracts6.PromotionCodes.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var active: Bool?
        public var code: String?
        public var coupon: String?
        public var created: StripeContracts6.PromotionCodes.Request.ListQuery.Created?
        public var customer: String?
        public var customerAccount: String?
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var startingAfter: String?

        public init(
            active: Bool? = nil,
            code: String? = nil,
            coupon: String? = nil,
            created: StripeContracts6.PromotionCodes.Request.ListQuery.Created? = nil,
            customer: String? = nil,
            customerAccount: String? = nil,
            endingBefore: String? = nil,
            expand: [String]? = nil,
            limit: Int64? = nil,
            startingAfter: String? = nil
        ) {
            self.active = active
            self.code = code
            self.coupon = coupon
            self.created = created
            self.customer = customer
            self.customerAccount = customerAccount
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.startingAfter = startingAfter
        }
    }
}

extension StripeContracts6.PromotionCodes.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts6.PromotionCodes.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var promotion: StripeContracts6.PromotionCodes.Request.Create.Promotion
        public var active: Bool?
        public var code: String?
        public var customer: String?
        public var customerAccount: String?
        public var expand: [String]?
        public var expiresAt: Int64?
        public var maxRedemptions: Int64?
        public var metadata: [String: String]?
        public var restrictions: StripeContracts6.PromotionCodes.Request.Create.Restrictions?

        public init(
            promotion: StripeContracts6.PromotionCodes.Request.Create.Promotion,
            active: Bool? = nil,
            code: String? = nil,
            customer: String? = nil,
            customerAccount: String? = nil,
            expand: [String]? = nil,
            expiresAt: Int64? = nil,
            maxRedemptions: Int64? = nil,
            metadata: [String: String]? = nil,
            restrictions: StripeContracts6.PromotionCodes.Request.Create.Restrictions? = nil
        ) {
            self.promotion = promotion
            self.active = active
            self.code = code
            self.customer = customer
            self.customerAccount = customerAccount
            self.expand = expand
            self.expiresAt = expiresAt
            self.maxRedemptions = maxRedemptions
            self.metadata = metadata
            self.restrictions = restrictions
        }
    }
}

extension StripeContracts6.PromotionCodes.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts6.PromotionCodes.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts6.PromotionCodes.Request {
    @Form(keys: .snake)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var active: Bool?
        public var expand: [String]?
        public var metadata: Stripe.Change<[String: String]>?
        public var restrictions: StripeContracts6.PromotionCodes.Request.Update.Restrictions?

        public init(active: Bool? = nil, expand: [String]? = nil, metadata: Stripe.Change<[String: String]>? = nil, restrictions: StripeContracts6.PromotionCodes.Request.Update.Restrictions? = nil) {
            self.active = active
            self.expand = expand
            self.metadata = metadata
            self.restrictions = restrictions
        }
    }
}

extension StripeContracts6.PromotionCodes {
    public enum Reply {}
}

extension StripeContracts6.PromotionCodes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.PromotionCode]
        public var hasMore: Bool
        public let object: StripeContracts6.PromotionCodes.Reply.List.Object
        public var url: String

        public init(data: [Stripe.PromotionCode], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.PromotionCode], hasMore: Bool, object: StripeContracts6.PromotionCodes.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts6.PromotionCodes.Request.ListQuery.Created {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(StripeContracts6.PromotionCodes.Request.ListQuery.Created.RangeQuerySpecs.fields, node) { return .rangeQuerySpecs(value) }
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .rangeQuerySpecs(let value): try StripeContracts6.PromotionCodes.Request.ListQuery.Created.RangeQuerySpecs.fields.serialize(value, into: &node)
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension StripeContracts6.PromotionCodes.Request.ListQuery.Created {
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

extension StripeContracts6.PromotionCodes.Request.ListQuery {
    public indirect enum Created: Hashable, Sendable, Form.Coded {
        case rangeQuerySpecs(StripeContracts6.PromotionCodes.Request.ListQuery.Created.RangeQuerySpecs)
        case integer(Int64)
    }
}

extension StripeContracts6.PromotionCodes.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts6.PromotionCodes.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts6.PromotionCodes.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts6.PromotionCodes.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts6.PromotionCodes.Request.Create.Promotion.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts6.PromotionCodes.Request.Create.Promotion {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case coupon
    }
}

extension StripeContracts6.PromotionCodes.Request.Create.Restrictions {
    @Form(keys: .snake)
    public struct CurrencyOptions: Hashable, Sendable, Form.Coded {
        public var minimumAmount: Int64?

        public init(minimumAmount: Int64? = nil) {
            self.minimumAmount = minimumAmount
        }
    }
}

extension StripeContracts6.PromotionCodes.Request.Create {
    @Form(keys: .snake)
    public struct Promotion: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts6.PromotionCodes.Request.Create.Promotion.TypeValue
        public var coupon: String?

        public init(coupon: String? = nil) {
            self.coupon = coupon
            self.type = .coupon
        }

        private init(type: StripeContracts6.PromotionCodes.Request.Create.Promotion.TypeValue, coupon: String?) {
            self.type = type
            self.coupon = coupon
        }
    }
}

extension StripeContracts6.PromotionCodes.Request.Create {
    @Form(keys: .snake)
    public struct Restrictions: Hashable, Sendable, Form.Coded {
        public var currencyOptions: [String: StripeContracts6.PromotionCodes.Request.Create.Restrictions.CurrencyOptions]?
        public var firstTimeTransaction: Bool?
        public var minimumAmount: Int64?
        public var minimumAmountCurrency: Coder::Coder.Text<ISO.`4217`.Code>?

        public init(
            currencyOptions: [String: StripeContracts6.PromotionCodes.Request.Create.Restrictions.CurrencyOptions]? = nil,
            firstTimeTransaction: Bool? = nil,
            minimumAmount: Int64? = nil,
            minimumAmountCurrency: Coder::Coder.Text<ISO.`4217`.Code>? = nil
        ) {
            self.currencyOptions = currencyOptions
            self.firstTimeTransaction = firstTimeTransaction
            self.minimumAmount = minimumAmount
            self.minimumAmountCurrency = minimumAmountCurrency
        }
    }
}

extension StripeContracts6.PromotionCodes.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts6.PromotionCodes.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts6.PromotionCodes.Request.Update.Restrictions {
    @Form(keys: .snake)
    public struct CurrencyOptions: Hashable, Sendable, Form.Coded {
        public var minimumAmount: Int64?

        public init(minimumAmount: Int64? = nil) {
            self.minimumAmount = minimumAmount
        }
    }
}

extension StripeContracts6.PromotionCodes.Request.Update {
    @Form(keys: .snake)
    public struct Restrictions: Hashable, Sendable, Form.Coded {
        public var currencyOptions: [String: StripeContracts6.PromotionCodes.Request.Update.Restrictions.CurrencyOptions]?

        public init(currencyOptions: [String: StripeContracts6.PromotionCodes.Request.Update.Restrictions.CurrencyOptions]? = nil) {
            self.currencyOptions = currencyOptions
        }
    }
}
