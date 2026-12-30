public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2
public import Stripe_Types_5
public import Stripe_Types_6

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionSchedule: Hashable, Sendable, JSON.Coded {
        public var created: Int64
        public var customer: Stripe.SubscriptionSchedule.Customer
        public var defaultSettings: Stripe.SubscriptionSchedulesResourceDefaultSettings
        public var endBehavior: Stripe.SubscriptionSchedule.EndBehavior
        public var id: String
        public var livemode: Bool
        public let object: Stripe.SubscriptionSchedule.Object
        public var phases: [Stripe.SubscriptionSchedulePhaseConfiguration]
        public var status: Stripe.SubscriptionSchedule.Status
        public var application: Stripe.SubscriptionSchedule.Application?
        public var billingMode: Stripe.SubscriptionsResourceBillingMode?
        public var canceledAt: Int64?
        public var completedAt: Int64?
        public var currentPhase: Stripe.SubscriptionScheduleCurrentPhase?
        public var customerAccount: String?
        public var metadata: [String: String]?
        public var pauseSchedules: [Stripe.SubscriptionSchedulesResourcePauseSchedule]?
        public var releasedAt: Int64?
        public var releasedSubscription: String?
        public var subscription: Stripe.Expandable<Stripe.Subscription>?
        public var testClock: Stripe.Expandable<Stripe.TestHelpersTestClock>?

        @inline(never)
        public init(
            created: Int64,
            customer: Stripe.SubscriptionSchedule.Customer,
            defaultSettings: Stripe.SubscriptionSchedulesResourceDefaultSettings,
            endBehavior: Stripe.SubscriptionSchedule.EndBehavior,
            id: String,
            livemode: Bool,
            phases: [Stripe.SubscriptionSchedulePhaseConfiguration],
            status: Stripe.SubscriptionSchedule.Status,
            application: Stripe.SubscriptionSchedule.Application? = nil,
            billingMode: Stripe.SubscriptionsResourceBillingMode? = nil,
            canceledAt: Int64? = nil,
            completedAt: Int64? = nil,
            currentPhase: Stripe.SubscriptionScheduleCurrentPhase? = nil,
            customerAccount: String? = nil,
            metadata: [String: String]? = nil,
            pauseSchedules: [Stripe.SubscriptionSchedulesResourcePauseSchedule]? = nil,
            releasedAt: Int64? = nil,
            releasedSubscription: String? = nil,
            subscription: Stripe.Expandable<Stripe.Subscription>? = nil,
            testClock: Stripe.Expandable<Stripe.TestHelpersTestClock>? = nil
        ) {
            self.created = created
            self.customer = customer
            self.defaultSettings = defaultSettings
            self.endBehavior = endBehavior
            self.id = id
            self.livemode = livemode
            self.phases = phases
            self.status = status
            self.application = application
            self.billingMode = billingMode
            self.canceledAt = canceledAt
            self.completedAt = completedAt
            self.currentPhase = currentPhase
            self.customerAccount = customerAccount
            self.metadata = metadata
            self.pauseSchedules = pauseSchedules
            self.releasedAt = releasedAt
            self.releasedSubscription = releasedSubscription
            self.subscription = subscription
            self.testClock = testClock
            self.object = .subscriptionSchedule
        }

        private init(
            created: Int64,
            customer: Stripe.SubscriptionSchedule.Customer,
            defaultSettings: Stripe.SubscriptionSchedulesResourceDefaultSettings,
            endBehavior: Stripe.SubscriptionSchedule.EndBehavior,
            id: String,
            livemode: Bool,
            object: Stripe.SubscriptionSchedule.Object,
            phases: [Stripe.SubscriptionSchedulePhaseConfiguration],
            status: Stripe.SubscriptionSchedule.Status,
            application: Stripe.SubscriptionSchedule.Application?,
            billingMode: Stripe.SubscriptionsResourceBillingMode?,
            canceledAt: Int64?,
            completedAt: Int64?,
            currentPhase: Stripe.SubscriptionScheduleCurrentPhase?,
            customerAccount: String?,
            metadata: [String: String]?,
            pauseSchedules: [Stripe.SubscriptionSchedulesResourcePauseSchedule]?,
            releasedAt: Int64?,
            releasedSubscription: String?,
            subscription: Stripe.Expandable<Stripe.Subscription>?,
            testClock: Stripe.Expandable<Stripe.TestHelpersTestClock>?
        ) {
            self.created = created
            self.customer = customer
            self.defaultSettings = defaultSettings
            self.endBehavior = endBehavior
            self.id = id
            self.livemode = livemode
            self.object = object
            self.phases = phases
            self.status = status
            self.application = application
            self.billingMode = billingMode
            self.canceledAt = canceledAt
            self.completedAt = completedAt
            self.currentPhase = currentPhase
            self.customerAccount = customerAccount
            self.metadata = metadata
            self.pauseSchedules = pauseSchedules
            self.releasedAt = releasedAt
            self.releasedSubscription = releasedSubscription
            self.subscription = subscription
            self.testClock = testClock
        }
    }
}

extension Stripe.SubscriptionSchedule.Application {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["deleted"] == .bool(true) && json["object"] == .string("application") { return .deletedApplication(try Stripe.DeletedApplication.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("application") { return .application(try Stripe.Application.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .application(let value): try Stripe.Application.coder.json(value)
                case .deletedApplication(let value): try Stripe.DeletedApplication.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.SubscriptionSchedule.Customer {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["deleted"] == .bool(true) && json["object"] == .string("customer") { return .deletedCustomer(try Stripe.DeletedCustomer.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("customer") { return .customer(try Stripe.Customer.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .customer(let value): try Stripe.Customer.coder.json(value)
                case .deletedCustomer(let value): try Stripe.DeletedCustomer.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.SubscriptionSchedule.EndBehavior {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cancel": .cancel
            case "none": .none
            case "release": .release
            case "renew": .renew
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cancel: "cancel"
        case .none: "none"
        case .release: "release"
        case .renew: "renew"
        case .other(let value): value
        }
    }
}

extension Stripe.SubscriptionSchedule.Object {
    public var description: String { rawValue }
}

extension Stripe.SubscriptionSchedule.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "canceled": .canceled
            case "completed": .completed
            case "not_started": .notStarted
            case "released": .released
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .canceled: "canceled"
        case .completed: "completed"
        case .notStarted: "not_started"
        case .released: "released"
        case .other(let value): value
        }
    }
}

extension Stripe.SubscriptionSchedule {
    public enum Application: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case application(Stripe.Application)
        indirect case deletedApplication(Stripe.DeletedApplication)
        case other(JSON)
    }
}

extension Stripe.SubscriptionSchedule {
    public enum Customer: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case customer(Stripe.Customer)
        indirect case deletedCustomer(Stripe.DeletedCustomer)
        case other(JSON)
    }
}

extension Stripe.SubscriptionSchedule {
    public enum EndBehavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cancel
        case none
        case release
        case renew
        case other(String)
    }
}

extension Stripe.SubscriptionSchedule {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case subscriptionSchedule = "subscription_schedule"
    }
}

extension Stripe.SubscriptionSchedule {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case canceled
        case completed
        case notStarted
        case released
        case other(String)
    }
}
