public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodCardPresent: Hashable, Sendable, JSON.Coded {
        public var expMonth: Int64
        public var expYear: Int64
        public var brand: String?
        public var brandProduct: String?
        public var cardholderName: String?
        public var country: String?
        public var description: String?
        public var fingerprint: String?
        public var funding: String?
        public var issuer: String?
        public var last4: String?
        public var networks: Stripe.PaymentMethodCardPresentNetworks?
        public var offline: Stripe.PaymentMethodDetailsCardPresentOffline?
        public var preferredLocales: [String]?
        public var readMethod: Stripe.PaymentMethodCardPresent.ReadMethod?
        public var wallet: Stripe.PaymentFlowsPrivatePaymentMethodsCardPresentCommonWallet?

        public init(
            expMonth: Int64,
            expYear: Int64,
            brand: String? = nil,
            brandProduct: String? = nil,
            cardholderName: String? = nil,
            country: String? = nil,
            description: String? = nil,
            fingerprint: String? = nil,
            funding: String? = nil,
            issuer: String? = nil,
            last4: String? = nil,
            networks: Stripe.PaymentMethodCardPresentNetworks? = nil,
            offline: Stripe.PaymentMethodDetailsCardPresentOffline? = nil,
            preferredLocales: [String]? = nil,
            readMethod: Stripe.PaymentMethodCardPresent.ReadMethod? = nil,
            wallet: Stripe.PaymentFlowsPrivatePaymentMethodsCardPresentCommonWallet? = nil
        ) {
            self.expMonth = expMonth
            self.expYear = expYear
            self.brand = brand
            self.brandProduct = brandProduct
            self.cardholderName = cardholderName
            self.country = country
            self.description = description
            self.fingerprint = fingerprint
            self.funding = funding
            self.issuer = issuer
            self.last4 = last4
            self.networks = networks
            self.offline = offline
            self.preferredLocales = preferredLocales
            self.readMethod = readMethod
            self.wallet = wallet
        }
    }
}

extension Stripe.PaymentMethodCardPresent.ReadMethod {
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

extension Stripe.PaymentMethodCardPresent {
    public enum ReadMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contactEmv
        case contactlessEmv
        case contactlessMagstripeMode
        case magneticStripeFallback
        case magneticStripeTrack2
        case other(String)
    }
}
