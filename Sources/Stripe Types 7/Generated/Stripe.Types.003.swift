public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_4

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Capability: Hashable, Sendable, JSON.Coded {
        public var account: Stripe.Expandable<Stripe.Account>
        public var id: String
        public let object: Stripe.Capability.Object
        public var requested: Bool
        public var status: Stripe.Capability.Status
        public var futureRequirements: Stripe.AccountCapabilityFutureRequirements?
        public var requestedAt: Int64?
        public var requirements: Stripe.AccountCapabilityRequirements?

        public init(
            account: Stripe.Expandable<Stripe.Account>,
            id: String,
            requested: Bool,
            status: Stripe.Capability.Status,
            futureRequirements: Stripe.AccountCapabilityFutureRequirements? = nil,
            requestedAt: Int64? = nil,
            requirements: Stripe.AccountCapabilityRequirements? = nil
        ) {
            self.account = account
            self.id = id
            self.requested = requested
            self.status = status
            self.futureRequirements = futureRequirements
            self.requestedAt = requestedAt
            self.requirements = requirements
            self.object = .capability
        }

        private init(
            account: Stripe.Expandable<Stripe.Account>,
            id: String,
            object: Stripe.Capability.Object,
            requested: Bool,
            status: Stripe.Capability.Status,
            futureRequirements: Stripe.AccountCapabilityFutureRequirements?,
            requestedAt: Int64?,
            requirements: Stripe.AccountCapabilityRequirements?
        ) {
            self.account = account
            self.id = id
            self.object = object
            self.requested = requested
            self.status = status
            self.futureRequirements = futureRequirements
            self.requestedAt = requestedAt
            self.requirements = requirements
        }
    }
}

extension Stripe.Capability.Object {
    public var description: String { rawValue }
}

extension Stripe.Capability.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            case "unrequested": .unrequested
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .unrequested: "unrequested"
        case .other(let value): value
        }
    }
}

extension Stripe.Capability {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case capability
    }
}

extension Stripe.Capability {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case unrequested
        case other(String)
    }
}
