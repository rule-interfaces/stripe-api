public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountUnificationAccountController: Hashable, Sendable, JSON.Coded {
        public var type: Stripe.AccountUnificationAccountController.TypeValue
        public var fees: Stripe.AccountUnificationAccountControllerFees?
        public var isController: Bool?
        public var losses: Stripe.AccountUnificationAccountControllerLosses?
        public var requirementCollection: Stripe.AccountUnificationAccountController.RequirementCollection?
        public var stripeDashboard: Stripe.AccountUnificationAccountControllerStripeDashboard?

        public init(
            type: Stripe.AccountUnificationAccountController.TypeValue,
            fees: Stripe.AccountUnificationAccountControllerFees? = nil,
            isController: Bool? = nil,
            losses: Stripe.AccountUnificationAccountControllerLosses? = nil,
            requirementCollection: Stripe.AccountUnificationAccountController.RequirementCollection? = nil,
            stripeDashboard: Stripe.AccountUnificationAccountControllerStripeDashboard? = nil
        ) {
            self.type = type
            self.fees = fees
            self.isController = isController
            self.losses = losses
            self.requirementCollection = requirementCollection
            self.stripeDashboard = stripeDashboard
        }
    }
}

extension Stripe.AccountUnificationAccountController.RequirementCollection {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "application": .application
            case "stripe": .stripe
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .application: "application"
        case .stripe: "stripe"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountUnificationAccountController.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "account": .account
            case "application": .application
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .account: "account"
        case .application: "application"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountUnificationAccountController {
    public enum RequirementCollection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case application
        case stripe
        case other(String)
    }
}

extension Stripe.AccountUnificationAccountController {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case account
        case application
        case other(String)
    }
}
