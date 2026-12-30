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

extension StripeContracts7 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ShippingRates: ShippingRates.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts7.ShippingRates.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts7.ShippingRates.Reply.List
            func create(_ headers: StripeContracts7.ShippingRates.Request.CreateHeaders, _ request: StripeContracts7.ShippingRates.Request.Create) async throws(Stripe.Failure) -> Stripe.ShippingRate
            func get(shippingRateToken: String, _ query: StripeContracts7.ShippingRates.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.ShippingRate
            func update(
                shippingRateToken: String,
                _ headers: StripeContracts7.ShippingRates.Request.UpdateHeaders,
                _ request: StripeContracts7.ShippingRates.Request.Update
            ) async throws(Stripe.Failure) -> Stripe.ShippingRate
        }
    }
}

extension StripeContracts7.ShippingRates: HTTP.Interface {}

extension StripeContracts7.ShippingRates.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/shipping_rates"
        HTTP.Query.form(StripeContracts7.ShippingRates.Request.ListQuery.self)
    }
}

extension StripeContracts7.ShippingRates.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/shipping_rates"
        HTTP.Header.record(StripeContracts7.ShippingRates.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts7.ShippingRates.Request.Create.self)
    }
}

extension StripeContracts7.ShippingRates.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/shipping_rates"
        \.shippingRateToken
        HTTP.Query.form(StripeContracts7.ShippingRates.Request.GetQuery.self)
    }
}

extension StripeContracts7.ShippingRates.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/shipping_rates"
        \.shippingRateToken
        HTTP.Header.record(StripeContracts7.ShippingRates.Request.UpdateHeaders.self)
        HTTP.Body.form(StripeContracts7.ShippingRates.Request.Update.self)
    }
}

extension StripeContracts7.ShippingRates {
    public enum Request {}
}

extension StripeContracts7.ShippingRates.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var active: Bool?
        public var created: StripeContracts7.ShippingRates.Request.ListQuery.Created?
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>?
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var startingAfter: String?

        public init(
            active: Bool? = nil,
            created: StripeContracts7.ShippingRates.Request.ListQuery.Created? = nil,
            currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            endingBefore: String? = nil,
            expand: [String]? = nil,
            limit: Int64? = nil,
            startingAfter: String? = nil
        ) {
            self.active = active
            self.created = created
            self.currency = currency
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.startingAfter = startingAfter
        }
    }
}

extension StripeContracts7.ShippingRates.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts7.ShippingRates.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var displayName: String
        public var deliveryEstimate: StripeContracts7.ShippingRates.Request.Create.DeliveryEstimate?
        public var expand: [String]?
        public var fixedAmount: StripeContracts7.ShippingRates.Request.Create.FixedAmount?
        public var metadata: [String: String]?
        public var taxBehavior: StripeContracts7.ShippingRates.Request.Create.TaxBehavior?
        public var taxCode: String?
        public var type: String?

        public init(
            displayName: String,
            deliveryEstimate: StripeContracts7.ShippingRates.Request.Create.DeliveryEstimate? = nil,
            expand: [String]? = nil,
            fixedAmount: StripeContracts7.ShippingRates.Request.Create.FixedAmount? = nil,
            metadata: [String: String]? = nil,
            taxBehavior: StripeContracts7.ShippingRates.Request.Create.TaxBehavior? = nil,
            taxCode: String? = nil,
            type: String? = nil
        ) {
            self.displayName = displayName
            self.deliveryEstimate = deliveryEstimate
            self.expand = expand
            self.fixedAmount = fixedAmount
            self.metadata = metadata
            self.taxBehavior = taxBehavior
            self.taxCode = taxCode
            self.type = type
        }
    }
}

extension StripeContracts7.ShippingRates.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts7.ShippingRates.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts7.ShippingRates.Request {
    @Form(keys: .snake)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var active: Bool?
        public var expand: [String]?
        public var fixedAmount: StripeContracts7.ShippingRates.Request.Update.FixedAmount?
        public var metadata: Stripe.Change<[String: String]>?
        public var taxBehavior: StripeContracts7.ShippingRates.Request.Update.TaxBehavior?

