public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetupAttemptPaymentMethodDetailsCard: Hashable, Sendable, JSON.Coded {
        public var brand: String?
        public var checks: Stripe.SetupAttemptPaymentMethodDetailsCardChecks?
        public var country: String?
        public var expMonth: Int64?
        public var expYear: Int64?
        public var fingerprint: String?
        public var funding: String?
        public var last4: String?
        public var network: String?
        public var threeDSecure: Stripe.ThreeDSecureDetails?
        public var wallet: Stripe.SetupAttemptPaymentMethodDetailsCardWallet?

        public init(
            brand: String? = nil,
            checks: Stripe.SetupAttemptPaymentMethodDetailsCardChecks? = nil,
            country: String? = nil,
            expMonth: Int64? = nil,
            expYear: Int64? = nil,
            fingerprint: String? = nil,
            funding: String? = nil,
            last4: String? = nil,
            network: String? = nil,
            threeDSecure: Stripe.ThreeDSecureDetails? = nil,
            wallet: Stripe.SetupAttemptPaymentMethodDetailsCardWallet? = nil
        ) {
            self.brand = brand
            self.checks = checks
            self.country = country
            self.expMonth = expMonth
            self.expYear = expYear
            self.fingerprint = fingerprint
            self.funding = funding
            self.last4 = last4
            self.network = network
            self.threeDSecure = threeDSecure
            self.wallet = wallet
        }
    }
}
