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
public import Stripe_Types_1
public import Stripe_Types_5

extension StripeContracts6 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Products: Products.Interface, Sendable {
        public protocol Interface {
            var search: StripeContracts6.Products.Search { get }
            var features: StripeContracts6.Products.Features { get }
            func list(_ query: StripeContracts6.Products.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts6.Products.Reply.List
            func create(_ headers: StripeContracts6.Products.Request.CreateHeaders, _ request: StripeContracts6.Products.Request.Create) async throws(Stripe.Failure) -> Stripe.Product
            func get(product: String, _ query: StripeContracts6.Products.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.Product
            func update(product: String, _ headers: StripeContracts6.Products.Request.UpdateHeaders, _ request: StripeContracts6.Products.Request.Update) async throws(Stripe.Failure) -> Stripe.Product
            func delete(product: String) async throws(Stripe.Failure) -> Stripe.DeletedProduct
        }
    }
}

extension StripeContracts6.Products: HTTP.Interface {}

extension StripeContracts6.Products.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/products"
        HTTP.Query.form(StripeContracts6.Products.Request.ListQuery.self)
    }
}

extension StripeContracts6.Products.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/products"
        HTTP.Header.record(StripeContracts6.Products.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts6.Products.Request.Create.self)
    }
}

extension StripeContracts6.Products.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v1/products/search")
        "v1/products"
        \.product
        HTTP.Query.form(StripeContracts6.Products.Request.GetQuery.self)
    }
}

extension StripeContracts6.Products.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/products"
        \.product
        HTTP.Header.record(StripeContracts6.Products.Request.UpdateHeaders.self)
        HTTP.Body.form(StripeContracts6.Products.Request.Update.self)
    }
}

extension StripeContracts6.Products.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/products"
        \.product
    }
}

extension StripeContracts6.Products {
    public enum Request {}
}

extension StripeContracts6.Products.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var active: Bool?
        public var created: StripeContracts6.Products.Request.ListQuery.Created?
        public var endingBefore: String?
        public var expand: [String]?
        public var ids: [String]?
        public var limit: Int64?
        public var shippable: Bool?
        public var startingAfter: String?
        public var url: String?

        public init(
            active: Bool? = nil,
            created: StripeContracts6.Products.Request.ListQuery.Created? = nil,
            endingBefore: String? = nil,
            expand: [String]? = nil,
            ids: [String]? = nil,
            limit: Int64? = nil,
            shippable: Bool? = nil,
            startingAfter: String? = nil,
            url: String? = nil
        ) {
            self.active = active
            self.created = created
            self.endingBefore = endingBefore
            self.expand = expand
            self.ids = ids
            self.limit = limit
            self.shippable = shippable
            self.startingAfter = startingAfter
            self.url = url
        }
    }
}

extension StripeContracts6.Products.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts6.Products.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var name: String
        public var active: Bool?
        public var defaultPriceData: StripeContracts6.Products.Request.Create.DefaultPriceData?
        public var description: String?
        public var expand: [String]?
        public var id: String?
        public var images: [String]?
        public var marketingFeatures: [StripeContracts6.Products.Request.Create.MarketingFeatures]?
        public var metadata: [String: String]?
        public var packageDimensions: StripeContracts6.Products.Request.Create.PackageDimensions?
        public var shippable: Bool?
        public var statementDescriptor: String?
        public var taxCode: String?
        public var taxDetails: StripeContracts6.Products.Request.Create.TaxDetails?
        public var unitLabel: String?
        public var url: String?

        public init(
            name: String,
            active: Bool? = nil,
            defaultPriceData: StripeContracts6.Products.Request.Create.DefaultPriceData? = nil,
            description: String? = nil,
            expand: [String]? = nil,
            id: String? = nil,
            images: [String]? = nil,
            marketingFeatures: [StripeContracts6.Products.Request.Create.MarketingFeatures]? = nil,
            metadata: [String: String]? = nil,
            packageDimensions: StripeContracts6.Products.Request.Create.PackageDimensions? = nil,
            shippable: Bool? = nil,
            statementDescriptor: String? = nil,
            taxCode: String? = nil,
            taxDetails: StripeContracts6.Products.Request.Create.TaxDetails? = nil,
            unitLabel: String? = nil,
            url: String? = nil
        ) {
            self.name = name
            self.active = active
            self.defaultPriceData = defaultPriceData
            self.description = description
            self.expand = expand
            self.id = id
            self.images = images
            self.marketingFeatures = marketingFeatures
            self.metadata = metadata
            self.packageDimensions = packageDimensions
            self.shippable = shippable
            self.statementDescriptor = statementDescriptor
            self.taxCode = taxCode
            self.taxDetails = taxDetails
            self.unitLabel = unitLabel
            self.url = url
        }
    }
}