        public init(
            active: Bool? = nil,
            expand: [String]? = nil,
            fixedAmount: StripeContracts7.ShippingRates.Request.Update.FixedAmount? = nil,
            metadata: Stripe.Change<[String: String]>? = nil,
            taxBehavior: StripeContracts7.ShippingRates.Request.Update.TaxBehavior? = nil
        ) {
            self.active = active
            self.expand = expand
            self.fixedAmount = fixedAmount
            self.metadata = metadata
            self.taxBehavior = taxBehavior
        }
    }
}

extension StripeContracts7.ShippingRates {
    public enum Reply {}
}

extension StripeContracts7.ShippingRates.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.ShippingRate]
        public var hasMore: Bool
        public let object: StripeContracts7.ShippingRates.Reply.List.Object
        public var url: String

        public init(data: [Stripe.ShippingRate], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.ShippingRate], hasMore: Bool, object: StripeContracts7.ShippingRates.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts7.ShippingRates.Request.ListQuery.Created {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(StripeContracts7.ShippingRates.Request.ListQuery.Created.RangeQuerySpecs.fields, node) { return .rangeQuerySpecs(value) }
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .rangeQuerySpecs(let value): try StripeContracts7.ShippingRates.Request.ListQuery.Created.RangeQuerySpecs.fields.serialize(value, into: &node)
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension StripeContracts7.ShippingRates.Request.ListQuery.Created {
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

extension StripeContracts7.ShippingRates.Request.ListQuery {
    public indirect enum Created: Hashable, Sendable, Form.Coded {
        case rangeQuerySpecs(StripeContracts7.ShippingRates.Request.ListQuery.Created.RangeQuerySpecs)
        case integer(Int64)
    }
}

extension StripeContracts7.ShippingRates.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts7.ShippingRates.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts7.ShippingRates.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts7.ShippingRates.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts7.ShippingRates.Request.Create.DeliveryEstimate.Maximum.Unit {
    public var description: String { rawValue }
}

extension StripeContracts7.ShippingRates.Request.Create.DeliveryEstimate.Maximum {
    public enum Unit: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case businessDay = "business_day"
        case day
        case hour
        case month
        case week
    }
}

extension StripeContracts7.ShippingRates.Request.Create.DeliveryEstimate.Minimum.Unit {
    public var description: String { rawValue }
}

extension StripeContracts7.ShippingRates.Request.Create.DeliveryEstimate.Minimum {
    public enum Unit: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case businessDay = "business_day"
        case day
        case hour
        case month
        case week
    }
}

extension StripeContracts7.ShippingRates.Request.Create.DeliveryEstimate {
    @Form(keys: .snake)
    public struct Maximum: Hashable, Sendable, Form.Coded {
        public var unit: StripeContracts7.ShippingRates.Request.Create.DeliveryEstimate.Maximum.Unit
        public var value: Int64

        public init(unit: StripeContracts7.ShippingRates.Request.Create.DeliveryEstimate.Maximum.Unit, value: Int64) {
            self.unit = unit
            self.value = value
        }
    }
}

extension StripeContracts7.ShippingRates.Request.Create.DeliveryEstimate {
    @Form(keys: .snake)
    public struct Minimum: Hashable, Sendable, Form.Coded {
        public var unit: StripeContracts7.ShippingRates.Request.Create.DeliveryEstimate.Minimum.Unit
        public var value: Int64

        public init(unit: StripeContracts7.ShippingRates.Request.Create.DeliveryEstimate.Minimum.Unit, value: Int64) {
            self.unit = unit
            self.value = value
        }
    }
}

extension StripeContracts7.ShippingRates.Request.Create.FixedAmount.CurrencyOptions.TaxBehavior {
    public var description: String { rawValue }
}

extension StripeContracts7.ShippingRates.Request.Create.FixedAmount.CurrencyOptions {
    public enum TaxBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case exclusive
        case inclusive
        case unspecified
    }
}

