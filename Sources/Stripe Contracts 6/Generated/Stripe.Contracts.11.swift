public import Coder
import Coder_Macros
public import Decimal
public import Form
import Form_Decimal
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
import JSON_Decimal
import JSON_ISO_4217
public import JSON_Macros
public import Stripe_Types
public import Stripe_Types_5

extension StripeContracts6 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Prices: Prices.Interface, Sendable {
        public protocol Interface {
            var search: StripeContracts6.Prices.Search { get }
            func list(_ query: StripeContracts6.Prices.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts6.Prices.Reply.List
            func create(_ headers: StripeContracts6.Prices.Request.CreateHeaders, _ request: StripeContracts6.Prices.Request.Create) async throws(Stripe.Failure) -> Stripe.Price
            func get(price: String, _ query: StripeContracts6.Prices.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.Price
            func update(price: String, _ headers: StripeContracts6.Prices.Request.UpdateHeaders, _ request: StripeContracts6.Prices.Request.Update) async throws(Stripe.Failure) -> Stripe.Price
        }
    }
}

extension StripeContracts6.Prices: HTTP.Interface {}

extension StripeContracts6.Prices.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/prices"
        HTTP.Query.form(StripeContracts6.Prices.Request.ListQuery.self)
    }
}

extension StripeContracts6.Prices.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/prices"
        HTTP.Header.record(StripeContracts6.Prices.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts6.Prices.Request.Create.self)
    }
}

extension StripeContracts6.Prices.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v1/prices/search")
        "v1/prices"
        \.price
        HTTP.Query.form(StripeContracts6.Prices.Request.GetQuery.self)
    }
}

extension StripeContracts6.Prices.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/prices"
        \.price
        HTTP.Header.record(StripeContracts6.Prices.Request.UpdateHeaders.self)
        HTTP.Body.form(StripeContracts6.Prices.Request.Update.self)
    }
}

extension StripeContracts6.Prices {
    public enum Request {}
}

extension StripeContracts6.Prices.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var active: Bool?
        public var created: StripeContracts6.Prices.Request.ListQuery.Created?
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>?
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var lookupKeys: [String]?
        public var product: String?
        public var recurring: StripeContracts6.Prices.Request.ListQuery.Recurring?
        public var startingAfter: String?
        public var type: StripeContracts6.Prices.Request.ListQuery.TypeValue?

        public init(
            active: Bool? = nil,
            created: StripeContracts6.Prices.Request.ListQuery.Created? = nil,
            currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            endingBefore: String? = nil,
            expand: [String]? = nil,
            limit: Int64? = nil,
            lookupKeys: [String]? = nil,
            product: String? = nil,
            recurring: StripeContracts6.Prices.Request.ListQuery.Recurring? = nil,
            startingAfter: String? = nil,
            type: StripeContracts6.Prices.Request.ListQuery.TypeValue? = nil
        ) {
            self.active = active
            self.created = created
            self.currency = currency
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.lookupKeys = lookupKeys
            self.product = product
            self.recurring = recurring
            self.startingAfter = startingAfter
            self.type = type
        }
    }
}

