public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountUnificationAccountControllerStripeDashboard: Hashable, Sendable, JSON.Coded {
        public var type: Stripe.AccountUnificationAccountControllerStripeDashboard.TypeValue

        public init(type: Stripe.AccountUnificationAccountControllerStripeDashboard.TypeValue) {
            self.type = type
        }
    }
}

extension Stripe.AccountUnificationAccountControllerStripeDashboard.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "express": .express
            case "full": .full
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .express: "express"
        case .full: "full"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountUnificationAccountControllerStripeDashboard {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case express
        case full
        case none
        case other(String)
    }
}