extension StripeContracts7.ShippingRates.Request.Create.FixedAmount {
    @Form(keys: .snake)
    public struct CurrencyOptions: Hashable, Sendable, Form.Coded {
        public var amount: Int64
        public var taxBehavior: StripeContracts7.ShippingRates.Request.Create.FixedAmount.CurrencyOptions.TaxBehavior?

        public init(amount: Int64, taxBehavior: StripeContracts7.ShippingRates.Request.Create.FixedAmount.CurrencyOptions.TaxBehavior? = nil) {
            self.amount = amount
            self.taxBehavior = taxBehavior
        }
    }
}

extension StripeContracts7.ShippingRates.Request.Create.TaxBehavior {
    public var description: String { rawValue }
}

extension StripeContracts7.ShippingRates.Request.Create {
    @Form(keys: .snake)
    public struct DeliveryEstimate: Hashable, Sendable, Form.Coded {
        public var maximum: StripeContracts7.ShippingRates.Request.Create.DeliveryEstimate.Maximum?
        public var minimum: StripeContracts7.ShippingRates.Request.Create.DeliveryEstimate.Minimum?

        public init(maximum: StripeContracts7.ShippingRates.Request.Create.DeliveryEstimate.Maximum? = nil, minimum: StripeContracts7.ShippingRates.Request.Create.DeliveryEstimate.Minimum? = nil) {
            self.maximum = maximum
            self.minimum = minimum
        }
    }
}

extension StripeContracts7.ShippingRates.Request.Create {
    @Form(keys: .snake)
    public struct FixedAmount: Hashable, Sendable, Form.Coded {
        public var amount: Int64
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var currencyOptions: [String: StripeContracts7.ShippingRates.Request.Create.FixedAmount.CurrencyOptions]?

        public init(amount: Int64, currency: Coder::Coder.Text<ISO.`4217`.Code>, currencyOptions: [String: StripeContracts7.ShippingRates.Request.Create.FixedAmount.CurrencyOptions]? = nil) {
            self.amount = amount
            self.currency = currency
            self.currencyOptions = currencyOptions
        }
    }
}

extension StripeContracts7.ShippingRates.Request.Create {
    public enum TaxBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case exclusive
        case inclusive
        case unspecified
    }
}

extension StripeContracts7.ShippingRates.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts7.ShippingRates.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts7.ShippingRates.Request.Update.FixedAmount.CurrencyOptions.TaxBehavior {
    public var description: String { rawValue }
}

extension StripeContracts7.ShippingRates.Request.Update.FixedAmount.CurrencyOptions {
    public enum TaxBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case exclusive
        case inclusive
        case unspecified
    }
}

extension StripeContracts7.ShippingRates.Request.Update.FixedAmount {
    @Form(keys: .snake)
    public struct CurrencyOptions: Hashable, Sendable, Form.Coded {
        public var amount: Int64?
        public var taxBehavior: StripeContracts7.ShippingRates.Request.Update.FixedAmount.CurrencyOptions.TaxBehavior?

        public init(amount: Int64? = nil, taxBehavior: StripeContracts7.ShippingRates.Request.Update.FixedAmount.CurrencyOptions.TaxBehavior? = nil) {
            self.amount = amount
            self.taxBehavior = taxBehavior
        }
    }
}

extension StripeContracts7.ShippingRates.Request.Update.TaxBehavior {
    public var description: String { rawValue }
}

extension StripeContracts7.ShippingRates.Request.Update {
    @Form(keys: .snake)
    public struct FixedAmount: Hashable, Sendable, Form.Coded {
        public var currencyOptions: [String: StripeContracts7.ShippingRates.Request.Update.FixedAmount.CurrencyOptions]?

        public init(currencyOptions: [String: StripeContracts7.ShippingRates.Request.Update.FixedAmount.CurrencyOptions]? = nil) {
            self.currencyOptions = currencyOptions
        }
    }
}

extension StripeContracts7.ShippingRates.Request.Update {
    public enum TaxBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case exclusive
        case inclusive
        case unspecified
    }
}
