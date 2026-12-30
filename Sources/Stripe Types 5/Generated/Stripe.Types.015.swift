public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShippingRate: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var created: Int64
        public var id: String
        public var livemode: Bool
        public var metadata: [String: String]
        public let object: Stripe.ShippingRate.Object
        public let type: Stripe.ShippingRate.TypeValue
        public var deliveryEstimate: Stripe.ShippingRateDeliveryEstimate?
        public var displayName: String?
        public var fixedAmount: Stripe.ShippingRateFixedAmount?
        public var taxBehavior: Stripe.ShippingRate.TaxBehavior?
        public var taxCode: Stripe.Expandable<Stripe.TaxCode>?

        public init(
            active: Bool,
            created: Int64,
            id: String,
            livemode: Bool,
            metadata: [String: String],
            deliveryEstimate: Stripe.ShippingRateDeliveryEstimate? = nil,
            displayName: String? = nil,
            fixedAmount: Stripe.ShippingRateFixedAmount? = nil,
            taxBehavior: Stripe.ShippingRate.TaxBehavior? = nil,
            taxCode: Stripe.Expandable<Stripe.TaxCode>? = nil
        ) {
            self.active = active
            self.created = created
            self.id = id
            self.livemode = livemode
            self.metadata = metadata
            self.deliveryEstimate = deliveryEstimate
            self.displayName = displayName
            self.fixedAmount = fixedAmount
            self.taxBehavior = taxBehavior
            self.taxCode = taxCode
            self.object = .shippingRate
            self.type = .fixedAmount
        }

        private init(
            active: Bool,
            created: Int64,
            id: String,
            livemode: Bool,
            metadata: [String: String],
            object: Stripe.ShippingRate.Object,
            type: Stripe.ShippingRate.TypeValue,
            deliveryEstimate: Stripe.ShippingRateDeliveryEstimate?,
            displayName: String?,
            fixedAmount: Stripe.ShippingRateFixedAmount?,
            taxBehavior: Stripe.ShippingRate.TaxBehavior?,
            taxCode: Stripe.Expandable<Stripe.TaxCode>?
        ) {
            self.active = active
            self.created = created
            self.id = id
            self.livemode = livemode
            self.metadata = metadata
            self.object = object
            self.type = type
            self.deliveryEstimate = deliveryEstimate
            self.displayName = displayName
            self.fixedAmount = fixedAmount
            self.taxBehavior = taxBehavior
            self.taxCode = taxCode
        }
    }
}

extension Stripe.ShippingRate.Object {
    public var description: String { rawValue }
}

extension Stripe.ShippingRate.TaxBehavior {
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

extension Stripe.ShippingRate.TypeValue {
    public var description: String { rawValue }
}

extension Stripe.ShippingRate {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case shippingRate = "shipping_rate"
    }
}

extension Stripe.ShippingRate {
    public enum TaxBehavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case exclusive
        case inclusive
        case unspecified
        case other(String)
    }
}

extension Stripe.ShippingRate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fixedAmount = "fixed_amount"
    }
}