extension StripeContracts6.Prices.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts6.Prices.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var active: Bool?
        public var billingScheme: StripeContracts6.Prices.Request.Create.BillingScheme?
        public var currencyOptions: [String: StripeContracts6.Prices.Request.Create.CurrencyOptions]?
        public var customUnitAmount: StripeContracts6.Prices.Request.Create.CustomUnitAmount?
        public var expand: [String]?
        public var lookupKey: String?
        public var metadata: [String: String]?
        public var nickname: String?
        public var product: String?
        public var productData: StripeContracts6.Prices.Request.Create.ProductData?
        public var recurring: StripeContracts6.Prices.Request.Create.Recurring?
        public var taxBehavior: StripeContracts6.Prices.Request.Create.TaxBehavior?
        public var tiers: [StripeContracts6.Prices.Request.Create.Tiers]?
        public var tiersMode: StripeContracts6.Prices.Request.Create.TiersMode?
        public var transferLookupKey: Bool?
        public var transformQuantity: StripeContracts6.Prices.Request.Create.TransformQuantity?
        public var unitAmount: Int64?
        public var unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            active: Bool? = nil,
            billingScheme: StripeContracts6.Prices.Request.Create.BillingScheme? = nil,
            currencyOptions: [String: StripeContracts6.Prices.Request.Create.CurrencyOptions]? = nil,
            customUnitAmount: StripeContracts6.Prices.Request.Create.CustomUnitAmount? = nil,
            expand: [String]? = nil,
            lookupKey: String? = nil,
            metadata: [String: String]? = nil,
            nickname: String? = nil,
            product: String? = nil,
            productData: StripeContracts6.Prices.Request.Create.ProductData? = nil,
            recurring: StripeContracts6.Prices.Request.Create.Recurring? = nil,
            taxBehavior: StripeContracts6.Prices.Request.Create.TaxBehavior? = nil,
            tiers: [StripeContracts6.Prices.Request.Create.Tiers]? = nil,
            tiersMode: StripeContracts6.Prices.Request.Create.TiersMode? = nil,
            transferLookupKey: Bool? = nil,
            transformQuantity: StripeContracts6.Prices.Request.Create.TransformQuantity? = nil,
            unitAmount: Int64? = nil,
            unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil
        ) {
            self.currency = currency
            self.active = active
            self.billingScheme = billingScheme
            self.currencyOptions = currencyOptions
            self.customUnitAmount = customUnitAmount
            self.expand = expand
            self.lookupKey = lookupKey
            self.metadata = metadata
            self.nickname = nickname
            self.product = product
            self.productData = productData
            self.recurring = recurring
            self.taxBehavior = taxBehavior
            self.tiers = tiers
            self.tiersMode = tiersMode
            self.transferLookupKey = transferLookupKey
            self.transformQuantity = transformQuantity
            self.unitAmount = unitAmount
            self.unitAmountDecimal = unitAmountDecimal
        }
    }
}

extension StripeContracts6.Prices.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts6.Prices.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts6.Prices.Request {
    @Form(keys: .snake)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var active: Bool?
        public var currencyOptions: Stripe.Change<[String: StripeContracts6.Prices.Request.Update.CurrencyOptions]>?
        public var expand: [String]?
        public var lookupKey: String?
        public var metadata: Stripe.Change<[String: String]>?
        public var nickname: String?
        public var taxBehavior: StripeContracts6.Prices.Request.Update.TaxBehavior?
        public var transferLookupKey: Bool?

        public init(
            active: Bool? = nil,
            currencyOptions: Stripe.Change<[String: StripeContracts6.Prices.Request.Update.CurrencyOptions]>? = nil,
            expand: [String]? = nil,
            lookupKey: String? = nil,
            metadata: Stripe.Change<[String: String]>? = nil,
            nickname: String? = nil,
            taxBehavior: StripeContracts6.Prices.Request.Update.TaxBehavior? = nil,
            transferLookupKey: Bool? = nil
        ) {
            self.active = active
            self.currencyOptions = currencyOptions
            self.expand = expand
            self.lookupKey = lookupKey
            self.metadata = metadata
            self.nickname = nickname
            self.taxBehavior = taxBehavior
            self.transferLookupKey = transferLookupKey
        }
    }
}

extension StripeContracts6.Prices {
    public enum Reply {}
}