extension StripeContracts6.Products.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts6.Products.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts6.Products.Request {
    @Form(keys: .snake)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var active: Bool?
        public var defaultPrice: String?
        public var description: Stripe.Change<String>?
        public var expand: [String]?
        public var images: Stripe.Change<[String]>?
        public var marketingFeatures: Stripe.Change<[StripeContracts6.Products.Request.Update.MarketingFeatures]>?
        public var metadata: Stripe.Change<[String: String]>?
        public var name: String?
        public var packageDimensions: Stripe.Change<StripeContracts6.Products.Request.Update.PackageDimensions>?
        public var shippable: Bool?
        public var statementDescriptor: String?
        public var taxCode: Stripe.Change<String>?
        public var taxDetails: Stripe.Change<StripeContracts6.Products.Request.Update.TaxDetails>?
        public var unitLabel: Stripe.Change<String>?
        public var url: Stripe.Change<String>?

        public init(
            active: Bool? = nil,
            defaultPrice: String? = nil,
            description: Stripe.Change<String>? = nil,
            expand: [String]? = nil,
            images: Stripe.Change<[String]>? = nil,
            marketingFeatures: Stripe.Change<[StripeContracts6.Products.Request.Update.MarketingFeatures]>? = nil,
            metadata: Stripe.Change<[String: String]>? = nil,
            name: String? = nil,
            packageDimensions: Stripe.Change<StripeContracts6.Products.Request.Update.PackageDimensions>? = nil,
            shippable: Bool? = nil,
            statementDescriptor: String? = nil,
            taxCode: Stripe.Change<String>? = nil,
            taxDetails: Stripe.Change<StripeContracts6.Products.Request.Update.TaxDetails>? = nil,
            unitLabel: Stripe.Change<String>? = nil,
            url: Stripe.Change<String>? = nil
        ) {
            self.active = active
            self.defaultPrice = defaultPrice
            self.description = description
            self.expand = expand
            self.images = images
            self.marketingFeatures = marketingFeatures
            self.metadata = metadata
            self.name = name
            self.packageDimensions = packageDimensions
            self.shippable = shippable
            self.statementDescriptor = statementDescriptor
            self.taxCode = taxCode
            self.taxDetails = taxDetails
            self.unitLabel = unitLabel
            self.url = url
        }
    }
}

extension StripeContracts6.Products {
    public enum Reply {}
}

