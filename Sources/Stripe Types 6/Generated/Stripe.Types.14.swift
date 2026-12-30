public import Coder
public import Decimal
public import ISO_4217
public import JSON
import JSON_Decimal
import JSON_ISO_4217
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Plan: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var billingScheme: Stripe.Plan.BillingScheme
        public var created: Int64
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var id: String
        public var interval: Stripe.Plan.Interval
        public var intervalCount: Int64
        public var livemode: Bool
        public let object: Stripe.Plan.Object
        public var usageType: Stripe.Plan.UsageType
        public var amount: Int64?
        public var amountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var metadata: [String: String]?
        public var meter: String?
        public var nickname: String?
        public var product: Stripe.Plan.Product?
        public var tiers: [Stripe.PlanTier]?
        public var tiersMode: Stripe.Plan.TiersMode?
        public var transformUsage: Stripe.TransformUsage?
        public var trialPeriodDays: Int64?

        public init(
            active: Bool,
            billingScheme: Stripe.Plan.BillingScheme,
            created: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            id: String,
            interval: Stripe.Plan.Interval,
            intervalCount: Int64,
            livemode: Bool,
            usageType: Stripe.Plan.UsageType,
            amount: Int64? = nil,
            amountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            metadata: [String: String]? = nil,
            meter: String? = nil,
            nickname: String? = nil,
            product: Stripe.Plan.Product? = nil,
            tiers: [Stripe.PlanTier]? = nil,
            tiersMode: Stripe.Plan.TiersMode? = nil,
            transformUsage: Stripe.TransformUsage? = nil,
            trialPeriodDays: Int64? = nil
        ) {
            self.active = active
            self.billingScheme = billingScheme
            self.created = created
            self.currency = currency
            self.id = id
            self.interval = interval
            self.intervalCount = intervalCount
            self.livemode = livemode
            self.usageType = usageType
            self.amount = amount
            self.amountDecimal = amountDecimal
            self.metadata = metadata
            self.meter = meter
            self.nickname = nickname
            self.product = product
            self.tiers = tiers
            self.tiersMode = tiersMode
            self.transformUsage = transformUsage
            self.trialPeriodDays = trialPeriodDays
            self.object = .plan
        }

        private init(
            active: Bool,
            billingScheme: Stripe.Plan.BillingScheme,
            created: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            id: String,
            interval: Stripe.Plan.Interval,
            intervalCount: Int64,
            livemode: Bool,
            object: Stripe.Plan.Object,
            usageType: Stripe.Plan.UsageType,
            amount: Int64?,
            amountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?,
            metadata: [String: String]?,
            meter: String?,
            nickname: String?,
            product: Stripe.Plan.Product?,
            tiers: [Stripe.PlanTier]?,
            tiersMode: Stripe.Plan.TiersMode?,
            transformUsage: Stripe.TransformUsage?,
            trialPeriodDays: Int64?
        ) {
            self.active = active
            self.billingScheme = billingScheme
            self.created = created
            self.currency = currency
            self.id = id
            self.interval = interval
            self.intervalCount = intervalCount
            self.livemode = livemode
            self.object = object
            self.usageType = usageType
            self.amount = amount
            self.amountDecimal = amountDecimal
            self.metadata = metadata
            self.meter = meter
            self.nickname = nickname
            self.product = product
            self.tiers = tiers
            self.tiersMode = tiersMode
            self.transformUsage = transformUsage
            self.trialPeriodDays = trialPeriodDays
        }
    }
}

extension Stripe.Plan.BillingScheme {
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

extension Stripe.Plan.Interval {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "day": .day
            case "month": .month
            case "week": .week
            case "year": .year
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .day: "day"
        case .month: "month"
        case .week: "week"
        case .year: "year"
        case .other(let value): value
        }
    }
}

extension Stripe.Plan.Object {
    public var description: String { rawValue }
}

extension Stripe.Plan.Product {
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

extension Stripe.Plan.TiersMode {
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

extension Stripe.Plan.UsageType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "licensed": .licensed
            case "metered": .metered
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .licensed: "licensed"
        case .metered: "metered"
        case .other(let value): value
        }
    }
}

extension Stripe.Plan {
    public enum BillingScheme: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case perUnit
        case tiered
        case other(String)
    }
}

extension Stripe.Plan {
    public enum Interval: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case day
        case month
        case week
        case year
        case other(String)
    }
}

extension Stripe.Plan {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case plan
    }
}

extension Stripe.Plan {
    public enum Product: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case product(Stripe.Product)
        indirect case deletedProduct(Stripe.DeletedProduct)
        case other(JSON)
    }
}

extension Stripe.Plan {
    public enum TiersMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case graduated
        case volume
        case other(String)
    }
}

extension Stripe.Plan {
    public enum UsageType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case licensed
        case metered
        case other(String)
    }
}