extension StripeContracts6.Prices.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.Price]
        public var hasMore: Bool
        public let object: StripeContracts6.Prices.Reply.List.Object
        public var url: String

        public init(data: [Stripe.Price], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.Price], hasMore: Bool, object: StripeContracts6.Prices.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts6.Prices.Request.ListQuery.Created {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(StripeContracts6.Prices.Request.ListQuery.Created.RangeQuerySpecs.fields, node) { return .rangeQuerySpecs(value) }
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .rangeQuerySpecs(let value): try StripeContracts6.Prices.Request.ListQuery.Created.RangeQuerySpecs.fields.serialize(value, into: &node)
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension StripeContracts6.Prices.Request.ListQuery.Created {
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

extension StripeContracts6.Prices.Request.ListQuery.Recurring.Interval {
    public var description: String { rawValue }
}

extension StripeContracts6.Prices.Request.ListQuery.Recurring.UsageType {
    public var description: String { rawValue }
}

extension StripeContracts6.Prices.Request.ListQuery.Recurring {
    public enum Interval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case month
        case week
        case year
    }
}

extension StripeContracts6.Prices.Request.ListQuery.Recurring {
    public enum UsageType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case licensed
        case metered
    }
}

extension StripeContracts6.Prices.Request.ListQuery.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts6.Prices.Request.ListQuery {
    public indirect enum Created: Hashable, Sendable, Form.Coded {
        case rangeQuerySpecs(StripeContracts6.Prices.Request.ListQuery.Created.RangeQuerySpecs)
        case integer(Int64)
    }
}

extension StripeContracts6.Prices.Request.ListQuery {
    @Form(keys: .snake)
    public struct Recurring: Hashable, Sendable, Form.Coded {
        public var interval: StripeContracts6.Prices.Request.ListQuery.Recurring.Interval?
        public var meter: String?
        public var usageType: StripeContracts6.Prices.Request.ListQuery.Recurring.UsageType?

        public init(
            interval: StripeContracts6.Prices.Request.ListQuery.Recurring.Interval? = nil,
            meter: String? = nil,
            usageType: StripeContracts6.Prices.Request.ListQuery.Recurring.UsageType? = nil
        ) {
            self.interval = interval
            self.meter = meter
            self.usageType = usageType
        }
    }
}

extension StripeContracts6.Prices.Request.ListQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case oneTime = "one_time"
        case recurring
    }
}

extension StripeContracts6.Prices.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts6.Prices.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts6.Prices.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts6.Prices.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts6.Prices.Request.Create.BillingScheme {
    public var description: String { rawValue }
}

extension StripeContracts6.Prices.Request.Create.CurrencyOptions.TaxBehavior {
    public var description: String { rawValue }
}

extension StripeContracts6.Prices.Request.Create.CurrencyOptions.Tiers.UpTo {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(String.fields, node) { return .inf(value) }
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                if case .value(let text) = node { return .other(text) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .inf(let value): try String.fields.serialize(value, into: &node)
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                case .other(let value): node = .value(value)
                }
            }
        )
    }
}

extension StripeContracts6.Prices.Request.Create.CurrencyOptions.Tiers {
    public indirect enum UpTo: Hashable, Sendable, Form.Coded {
        case inf(String)
        case integer(Int64)
        case other(String)
    }
}

extension StripeContracts6.Prices.Request.Create.CurrencyOptions {
    @Form(keys: .snake)
    public struct CustomUnitAmount: Hashable, Sendable, Form.Coded {
        public var enabled: Bool
        public var maximum: Int64?
        public var minimum: Int64?
        public var preset: Int64?

        public init(enabled: Bool, maximum: Int64? = nil, minimum: Int64? = nil, preset: Int64? = nil) {
            self.enabled = enabled
            self.maximum = maximum
            self.minimum = minimum
            self.preset = preset
        }
    }
}

extension StripeContracts6.Prices.Request.Create.CurrencyOptions {
    public enum TaxBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case exclusive
        case inclusive
        case unspecified
    }
}

