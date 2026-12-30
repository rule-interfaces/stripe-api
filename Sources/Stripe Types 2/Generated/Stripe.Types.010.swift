public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlatformEarningFeeSource: Hashable, Sendable, JSON.Coded {
        public var type: Stripe.PlatformEarningFeeSource.TypeValue
        public var charge: String?
        public var payout: String?

        public init(type: Stripe.PlatformEarningFeeSource.TypeValue, charge: String? = nil, payout: String? = nil) {
            self.type = type
            self.charge = charge
            self.payout = payout
        }
    }
}

extension Stripe.PlatformEarningFeeSource.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "charge": .charge
            case "payout": .payout
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .charge: "charge"
        case .payout: "payout"
        case .other(let value): value
        }
    }
}

extension Stripe.PlatformEarningFeeSource {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case charge
        case payout
        case other(String)
    }
}
