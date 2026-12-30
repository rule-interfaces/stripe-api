public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxCodeRequirements: Hashable, Sendable, JSON.Coded {
        public var performanceLocation: Stripe.TaxCodeRequirements.PerformanceLocation

        public init(performanceLocation: Stripe.TaxCodeRequirements.PerformanceLocation) {
            self.performanceLocation = performanceLocation
        }
    }
}

extension Stripe.TaxCodeRequirements.PerformanceLocation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "optional": .optional
            case "required": .required
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .optional: "optional"
        case .required: "required"
        case .other(let value): value
        }
    }
}

extension Stripe.TaxCodeRequirements {
    public enum PerformanceLocation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case optional
        case required
        case other(String)
    }
}