extension StripeContracts6.Prices.Request.Create.CurrencyOptions {
    @Form(keys: .snake)
    public struct Tiers: Hashable, Sendable, Form.Coded {
        public var upTo: StripeContracts6.Prices.Request.Create.CurrencyOptions.Tiers.UpTo
        public var flatAmount: Int64?
        public var flatAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var unitAmount: Int64?
        public var unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(
            upTo: StripeContracts6.Prices.Request.Create.CurrencyOptions.Tiers.UpTo,
            flatAmount: Int64? = nil,
            flatAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            unitAmount: Int64? = nil,
            unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil
        ) {
            self.upTo = upTo
            self.flatAmount = flatAmount
            self.flatAmountDecimal = flatAmountDecimal
            self.unitAmount = unitAmount
            self.unitAmountDecimal = unitAmountDecimal
        }
    }
}

extension StripeContracts6.Prices.Request.Create.ProductData {
    @Form(keys: .snake)
    public struct TaxDetails: Hashable, Sendable, Form.Coded {
        public var performanceLocation: String?
        public var taxCode: Stripe.Change<String>?

        public init(performanceLocation: String? = nil, taxCode: Stripe.Change<String>? = nil) {
            self.performanceLocation = performanceLocation
            self.taxCode = taxCode
        }
    }
}

extension StripeContracts6.Prices.Request.Create.Recurring.Interval {
    public var description: String { rawValue }
}

extension StripeContracts6.Prices.Request.Create.Recurring.UsageType {
    public var description: String { rawValue }
}

extension StripeContracts6.Prices.Request.Create.Recurring {
    public enum Interval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case month
        case week
        case year
    }
}

extension StripeContracts6.Prices.Request.Create.Recurring {
    public enum UsageType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case licensed
        case metered
    }
}

extension StripeContracts6.Prices.Request.Create.TaxBehavior {
    public var description: String { rawValue }
}

extension StripeContracts6.Prices.Request.Create.Tiers.UpTo {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(String.fields, node) { return .inf(value) }
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                if case .value(let text) = node { return .other(text) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .inf(let value): try String.fields.serialize(value, into: &node)
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                case .other(let value): node = .value(value)
                }
            }
        )
    }
}

extension StripeContracts6.Prices.Request.Create.Tiers {
    public indirect enum UpTo: Hashable, Sendable, Form.Coded {
        case inf(String)
        case integer(Int64)
        case other(String)
    }
}

extension StripeContracts6.Prices.Request.Create.TiersMode {
    public var description: String { rawValue }
}

extension StripeContracts6.Prices.Request.Create.TransformQuantity.Round {
    public var description: String { rawValue }
}

extension StripeContracts6.Prices.Request.Create.TransformQuantity {
    public enum Round: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case down
        case up
    }
}

extension StripeContracts6.Prices.Request.Create {
    public enum BillingScheme: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case perUnit = "per_unit"
        case tiered
    }
}

extension StripeContracts6.Prices.Request.Create {
    @Form(keys: .snake)
    public struct CurrencyOptions: Hashable, Sendable, Form.Coded {
        public var customUnitAmount: StripeContracts6.Prices.Request.Create.CurrencyOptions.CustomUnitAmount?
        public var taxBehavior: StripeContracts6.Prices.Request.Create.CurrencyOptions.TaxBehavior?
        public var tiers: [StripeContracts6.Prices.Request.Create.CurrencyOptions.Tiers]?
        public var unitAmount: Int64?
        public var unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(
            customUnitAmount: StripeContracts6.Prices.Request.Create.CurrencyOptions.CustomUnitAmount? = nil,
            taxBehavior: StripeContracts6.Prices.Request.Create.CurrencyOptions.TaxBehavior? = nil,
            tiers: [StripeContracts6.Prices.Request.Create.CurrencyOptions.Tiers]? = nil,
            unitAmount: Int64? = nil,
            unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil
        ) {
            self.customUnitAmount = customUnitAmount
            self.taxBehavior = taxBehavior
            self.tiers = tiers
            self.unitAmount = unitAmount
            self.unitAmountDecimal = unitAmountDecimal
        }
    }
}

