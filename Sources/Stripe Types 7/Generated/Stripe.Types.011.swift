public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_4
public import Stripe_Types_5
public import Stripe_Types_6

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingCreditGrant: Hashable, Sendable, JSON.Coded {
        public var amount: Stripe.BillingCreditGrantsResourceAmount
        public var applicabilityConfig: Stripe.BillingCreditGrantsResourceApplicabilityConfig
        public var category: Stripe.BillingCreditGrant.Category
        public var created: Int64
        public var customer: Stripe.BillingCreditGrant.Customer
        public var id: String
        public var livemode: Bool
        public var metadata: [String: String]
        public let object: Stripe.BillingCreditGrant.Object
        public var updated: Int64
        public var customerAccount: String?
        public var effectiveAt: Int64?
        public var expiresAt: Int64?
        public var name: String?
        public var priority: Int64?
        public var testClock: Stripe.Expandable<Stripe.TestHelpersTestClock>?
        public var voidedAt: Int64?

        public init(
            amount: Stripe.BillingCreditGrantsResourceAmount,
            applicabilityConfig: Stripe.BillingCreditGrantsResourceApplicabilityConfig,
            category: Stripe.BillingCreditGrant.Category,
            created: Int64,
            customer: Stripe.BillingCreditGrant.Customer,
            id: String,
            livemode: Bool,
            metadata: [String: String],
            updated: Int64,
            customerAccount: String? = nil,
            effectiveAt: Int64? = nil,
            expiresAt: Int64? = nil,
            name: String? = nil,
            priority: Int64? = nil,
            testClock: Stripe.Expandable<Stripe.TestHelpersTestClock>? = nil,
            voidedAt: Int64? = nil
        ) {
            self.amount = amount
            self.applicabilityConfig = applicabilityConfig
            self.category = category
            self.created = created
            self.customer = customer
            self.id = id
            self.livemode = livemode
            self.metadata = metadata
            self.updated = updated
            self.customerAccount = customerAccount
            self.effectiveAt = effectiveAt
            self.expiresAt = expiresAt
            self.name = name
            self.priority = priority
            self.testClock = testClock
            self.voidedAt = voidedAt
            self.object = .billingCreditGrant
        }

        private init(
            amount: Stripe.BillingCreditGrantsResourceAmount,
            applicabilityConfig: Stripe.BillingCreditGrantsResourceApplicabilityConfig,
            category: Stripe.BillingCreditGrant.Category,
            created: Int64,
            customer: Stripe.BillingCreditGrant.Customer,
            id: String,
            livemode: Bool,
            metadata: [String: String],
            object: Stripe.BillingCreditGrant.Object,
            updated: Int64,
            customerAccount: String?,
            effectiveAt: Int64?,
            expiresAt: Int64?,
            name: String?,
            priority: Int64?,
            testClock: Stripe.Expandable<Stripe.TestHelpersTestClock>?,
            voidedAt: Int64?
        ) {
            self.amount = amount
            self.applicabilityConfig = applicabilityConfig
            self.category = category
            self.created = created
            self.customer = customer
            self.id = id
            self.livemode = livemode
            self.metadata = metadata
            self.object = object
            self.updated = updated
            self.customerAccount = customerAccount
            self.effectiveAt = effectiveAt
            self.expiresAt = expiresAt
            self.name = name
            self.priority = priority
            self.testClock = testClock
            self.voidedAt = voidedAt
        }
    }
}

extension Stripe.BillingCreditGrant.Category {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "paid": .paid
            case "promotional": .promotional
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .paid: "paid"
        case .promotional: "promotional"
        case .other(let value): value
        }
    }
}

extension Stripe.BillingCreditGrant.Customer {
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

extension Stripe.BillingCreditGrant.Object {
    public var description: String { rawValue }
}

extension Stripe.BillingCreditGrant {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case paid
        case promotional
        case other(String)
    }
}

extension Stripe.BillingCreditGrant {
    public enum Customer: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case customer(Stripe.Customer)
        indirect case deletedCustomer(Stripe.DeletedCustomer)
        case other(JSON)
    }
}

extension Stripe.BillingCreditGrant {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case billingCreditGrant = "billing.credit_grant"
    }
}
