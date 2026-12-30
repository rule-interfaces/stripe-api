public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentFlowsIndustryMetadataCarRentalDataResourceCarRentalSupplementaryDistance: Hashable, Sendable, JSON.Coded {
        public var amount: Int64?
        public var unit: Stripe.PaymentFlowsIndustryMetadataCarRentalDataResourceCarRentalSupplementaryDistance.Unit?

        public init(amount: Int64? = nil, unit: Stripe.PaymentFlowsIndustryMetadataCarRentalDataResourceCarRentalSupplementaryDistance.Unit? = nil) {
            self.amount = amount
            self.unit = unit
        }
    }
}

extension Stripe.PaymentFlowsIndustryMetadataCarRentalDataResourceCarRentalSupplementaryDistance.Unit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "kilometers": .kilometers
            case "miles": .miles
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .kilometers: "kilometers"
        case .miles: "miles"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentFlowsIndustryMetadataCarRentalDataResourceCarRentalSupplementaryDistance {
    public enum Unit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case kilometers
        case miles
        case other(String)
    }
}