extension StripeContracts6.Prices.Request.Create {
    @Form(keys: .snake)
    public struct CustomUnitAmount: Hashable, Sendable, Form.Coded {
        public var enabled: Bool
        public var maximum: Int64?
        public var minimum: Int64?
        public var preset: Int64?

        public init(enabled: Bool, maximum: Int64? = nil, minimum: Int64? = nil, preset: Int64? = nil) {
            self.enabled = enabled
            self.maximum = maximum
            self.minimum = minimum
            self.preset = preset
        }
    }
}

extension StripeContracts6.Prices.Request.Create {
    @Form(keys: .snake)
    public struct ProductData: Hashable, Sendable, Form.Coded {
        public var name: String
        public var active: Bool?
        public var id: String?
        public var metadata: [String: String]?
        public var statementDescriptor: String?
        public var taxCode: String?
        public var taxDetails: StripeContracts6.Prices.Request.Create.ProductData.TaxDetails?
        public var unitLabel: String?

        public init(
            name: String,
            active: Bool? = nil,
            id: String? = nil,
            metadata: [String: String]? = nil,
            statementDescriptor: String? = nil,
            taxCode: String? = nil,
            taxDetails: StripeContracts6.Prices.Request.Create.ProductData.TaxDetails? = nil,
            unitLabel: String? = nil
        ) {
            self.name = name
            self.active = active
            self.id = id
            self.metadata = metadata
            self.statementDescriptor = statementDescriptor
            self.taxCode = taxCode
            self.taxDetails = taxDetails
            self.unitLabel = unitLabel
        }
    }
}

extension StripeContracts6.Prices.Request.Create {
    @Form(keys: .snake)
    public struct Recurring: Hashable, Sendable, Form.Coded {
        public var interval: StripeContracts6.Prices.Request.Create.Recurring.Interval
        public var intervalCount: Int64?
        public var meter: String?
        public var usageType: StripeContracts6.Prices.Request.Create.Recurring.UsageType?

        public init(
            interval: StripeContracts6.Prices.Request.Create.Recurring.Interval,
            intervalCount: Int64? = nil,
            meter: String? = nil,
            usageType: StripeContracts6.Prices.Request.Create.Recurring.UsageType? = nil
        ) {
            self.interval = interval
            self.intervalCount = intervalCount
            self.meter = meter
            self.usageType = usageType
        }
    }
}

extension StripeContracts6.Prices.Request.Create {
    public enum TaxBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case exclusive
        case inclusive
        case unspecified
    }
}

extension StripeContracts6.Prices.Request.Create {
    @Form(keys: .snake)
    public struct Tiers: Hashable, Sendable, Form.Coded {
        public var upTo: StripeContracts6.Prices.Request.Create.Tiers.UpTo
        public var flatAmount: Int64?
        public var flatAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var unitAmount: Int64?
        public var unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(
            upTo: StripeContracts6.Prices.Request.Create.Tiers.UpTo,
            flatAmount: Int64? = nil,
            flatAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            unitAmount: Int64? = nil,
            unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil
        ) {
            self.upTo = upTo
            self.flatAmount = flatAmount
            self.flatAmountDecimal = flatAmountDecimal
            self.unitAmount = unitAmount
            self.unitAmountDecimal = unitAmountDecimal
        }
    }
}

extension StripeContracts6.Prices.Request.Create {
    public enum TiersMode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case graduated
        case volume
    }
}

extension StripeContracts6.Prices.Request.Create {
    @Form(keys: .snake)
    public struct TransformQuantity: Hashable, Sendable, Form.Coded {
        public var divideBy: Int64
        public var round: StripeContracts6.Prices.Request.Create.TransformQuantity.Round

        public init(divideBy: Int64, round: StripeContracts6.Prices.Request.Create.TransformQuantity.Round) {
            self.divideBy = divideBy
            self.round = round
        }
    }
}

