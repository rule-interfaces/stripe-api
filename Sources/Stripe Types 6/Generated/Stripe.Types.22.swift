public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_4

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TestHelpersTestClock: Hashable, Sendable, JSON.Coded {
        public var created: Int64
        public var deletesAfter: Int64
        public var frozenTime: Int64
        public var id: String
        public var livemode: Bool
        public let object: Stripe.TestHelpersTestClock.Object
        public var status: Stripe.TestHelpersTestClock.Status
        public var statusDetails: Stripe.BillingClocksResourceStatusDetailsStatusDetails
        public var name: String?

        public init(
            created: Int64,
            deletesAfter: Int64,
            frozenTime: Int64,
            id: String,
            livemode: Bool,
            status: Stripe.TestHelpersTestClock.Status,
            statusDetails: Stripe.BillingClocksResourceStatusDetailsStatusDetails,
            name: String? = nil
        ) {
            self.created = created
            self.deletesAfter = deletesAfter
            self.frozenTime = frozenTime
            self.id = id
            self.livemode = livemode
            self.status = status
            self.statusDetails = statusDetails
            self.name = name
            self.object = .testHelpersTestClock
        }

        private init(
            created: Int64,
            deletesAfter: Int64,
            frozenTime: Int64,
            id: String,
            livemode: Bool,
            object: Stripe.TestHelpersTestClock.Object,
            status: Stripe.TestHelpersTestClock.Status,
            statusDetails: Stripe.BillingClocksResourceStatusDetailsStatusDetails,
            name: String?
        ) {
            self.created = created
            self.deletesAfter = deletesAfter
            self.frozenTime = frozenTime
            self.id = id
            self.livemode = livemode
            self.object = object
            self.status = status
            self.statusDetails = statusDetails
            self.name = name
        }
    }
}

extension Stripe.TestHelpersTestClock.Object {
    public var description: String { rawValue }
}

extension Stripe.TestHelpersTestClock.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "advancing": .advancing
            case "internal_failure": .internalFailure
            case "ready": .ready
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .advancing: "advancing"
        case .internalFailure: "internal_failure"
        case .ready: "ready"
        case .other(let value): value
        }
    }
}

extension Stripe.TestHelpersTestClock {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case testHelpersTestClock = "test_helpers.test_clock"
    }
}

extension Stripe.TestHelpersTestClock {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case advancing
        case internalFailure
        case ready
        case other(String)
    }
}
