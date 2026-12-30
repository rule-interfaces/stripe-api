public import Coder
public import ISO_4217
public import JSON
import JSON_ISO_4217
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_4

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BankAccount: Hashable, Sendable, JSON.Coded {
        public var country: String
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var id: String
        public var last4: String
        public let object: Stripe.BankAccount.Object
        public var status: String
        public var account: Stripe.Expandable<Stripe.Account>?
        public var accountHolderName: String?
        public var accountHolderType: String?
        public var accountType: String?
        public var availablePayoutMethods: [Stripe.BankAccount.AvailablePayoutMethods]?
        public var bankName: String?
        public var customer: Stripe.BankAccount.Customer?
        public var defaultForCurrency: Bool?
        public var fingerprint: String?
        public var futureRequirements: Stripe.ExternalAccountRequirements?
        public var metadata: [String: String]?
        public var requirements: Stripe.ExternalAccountRequirements?
        public var routingNumber: String?

        public init(
            country: String,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            id: String,
            last4: String,
            status: String,
            account: Stripe.Expandable<Stripe.Account>? = nil,
            accountHolderName: String? = nil,
            accountHolderType: String? = nil,
            accountType: String? = nil,
            availablePayoutMethods: [Stripe.BankAccount.AvailablePayoutMethods]? = nil,
            bankName: String? = nil,
            customer: Stripe.BankAccount.Customer? = nil,
            defaultForCurrency: Bool? = nil,
            fingerprint: String? = nil,
            futureRequirements: Stripe.ExternalAccountRequirements? = nil,
            metadata: [String: String]? = nil,
            requirements: Stripe.ExternalAccountRequirements? = nil,
            routingNumber: String? = nil
        ) {
            self.country = country
            self.currency = currency
            self.id = id
            self.last4 = last4
            self.status = status
            self.account = account
            self.accountHolderName = accountHolderName
            self.accountHolderType = accountHolderType
            self.accountType = accountType
            self.availablePayoutMethods = availablePayoutMethods
            self.bankName = bankName
            self.customer = customer
            self.defaultForCurrency = defaultForCurrency
            self.fingerprint = fingerprint
            self.futureRequirements = futureRequirements
            self.metadata = metadata
            self.requirements = requirements
            self.routingNumber = routingNumber
            self.object = .bankAccount
        }

        private init(
            country: String,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            id: String,
            last4: String,
            object: Stripe.BankAccount.Object,
            status: String,
            account: Stripe.Expandable<Stripe.Account>?,
            accountHolderName: String?,
            accountHolderType: String?,
            accountType: String?,
            availablePayoutMethods: [Stripe.BankAccount.AvailablePayoutMethods]?,
            bankName: String?,
            customer: Stripe.BankAccount.Customer?,
            defaultForCurrency: Bool?,
            fingerprint: String?,
            futureRequirements: Stripe.ExternalAccountRequirements?,
            metadata: [String: String]?,
            requirements: Stripe.ExternalAccountRequirements?,
            routingNumber: String?
        ) {
            self.country = country
            self.currency = currency
            self.id = id
            self.last4 = last4
            self.object = object
            self.status = status
            self.account = account
            self.accountHolderName = accountHolderName
            self.accountHolderType = accountHolderType
            self.accountType = accountType
            self.availablePayoutMethods = availablePayoutMethods
            self.bankName = bankName
            self.customer = customer
            self.defaultForCurrency = defaultForCurrency
            self.fingerprint = fingerprint
            self.futureRequirements = futureRequirements
            self.metadata = metadata
            self.requirements = requirements
            self.routingNumber = routingNumber
        }
    }
}

extension Stripe.BankAccount.AvailablePayoutMethods {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "instant": .instant
            case "standard": .standard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .instant: "instant"
        case .standard: "standard"
        case .other(let value): value
        }
    }
}

extension Stripe.BankAccount.Customer {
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

extension Stripe.BankAccount.Object {
    public var description: String { rawValue }
}

extension Stripe.BankAccount {
    public enum AvailablePayoutMethods: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case instant
        case standard
        case other(String)
    }
}

extension Stripe.BankAccount {
    public enum Customer: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case customer(Stripe.Customer)
        indirect case deletedCustomer(Stripe.DeletedCustomer)
        case other(JSON)
    }
}

extension Stripe.BankAccount {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bankAccount = "bank_account"
    }
}
