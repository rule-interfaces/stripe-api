public import Coder
public import ISO_4217
public import JSON
import JSON_ISO_4217
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Card: Hashable, Sendable, JSON.Coded {
        public var brand: String
        public var expMonth: Int64
        public var expYear: Int64
        public var funding: String
        public var id: String
        public var last4: String
        public let object: Stripe.Card.Object
        public var account: Stripe.Expandable<Stripe.Account>?
        public var addressCity: String?
        public var addressCountry: String?
        public var addressLine1: String?
        public var addressLine1Check: String?
        public var addressLine2: String?
        public var addressState: String?
        public var addressZip: String?
        public var addressZipCheck: String?
        public var allowRedisplay: Stripe.Card.AllowRedisplay?
        public var availablePayoutMethods: [Stripe.Card.AvailablePayoutMethods]?
        public var country: String?
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>?
        public var customer: Stripe.Card.Customer?
        public var cvcCheck: String?
        public var defaultForCurrency: Bool?
        public var dynamicLast4: String?
        public var fingerprint: String?
        public var metadata: [String: String]?
        public var name: String?
        public var networks: Stripe.TokenCardNetworks?
        public var regulatedStatus: Stripe.Card.RegulatedStatus?
        public var status: String?
        public var tokenizationMethod: String?
        public var wallet: Stripe.TokenCardWallet?

        public init(
            brand: String,
            expMonth: Int64,
            expYear: Int64,
            funding: String,
            id: String,
            last4: String,
            account: Stripe.Expandable<Stripe.Account>? = nil,
            addressCity: String? = nil,
            addressCountry: String? = nil,
            addressLine1: String? = nil,
            addressLine1Check: String? = nil,
            addressLine2: String? = nil,
            addressState: String? = nil,
            addressZip: String? = nil,
            addressZipCheck: String? = nil,
            allowRedisplay: Stripe.Card.AllowRedisplay? = nil,
            availablePayoutMethods: [Stripe.Card.AvailablePayoutMethods]? = nil,
            country: String? = nil,
            currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            customer: Stripe.Card.Customer? = nil,
            cvcCheck: String? = nil,
            defaultForCurrency: Bool? = nil,
            dynamicLast4: String? = nil,
            fingerprint: String? = nil,
            metadata: [String: String]? = nil,
            name: String? = nil,
            networks: Stripe.TokenCardNetworks? = nil,
            regulatedStatus: Stripe.Card.RegulatedStatus? = nil,
            status: String? = nil,
            tokenizationMethod: String? = nil,
            wallet: Stripe.TokenCardWallet? = nil
        ) {
            self.brand = brand
            self.expMonth = expMonth
            self.expYear = expYear
            self.funding = funding
            self.id = id
            self.last4 = last4
            self.account = account
            self.addressCity = addressCity
            self.addressCountry = addressCountry
            self.addressLine1 = addressLine1
            self.addressLine1Check = addressLine1Check
            self.addressLine2 = addressLine2
            self.addressState = addressState
            self.addressZip = addressZip
            self.addressZipCheck = addressZipCheck
            self.allowRedisplay = allowRedisplay
            self.availablePayoutMethods = availablePayoutMethods
            self.country = country
            self.currency = currency
            self.customer = customer
            self.cvcCheck = cvcCheck
            self.defaultForCurrency = defaultForCurrency
            self.dynamicLast4 = dynamicLast4
            self.fingerprint = fingerprint
            self.metadata = metadata
            self.name = name
            self.networks = networks
            self.regulatedStatus = regulatedStatus
            self.status = status
            self.tokenizationMethod = tokenizationMethod
            self.wallet = wallet
            self.object = .card
        }

        private init(
            brand: String,
            expMonth: Int64,
            expYear: Int64,
            funding: String,
            id: String,
            last4: String,
            object: Stripe.Card.Object,
            account: Stripe.Expandable<Stripe.Account>?,
            addressCity: String?,
            addressCountry: String?,
            addressLine1: String?,
            addressLine1Check: String?,
            addressLine2: String?,
            addressState: String?,
            addressZip: String?,
            addressZipCheck: String?,
            allowRedisplay: Stripe.Card.AllowRedisplay?,
            availablePayoutMethods: [Stripe.Card.AvailablePayoutMethods]?,
            country: String?,
            currency: Coder::Coder.Text<ISO.`4217`.Code>?,
            customer: Stripe.Card.Customer?,
            cvcCheck: String?,
            defaultForCurrency: Bool?,
            dynamicLast4: String?,
            fingerprint: String?,
            metadata: [String: String]?,
            name: String?,
            networks: Stripe.TokenCardNetworks?,
            regulatedStatus: Stripe.Card.RegulatedStatus?,
            status: String?,
            tokenizationMethod: String?,
            wallet: Stripe.TokenCardWallet?
        ) {
            self.brand = brand
            self.expMonth = expMonth
            self.expYear = expYear
            self.funding = funding
            self.id = id
            self.last4 = last4
            self.object = object
            self.account = account
            self.addressCity = addressCity
            self.addressCountry = addressCountry
            self.addressLine1 = addressLine1
            self.addressLine1Check = addressLine1Check
            self.addressLine2 = addressLine2
            self.addressState = addressState
            self.addressZip = addressZip
            self.addressZipCheck = addressZipCheck
            self.allowRedisplay = allowRedisplay
            self.availablePayoutMethods = availablePayoutMethods
            self.country = country
            self.currency = currency
            self.customer = customer
            self.cvcCheck = cvcCheck
            self.defaultForCurrency = defaultForCurrency
            self.dynamicLast4 = dynamicLast4
            self.fingerprint = fingerprint
            self.metadata = metadata
            self.name = name
            self.networks = networks
            self.regulatedStatus = regulatedStatus
            self.status = status
            self.tokenizationMethod = tokenizationMethod
            self.wallet = wallet
        }
    }
}

extension Stripe.Card.AllowRedisplay {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "always": .always
            case "limited": .limited
            case "unspecified": .unspecified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .always: "always"
        case .limited: "limited"
        case .unspecified: "unspecified"
        case .other(let value): value
        }
    }
}

extension Stripe.Card.AvailablePayoutMethods {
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

extension Stripe.Card.Customer {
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

extension Stripe.Card.Object {
    public var description: String { rawValue }
}

extension Stripe.Card.RegulatedStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "regulated": .regulated
            case "unregulated": .unregulated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .regulated: "regulated"
        case .unregulated: "unregulated"
        case .other(let value): value
        }
    }
}

extension Stripe.Card {
    public enum AllowRedisplay: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case always
        case limited
        case unspecified
        case other(String)
    }
}

extension Stripe.Card {
    public enum AvailablePayoutMethods: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case instant
        case standard
        case other(String)
    }
}

extension Stripe.Card {
    public enum Customer: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case customer(Stripe.Customer)
        indirect case deletedCustomer(Stripe.DeletedCustomer)
        case other(JSON)
    }
}

extension Stripe.Card {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case card
    }
}

extension Stripe.Card {
    public enum RegulatedStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case regulated
        case unregulated
        case other(String)
    }
}
