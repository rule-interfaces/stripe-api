public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BankConnectionsResourceAccountStatusDetailsApiResourceActiveStatusDetails: Hashable, Sendable, JSON.Coded {
        public var action: Stripe.BankConnectionsResourceAccountStatusDetailsApiResourceActiveStatusDetails.Action
        public var cause: Stripe.BankConnectionsResourceAccountStatusDetailsApiResourceActiveStatusDetails.Cause
        public var expectedDeactivationDate: Int64

        public init(
            action: Stripe.BankConnectionsResourceAccountStatusDetailsApiResourceActiveStatusDetails.Action,
            cause: Stripe.BankConnectionsResourceAccountStatusDetailsApiResourceActiveStatusDetails.Cause,
            expectedDeactivationDate: Int64
        ) {
            self.action = action
            self.cause = cause
            self.expectedDeactivationDate = expectedDeactivationDate
        }
    }
}

extension Stripe.BankConnectionsResourceAccountStatusDetailsApiResourceActiveStatusDetails.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "relink_required": .relinkRequired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .relinkRequired: "relink_required"
        case .other(let value): value
        }
    }
}

extension Stripe.BankConnectionsResourceAccountStatusDetailsApiResourceActiveStatusDetails.Cause {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "access_expired": .accessExpired
            case "institution_requirement": .institutionRequirement
            case "unspecified": .unspecified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accessExpired: "access_expired"
        case .institutionRequirement: "institution_requirement"
        case .unspecified: "unspecified"
        case .other(let value): value
        }
    }
}

extension Stripe.BankConnectionsResourceAccountStatusDetailsApiResourceActiveStatusDetails {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case relinkRequired
        case other(String)
    }
}

extension Stripe.BankConnectionsResourceAccountStatusDetailsApiResourceActiveStatusDetails {
    public enum Cause: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accessExpired
        case institutionRequirement
        case unspecified
        case other(String)
    }
}
