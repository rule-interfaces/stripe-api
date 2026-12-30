public import Coder
public import Decimal
public import ISO_4217
public import JSON
import JSON_Decimal
import JSON_ISO_4217
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2
public import Stripe_Types_4

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Price: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var billingScheme: Stripe.Price.BillingScheme
        public var created: Int64
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var id: String
        public var livemode: Bool
        public var metadata: [String: String]
        public let object: Stripe.Price.Object
        public var product: Stripe.Price.Product
        public var type: Stripe.Price.TypeValue
        public var currencyOptions: [String: Stripe.CurrencyOption]?
        public var customUnitAmount: Stripe.CustomUnitAmount?
        public var lookupKey: String?
        public var nickname: String?
        public var recurring: Stripe.Recurring?
        public var taxBehavior: Stripe.Price.TaxBehavior?
        public var tiers: [Stripe.PriceTier]?
        public var tiersMode: Stripe.Price.TiersMode?
        public var transformQuantity: Stripe.TransformQuantity?
        public var unitAmount: Int64?
        public var unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(
            active: Bool,
            billingScheme: Stripe.Price.BillingScheme,
            created: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            id: String,
            livemode: Bool,
            metadata: [String: String],
            product: Stripe.Price.Product,
            type: Stripe.Price.TypeValue,
            currencyOptions: [String: Stripe.CurrencyOption]? = nil,
            customUnitAmount: Stripe.CustomUnitAmount? = nil,
            lookupKey: String? = nil,
            nickname: String? = nil,
            recurring: Stripe.Recurring? = nil,
            taxBehavior: Stripe.Price.TaxBehavior? = nil,
            tiers: [Stripe.PriceTier]? = nil,
            tiersMode: Stripe.Price.TiersMode? = nil,
            transformQuantity: Stripe.TransformQuantity? = nil,
            unitAmount: Int64? = nil,
            unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil
        ) {
            self.active = active
            self.billingScheme = billingScheme
            self.created = created
            self.currency = currency
            self.id = id
            self.livemode = livemode
            self.metadata = metadata
            self.product = product
            self.type = type
            self.currencyOptions = currencyOptions
            self.customUnitAmount = customUnitAmount
            self.lookupKey = lookupKey
            self.nickname = nickname
            self.recurring = recurring
            self.taxBehavior = taxBehavior
            self.tiers = tiers
            self.tiersMode = tiersMode
            self.transformQuantity = transformQuantity
            self.unitAmount = unitAmount
            self.unitAmountDecimal = unitAmountDecimal
            self.object = .price
        }

        private init(
            active: Bool,
            billingScheme: Stripe.Price.BillingScheme,
            created: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            id: String,
            livemode: Bool,
            metadata: [String: String],
            object: Stripe.Price.Object,
            product: Stripe.Price.Product,
            type: Stripe.Price.TypeValue,
            currencyOptions: [String: Stripe.CurrencyOption]?,
            customUnitAmount: Stripe.CustomUnitAmount?,
            lookupKey: String?,
            nickname: String?,
            recurring: Stripe.Recurring?,
            taxBehavior: Stripe.Price.TaxBehavior?,
            tiers: [Stripe.PriceTier]?,
            tiersMode: Stripe.Price.TiersMode?,
            transformQuantity: Stripe.TransformQuantity?,
            unitAmount: Int64?,
            unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?
        ) {
            self.active = active
            self.billingScheme = billingScheme
            self.created = created
            self.currency = currency
            self.id = id
            self.livemode = livemode
            self.metadata = metadata
            self.object = object
            self.product = product
            self.type = type
            self.currencyOptions = currencyOptions
            self.customUnitAmount = customUnitAmount
            self.lookupKey = lookupKey
            self.nickname = nickname
            self.recurring = recurring
            self.taxBehavior = taxBehavior
            self.tiers = tiers
            self.tiersMode = tiersMode
            self.transformQuantity = transformQuantity
            self.unitAmount = unitAmount
            self.unitAmountDecimal = unitAmountDecimal
        }
    }
}

extension Stripe.Price.BillingScheme {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "per_unit": .perUnit
            case "tiered": .tiered
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .perUnit: "per_unit"
        case .tiered: "tiered"
        case .other(let value): value
        }
    }
}

extension Stripe.Price.Object {
    public var description: String { rawValue }
}

extension Stripe.Price.Product {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["deleted"] == .bool(true) && json["object"] == .string("product") { return .deletedProduct(try Stripe.DeletedProduct.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("product") { return .product(try Stripe.Product.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .product(let value): try Stripe.Product.coder.json(value)
                case .deletedProduct(let value): try Stripe.DeletedProduct.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.Price.TaxBehavior {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "exclusive": .exclusive
            case "inclusive": .inclusive
            case "unspecified": .unspecified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .exclusive: "exclusive"
        case .inclusive: "inclusive"
        case .unspecified: "unspecified"
        case .other(let value): value
        }
    }
}

extension Stripe.Price.TiersMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "graduated": .graduated
            case "volume": .volume
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .graduated: "graduated"
        case .volume: "volume"
        case .other(let value): value
        }
    }
}

extension Stripe.Price.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "one_time": .oneTime
            case "recurring": .recurring
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .oneTime: "one_time"
        case .recurring: "recurring"
        case .other(let value): value
        }
    }
}

extension Stripe.Price {
    public enum BillingScheme: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case perUnit
        case tiered
        case other(String)
    }
}

extension Stripe.Price {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case price
    }
}

extension Stripe.Price {
    public enum Product: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case product(Stripe.Product)
        indirect case deletedProduct(Stripe.DeletedProduct)
        case other(JSON)
    }
}

extension Stripe.Price {
    public enum TaxBehavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case exclusive
        case inclusive
        case unspecified
        case other(String)
    }
}

extension Stripe.Price {
    public enum TiersMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case graduated
        case volume
        case other(String)
    }
}

extension Stripe.Price {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case oneTime
        case recurring
        case other(String)
    }
}
