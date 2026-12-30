public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransformQuantity: Hashable, Sendable, JSON.Coded {
        public var divideBy: Int64
        public var round: Stripe.TransformQuantity.Round

        public init(divideBy: Int64, round: Stripe.TransformQuantity.Round) {
            self.divideBy = divideBy
            self.round = round
        }
    }
}

extension Stripe.TransformQuantity.Round {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "down": .down
            case "up": .up
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .down: "down"
        case .up: "up"
        case .other(let value): value
        }
    }
}

extension Stripe.TransformQuantity {
    public enum Round: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case down
        case up
        case other(String)
    }
}
