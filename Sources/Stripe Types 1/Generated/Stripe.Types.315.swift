public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentFlowsIndustryMetadataCarRentalDataResourceCarRentalSupplementaryExtraCharge: Hashable, Sendable, JSON.Coded {
        public var amount: Int64?
        public var type: Stripe.PaymentFlowsIndustryMetadataCarRentalDataResourceCarRentalSupplementaryExtraCharge.TypeValue?

        public init(amount: Int64? = nil, type: Stripe.PaymentFlowsIndustryMetadataCarRentalDataResourceCarRentalSupplementaryExtraCharge.TypeValue? = nil) {
            self.amount = amount
            self.type = type
        }
    }
}

extension Stripe.PaymentFlowsIndustryMetadataCarRentalDataResourceCarRentalSupplementaryExtraCharge.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "extra_mileage": .extraMileage
            case "gas": .gas
            case "gps": .gps
            case "late_charge": .lateCharge
            case "one_way_drop_off": .oneWayDropOff
            case "other": .other
            case "parking": .parking
            case "phone": .phone
            case "regular_mileage": .regularMileage
            case "towing": .towing
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .extraMileage: "extra_mileage"
        case .gas: "gas"
        case .gps: "gps"
        case .lateCharge: "late_charge"
        case .oneWayDropOff: "one_way_drop_off"
        case .other: "other"
        case .parking: "parking"
        case .phone: "phone"
        case .regularMileage: "regular_mileage"
        case .towing: "towing"
        case .otherValue(let value): value
        }
    }
}

extension Stripe.PaymentFlowsIndustryMetadataCarRentalDataResourceCarRentalSupplementaryExtraCharge {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case extraMileage
        case gas
        case gps
        case lateCharge
        case oneWayDropOff
        case other
        case parking
        case phone
        case regularMileage
        case towing
        case otherValue(String)
    }
}