extension StripeContracts6.Products.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.Product]
        public var hasMore: Bool
        public let object: StripeContracts6.Products.Reply.List.Object
        public var url: String

        public init(data: [Stripe.Product], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.Product], hasMore: Bool, object: StripeContracts6.Products.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts6.Products.Request.ListQuery.Created {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(StripeContracts6.Products.Request.ListQuery.Created.RangeQuerySpecs.fields, node) { return .rangeQuerySpecs(value) }
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .rangeQuerySpecs(let value): try StripeContracts6.Products.Request.ListQuery.Created.RangeQuerySpecs.fields.serialize(value, into: &node)
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension StripeContracts6.Products.Request.ListQuery.Created {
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

extension StripeContracts6.Products.Request.ListQuery {
    public indirect enum Created: Hashable, Sendable, Form.Coded {
        case rangeQuerySpecs(StripeContracts6.Products.Request.ListQuery.Created.RangeQuerySpecs)
        case integer(Int64)
    }
}

extension StripeContracts6.Products.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts6.Products.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts6.Products.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts6.Products.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts6.Products.Request.Create.DefaultPriceData.CurrencyOptions.TaxBehavior {
    public var description: String { rawValue }
}

extension StripeContracts6.Products.Request.Create.DefaultPriceData.CurrencyOptions.Tiers.UpTo {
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

extension StripeContracts6.Products.Request.Create.DefaultPriceData.CurrencyOptions.Tiers {
    public indirect enum UpTo: Hashable, Sendable, Form.Coded {
        case inf(String)
        case integer(Int64)
        case other(String)
    }
}

extension StripeContracts6.Products.Request.Create.DefaultPriceData.CurrencyOptions {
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

extension StripeContracts6.Products.Request.Create.DefaultPriceData.CurrencyOptions {
    public enum TaxBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case exclusive
        case inclusive
        case unspecified
    }
}

extension StripeContracts6.Products.Request.Create.DefaultPriceData.CurrencyOptions {
    @Form(keys: .snake)
    public struct Tiers: Hashable, Sendable, Form.Coded {
        public var upTo: StripeContracts6.Products.Request.Create.DefaultPriceData.CurrencyOptions.Tiers.UpTo
        public var flatAmount: Int64?
        public var flatAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var unitAmount: Int64?
        public var unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(
            upTo: StripeContracts6.Products.Request.Create.DefaultPriceData.CurrencyOptions.Tiers.UpTo,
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

extension StripeContracts6.Products.Request.Create.DefaultPriceData.Recurring.Interval {
    public var description: String { rawValue }
}

extension StripeContracts6.Products.Request.Create.DefaultPriceData.Recurring {
    public enum Interval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case month
        case week
        case year
    }
}

extension StripeContracts6.Products.Request.Create.DefaultPriceData.TaxBehavior {
    public var description: String { rawValue }
}

extension StripeContracts6.Products.Request.Create.DefaultPriceData {
    @Form(keys: .snake)
    public struct CurrencyOptions: Hashable, Sendable, Form.Coded {
        public var customUnitAmount: StripeContracts6.Products.Request.Create.DefaultPriceData.CurrencyOptions.CustomUnitAmount?
        public var taxBehavior: StripeContracts6.Products.Request.Create.DefaultPriceData.CurrencyOptions.TaxBehavior?
        public var tiers: [StripeContracts6.Products.Request.Create.DefaultPriceData.CurrencyOptions.Tiers]?
        public var unitAmount: Int64?
        public var unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(
            customUnitAmount: StripeContracts6.Products.Request.Create.DefaultPriceData.CurrencyOptions.CustomUnitAmount? = nil,
            taxBehavior: StripeContracts6.Products.Request.Create.DefaultPriceData.CurrencyOptions.TaxBehavior? = nil,
            tiers: [StripeContracts6.Products.Request.Create.DefaultPriceData.CurrencyOptions.Tiers]? = nil,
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

extension StripeContracts6.Products.Request.Create.DefaultPriceData {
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

extension StripeContracts6.Products.Request.Create.DefaultPriceData {
    @Form(keys: .snake)
    public struct Recurring: Hashable, Sendable, Form.Coded {
        public var interval: StripeContracts6.Products.Request.Create.DefaultPriceData.Recurring.Interval
        public var intervalCount: Int64?

        public init(interval: StripeContracts6.Products.Request.Create.DefaultPriceData.Recurring.Interval, intervalCount: Int64? = nil) {
            self.interval = interval
            self.intervalCount = intervalCount
        }
    }
}

extension StripeContracts6.Products.Request.Create.DefaultPriceData {
    public enum TaxBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case exclusive
        case inclusive
        case unspecified
    }
}

extension StripeContracts6.Products.Request.Create {
    @Form(keys: .snake)
    public struct DefaultPriceData: Hashable, Sendable, Form.Coded {
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var currencyOptions: [String: StripeContracts6.Products.Request.Create.DefaultPriceData.CurrencyOptions]?
        public var customUnitAmount: StripeContracts6.Products.Request.Create.DefaultPriceData.CustomUnitAmount?
        public var metadata: [String: String]?
        public var recurring: StripeContracts6.Products.Request.Create.DefaultPriceData.Recurring?
        public var taxBehavior: StripeContracts6.Products.Request.Create.DefaultPriceData.TaxBehavior?
        public var unitAmount: Int64?
        public var unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            currencyOptions: [String: StripeContracts6.Products.Request.Create.DefaultPriceData.CurrencyOptions]? = nil,
            customUnitAmount: StripeContracts6.Products.Request.Create.DefaultPriceData.CustomUnitAmount? = nil,
            metadata: [String: String]? = nil,
            recurring: StripeContracts6.Products.Request.Create.DefaultPriceData.Recurring? = nil,
            taxBehavior: StripeContracts6.Products.Request.Create.DefaultPriceData.TaxBehavior? = nil,
            unitAmount: Int64? = nil,
            unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil
        ) {
            self.currency = currency
            self.currencyOptions = currencyOptions
            self.customUnitAmount = customUnitAmount
            self.metadata = metadata
            self.recurring = recurring
            self.taxBehavior = taxBehavior
            self.unitAmount = unitAmount
            self.unitAmountDecimal = unitAmountDecimal
        }
    }
}

extension StripeContracts6.Products.Request.Create {
    @Form(keys: .snake)
    public struct MarketingFeatures: Hashable, Sendable, Form.Coded {
        public var name: String
        public var lossMessage: Stripe.Change<String>?

        public init(name: String, lossMessage: Stripe.Change<String>? = nil) {
            self.name = name
            self.lossMessage = lossMessage
        }
    }
}

extension StripeContracts6.Products.Request.Create {
    @Form(keys: .snake)
    public struct PackageDimensions: Hashable, Sendable, Form.Coded {
        public var height: Double
        public var length: Double
        public var weight: Double
        public var width: Double

        public init(height: Double, length: Double, weight: Double, width: Double) {
            self.height = height
            self.length = length
            self.weight = weight
            self.width = width
        }
    }
}

extension StripeContracts6.Products.Request.Create {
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

extension StripeContracts6.Products.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts6.Products.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts6.Products.Request.Update {
    @Form(keys: .snake)
    public struct MarketingFeatures: Hashable, Sendable, Form.Coded {
        public var name: String
        public var lossMessage: Stripe.Change<String>?

        public init(name: String, lossMessage: Stripe.Change<String>? = nil) {
            self.name = name
            self.lossMessage = lossMessage
        }
    }
}

extension StripeContracts6.Products.Request.Update {
    @Form(keys: .snake)
    public struct PackageDimensions: Hashable, Sendable, Form.Coded {
        public var height: Double
        public var length: Double
        public var weight: Double
        public var width: Double

        public init(height: Double, length: Double, weight: Double, width: Double) {
            self.height = height
            self.length = length
            self.weight = weight
            self.width = width
        }
    }
}

extension StripeContracts6.Products.Request.Update {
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