extension StripeContracts6.Prices.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts6.Prices.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts6.Prices.Request.Update.CurrencyOptions.TaxBehavior {
    public var description: String { rawValue }
}

extension StripeContracts6.Prices.Request.Update.CurrencyOptions.Tiers.UpTo {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(String.fields, node) { return .inf(value) }
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                if case .value(let text) = node { return .other(text) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .inf(let value): try String.fields.serialize(value, into: &node)
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                case .other(let value): node = .value(value)
                }
            }
        )
    }
}

extension StripeContracts6.Prices.Request.Update.CurrencyOptions.Tiers {
    public indirect enum UpTo: Hashable, Sendable, Form.Coded {
        case inf(String)
        case integer(Int64)
        case other(String)
    }
}

extension StripeContracts6.Prices.Request.Update.CurrencyOptions {
    @Form(keys: .snake)
    public struct CustomUnitAmount: Hashable, Sendable, Form.Coded {
        public var enabled: Bool
        public var maximum: Int64?
        public var minimum: Int64?
        public var preset: Int64?

        public init(enabled: Bool, maximum: Int64? = nil, minimum: Int64? = nil, preset: Int64? = nil) {
            self.enabled = enabled
            self.maximum = maximum
            self.minimum = minimum
            self.preset = preset
        }
    }
}

extension StripeContracts6.Prices.Request.Update.CurrencyOptions {
    public enum TaxBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case exclusive
        case inclusive
        case unspecified
    }
}

extension StripeContracts6.Prices.Request.Update.CurrencyOptions {
    @Form(keys: .snake)
    public struct Tiers: Hashable, Sendable, Form.Coded {
        public var upTo: StripeContracts6.Prices.Request.Update.CurrencyOptions.Tiers.UpTo
        public var flatAmount: Int64?
        public var flatAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var unitAmount: Int64?
        public var unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(
            upTo: StripeContracts6.Prices.Request.Update.CurrencyOptions.Tiers.UpTo,
            flatAmount: Int64? = nil,
            flatAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            unitAmount: Int64? = nil,
            unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil
        ) {
            self.upTo = upTo
            self.flatAmount = flatAmount
            self.flatAmountDecimal = flatAmountDecimal
            self.unitAmount = unitAmount
            self.unitAmountDecimal = unitAmountDecimal
        }
    }
}

extension StripeContracts6.Prices.Request.Update.TaxBehavior {
    public var description: String { rawValue }
}

extension StripeContracts6.Prices.Request.Update {
    @Form(keys: .snake)
    public struct CurrencyOptions: Hashable, Sendable, Form.Coded {
        public var customUnitAmount: StripeContracts6.Prices.Request.Update.CurrencyOptions.CustomUnitAmount?
        public var taxBehavior: StripeContracts6.Prices.Request.Update.CurrencyOptions.TaxBehavior?
        public var tiers: [StripeContracts6.Prices.Request.Update.CurrencyOptions.Tiers]?
        public var unitAmount: Int64?
        public var unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(
            customUnitAmount: StripeContracts6.Prices.Request.Update.CurrencyOptions.CustomUnitAmount? = nil,
            taxBehavior: StripeContracts6.Prices.Request.Update.CurrencyOptions.TaxBehavior? = nil,
            tiers: [StripeContracts6.Prices.Request.Update.CurrencyOptions.Tiers]? = nil,
            unitAmount: Int64? = nil,
            unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil
        ) {
            self.customUnitAmount = customUnitAmount
            self.taxBehavior = taxBehavior
            self.tiers = tiers
            self.unitAmount = unitAmount
            self.unitAmountDecimal = unitAmountDecimal
        }
    }
}

extension StripeContracts6.Prices.Request.Update {
    public enum TaxBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case exclusive
        case inclusive
        case unspecified
    }
}
