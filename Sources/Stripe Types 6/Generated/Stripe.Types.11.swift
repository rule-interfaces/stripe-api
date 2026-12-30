public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_4
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuingCardholder: Hashable, Sendable, JSON.Coded {
        public var billing: Stripe.IssuingCardholderAddress
        public var created: Int64
        public var id: String
        public var livemode: Bool
        public var metadata: [String: String]
        public var name: String
        public let object: Stripe.IssuingCardholder.Object
        public var requirements: Stripe.IssuingCardholderRequirements
        public var status: Stripe.IssuingCardholder.Status
        public var type: Stripe.IssuingCardholder.TypeValue
        public var company: Stripe.IssuingCardholderCompany?
        public var email: String?
        public var individual: Stripe.IssuingCardholderIndividual?
        public var phoneNumber: String?
        public var preferredLocales: [Stripe.IssuingCardholder.PreferredLocales]?
        public var spendingControls: Stripe.IssuingCardholderAuthorizationControls?

        public init(
            billing: Stripe.IssuingCardholderAddress,
            created: Int64,
            id: String,
            livemode: Bool,
            metadata: [String: String],
            name: String,
            requirements: Stripe.IssuingCardholderRequirements,
            status: Stripe.IssuingCardholder.Status,
            type: Stripe.IssuingCardholder.TypeValue,
            company: Stripe.IssuingCardholderCompany? = nil,
            email: String? = nil,
            individual: Stripe.IssuingCardholderIndividual? = nil,
            phoneNumber: String? = nil,
            preferredLocales: [Stripe.IssuingCardholder.PreferredLocales]? = nil,
            spendingControls: Stripe.IssuingCardholderAuthorizationControls? = nil
        ) {
            self.billing = billing
            self.created = created
            self.id = id
            self.livemode = livemode
            self.metadata = metadata
            self.name = name
            self.requirements = requirements
            self.status = status
            self.type = type
            self.company = company
            self.email = email
            self.individual = individual
            self.phoneNumber = phoneNumber
            self.preferredLocales = preferredLocales
            self.spendingControls = spendingControls
            self.object = .issuingCardholder
        }

        private init(
            billing: Stripe.IssuingCardholderAddress,
            created: Int64,
            id: String,
            livemode: Bool,
            metadata: [String: String],
            name: String,
            object: Stripe.IssuingCardholder.Object,
            requirements: Stripe.IssuingCardholderRequirements,
            status: Stripe.IssuingCardholder.Status,
            type: Stripe.IssuingCardholder.TypeValue,
            company: Stripe.IssuingCardholderCompany?,
            email: String?,
            individual: Stripe.IssuingCardholderIndividual?,
            phoneNumber: String?,
            preferredLocales: [Stripe.IssuingCardholder.PreferredLocales]?,
            spendingControls: Stripe.IssuingCardholderAuthorizationControls?
        ) {
            self.billing = billing
            self.created = created
            self.id = id
            self.livemode = livemode
            self.metadata = metadata
            self.name = name
            self.object = object
            self.requirements = requirements
            self.status = status
            self.type = type
            self.company = company
            self.email = email
            self.individual = individual
            self.phoneNumber = phoneNumber
            self.preferredLocales = preferredLocales
            self.spendingControls = spendingControls
        }
    }
}

extension Stripe.IssuingCardholder.Object {
    public var description: String { rawValue }
}

extension Stripe.IssuingCardholder.PreferredLocales {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "de": .de
            case "en": .en
            case "es": .es
            case "fr": .fr
            case "it": .it
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .de: "de"
        case .en: "en"
        case .es: "es"
        case .fr: "fr"
        case .it: "it"
        case .other(let value): value
        }
    }
}

extension Stripe.IssuingCardholder.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "blocked": .blocked
            case "inactive": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .blocked: "blocked"
        case .inactive: "inactive"
        case .other(let value): value
        }
    }
}

extension Stripe.IssuingCardholder.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "company": .company
            case "individual": .individual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .company: "company"
        case .individual: "individual"
        case .other(let value): value
        }
    }
}

extension Stripe.IssuingCardholder {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case issuingCardholder = "issuing.cardholder"
    }
}

extension Stripe.IssuingCardholder {
    public enum PreferredLocales: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case de
        case en
        case es
        case fr
        case it
        case other(String)
    }
}

extension Stripe.IssuingCardholder {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case blocked
        case inactive
        case other(String)
    }
}

extension Stripe.IssuingCardholder {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case company
        case individual
        case other(String)
    }
}
