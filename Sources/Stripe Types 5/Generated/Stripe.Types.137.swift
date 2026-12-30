public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodDetailsInteracPresent: Hashable, Sendable, JSON.Coded {
        public var expMonth: Int64
        public var expYear: Int64
        public var brand: String?
        public var cardholderName: String?
        public var country: String?
        public var description: String?
        public var emvAuthData: String?
        public var fingerprint: String?
        public var funding: String?
        public var generatedCard: String?
        public var issuer: String?
        public var last4: String?
        public var location: String?
        public var network: String?
        public var networkTransactionId: String?
        public var preferredLocales: [String]?
        public var readMethod: Stripe.PaymentMethodDetailsInteracPresent.ReadMethod?
        public var reader: String?
        public var receipt: Stripe.PaymentMethodDetailsInteracPresentReceipt?

        public init(
            expMonth: Int64,
            expYear: Int64,
            brand: String? = nil,
            cardholderName: String? = nil,
            country: String? = nil,
            description: String? = nil,
            emvAuthData: String? = nil,
            fingerprint: String? = nil,
            funding: String? = nil,
            generatedCard: String? = nil,
            issuer: String? = nil,
            last4: String? = nil,
            location: String? = nil,
            network: String? = nil,
            networkTransactionId: String? = nil,
            preferredLocales: [String]? = nil,
            readMethod: Stripe.PaymentMethodDetailsInteracPresent.ReadMethod? = nil,
            reader: String? = nil,
            receipt: Stripe.PaymentMethodDetailsInteracPresentReceipt? = nil
        ) {
            self.expMonth = expMonth
            self.expYear = expYear
            self.brand = brand
            self.cardholderName = cardholderName
            self.country = country
            self.description = description
            self.emvAuthData = emvAuthData
            self.fingerprint = fingerprint
            self.funding = funding
            self.generatedCard = generatedCard
            self.issuer = issuer
            self.last4 = last4
            self.location = location
            self.network = network
            self.networkTransactionId = networkTransactionId
            self.preferredLocales = preferredLocales
            self.readMethod = readMethod
            self.reader = reader
            self.receipt = receipt
        }
    }
}

extension Stripe.PaymentMethodDetailsInteracPresent.ReadMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contact_emv": .contactEmv
            case "contactless_emv": .contactlessEmv
            case "contactless_magstripe_mode": .contactlessMagstripeMode
            case "magnetic_stripe_fallback": .magneticStripeFallback
            case "magnetic_stripe_track2": .magneticStripeTrack2
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contactEmv: "contact_emv"
        case .contactlessEmv: "contactless_emv"
        case .contactlessMagstripeMode: "contactless_magstripe_mode"
        case .magneticStripeFallback: "magnetic_stripe_fallback"
        case .magneticStripeTrack2: "magnetic_stripe_track2"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentMethodDetailsInteracPresent {
    public enum ReadMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contactEmv
        case contactlessEmv
        case contactlessMagstripeMode
        case magneticStripeFallback
        case magneticStripeTrack2
        case other(String)
    }
}
