public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConfirmationTokenPaymentMethodPreviewCard: Hashable, Sendable, JSON.Coded {
        public var brand: String
        public var expMonth: Int64
        public var expYear: Int64
        public var funding: String
        public var last4: String
        public var checks: Stripe.PaymentMethodCardChecks?
        public var country: String?
        public var displayBrand: String?
        public var fingerprint: String?
        public var generatedFrom: Stripe.PaymentMethodCardGeneratedCard?
        public var networks: Stripe.Networks?
        public var regulatedStatus: Stripe.ConfirmationTokenPaymentMethodPreviewCard.RegulatedStatus?
        public var threeDSecureUsage: Stripe.ThreeDSecureUsage?
        public var wallet: Stripe.ConfirmationTokenPaymentMethodPreviewCardWallet?

        @inline(never)
        public init(
            brand: String,
            expMonth: Int64,
            expYear: Int64,
            funding: String,
            last4: String,
            checks: Stripe.PaymentMethodCardChecks? = nil,
            country: String? = nil,
            displayBrand: String? = nil,
            fingerprint: String? = nil,
            generatedFrom: Stripe.PaymentMethodCardGeneratedCard? = nil,
            networks: Stripe.Networks? = nil,
            regulatedStatus: Stripe.ConfirmationTokenPaymentMethodPreviewCard.RegulatedStatus? = nil,
            threeDSecureUsage: Stripe.ThreeDSecureUsage? = nil,
            wallet: Stripe.ConfirmationTokenPaymentMethodPreviewCardWallet? = nil
        ) {
            self.brand = brand
            self.expMonth = expMonth
            self.expYear = expYear
            self.funding = funding
            self.last4 = last4
            self.checks = checks
            self.country = country
            self.displayBrand = displayBrand
            self.fingerprint = fingerprint
            self.generatedFrom = generatedFrom
            self.networks = networks
            self.regulatedStatus = regulatedStatus
            self.threeDSecureUsage = threeDSecureUsage
            self.wallet = wallet
        }
    }
}

extension Stripe.ConfirmationTokenPaymentMethodPreviewCard.RegulatedStatus {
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

extension Stripe.ConfirmationTokenPaymentMethodPreviewCard {
    public enum RegulatedStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case regulated
        case unregulated
        case other(String)
    }
}
