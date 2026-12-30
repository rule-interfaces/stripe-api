public import Coder
public import Decimal
public import JSON
import JSON_Decimal
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuingAuthorizationFuelData: Hashable, Sendable, JSON.Coded {
        public var industryProductCode: String?
        public var quantityDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var type: Stripe.IssuingAuthorizationFuelData.TypeValue?
        public var unit: Stripe.IssuingAuthorizationFuelData.Unit?
        public var unitCostDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(
            industryProductCode: String? = nil,
            quantityDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            type: Stripe.IssuingAuthorizationFuelData.TypeValue? = nil,
            unit: Stripe.IssuingAuthorizationFuelData.Unit? = nil,
            unitCostDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil
        ) {
            self.industryProductCode = industryProductCode
            self.quantityDecimal = quantityDecimal
            self.type = type
            self.unit = unit
            self.unitCostDecimal = unitCostDecimal
        }
    }
}

extension Stripe.IssuingAuthorizationFuelData.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "diesel": .diesel
            case "other": .other
            case "unleaded_plus": .unleadedPlus
            case "unleaded_regular": .unleadedRegular
            case "unleaded_super": .unleadedSuper
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .diesel: "diesel"
        case .other: "other"
        case .unleadedPlus: "unleaded_plus"
        case .unleadedRegular: "unleaded_regular"
        case .unleadedSuper: "unleaded_super"
        case .otherValue(let value): value
        }
    }
}

extension Stripe.IssuingAuthorizationFuelData.Unit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "charging_minute": .chargingMinute
            case "imperial_gallon": .imperialGallon
            case "kilogram": .kilogram
            case "kilowatt_hour": .kilowattHour
            case "liter": .liter
            case "other": .other
            case "pound": .pound
            case "us_gallon": .usGallon
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .chargingMinute: "charging_minute"
        case .imperialGallon: "imperial_gallon"
        case .kilogram: "kilogram"
        case .kilowattHour: "kilowatt_hour"
        case .liter: "liter"
        case .other: "other"
        case .pound: "pound"
        case .usGallon: "us_gallon"
        case .otherValue(let value): value
        }
    }
}

extension Stripe.IssuingAuthorizationFuelData {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case diesel
        case other
        case unleadedPlus
        case unleadedRegular
        case unleadedSuper
        case otherValue(String)
    }
}

extension Stripe.IssuingAuthorizationFuelData {
    public enum Unit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case chargingMinute
        case imperialGallon
        case kilogram
        case kilowattHour
        case liter
        case other
        case pound
        case usGallon
        case otherValue(String)
    }
}
