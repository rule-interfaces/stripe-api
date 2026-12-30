public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxRegistration: Hashable, Sendable, JSON.Coded {
        public var activeFrom: Int64
        public var country: String
        public var countryOptions: Stripe.Indirect<Stripe.TaxProductRegistrationsResourceCountryOptions>
        public var created: Int64
        public var id: String
        public var livemode: Bool
        public let object: Stripe.TaxRegistration.Object
        public var status: Stripe.TaxRegistration.Status
        public var expiresAt: Int64?

        public init(
            activeFrom: Int64,
            country: String,
            countryOptions: Stripe.Indirect<Stripe.TaxProductRegistrationsResourceCountryOptions>,
            created: Int64,
            id: String,
            livemode: Bool,
            status: Stripe.TaxRegistration.Status,
            expiresAt: Int64? = nil
        ) {
            self.activeFrom = activeFrom
            self.country = country
            self.countryOptions = countryOptions
            self.created = created
            self.id = id
            self.livemode = livemode
            self.status = status
            self.expiresAt = expiresAt
            self.object = .taxRegistration
        }

        private init(
            activeFrom: Int64,
            country: String,
            countryOptions: Stripe.Indirect<Stripe.TaxProductRegistrationsResourceCountryOptions>,
            created: Int64,
            id: String,
            livemode: Bool,
            object: Stripe.TaxRegistration.Object,
            status: Stripe.TaxRegistration.Status,
            expiresAt: Int64?
        ) {
            self.activeFrom = activeFrom
            self.country = country
            self.countryOptions = countryOptions
            self.created = created
            self.id = id
            self.livemode = livemode
            self.object = object
            self.status = status
            self.expiresAt = expiresAt
        }
    }
}

extension Stripe.TaxRegistration.Object {
    public var description: String { rawValue }
}

extension Stripe.TaxRegistration.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "expired": .expired
            case "scheduled": .scheduled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .expired: "expired"
        case .scheduled: "scheduled"
        case .other(let value): value
        }
    }
}

extension Stripe.TaxRegistration {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case taxRegistration = "tax.registration"
    }
}

extension Stripe.TaxRegistration {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case expired
        case scheduled
        case other(String)
    }
}
