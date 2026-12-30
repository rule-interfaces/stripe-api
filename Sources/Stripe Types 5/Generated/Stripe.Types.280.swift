public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodDetailsLinkFundingSourceCard: Hashable, Sendable, JSON.Coded {
        public var expMonth: Int64
        public var expYear: Int64
        public var amountAuthorized: Int64?
        public var authorizationCode: String?
        public var brand: String?
        public var checks: Stripe.PaymentMethodDetailsCardChecks?
        public var country: String?
        public var electronicCommerceIndicator: String?
        public var fingerprint: String?
        public var funding: String?
        public var last4: String?
        public var network: String?
        public var networkToken: Stripe.PaymentMethodDetailsCardNetworkToken?
        public var networkTransactionId: String?
        public var regulatedStatus: Stripe.PaymentMethodDetailsLinkFundingSourceCard.RegulatedStatus?
        public var threeDSecure: Stripe.ThreeDSecureDetailsCharge?
        public var transactionLinkId: String?

        public init(
            expMonth: Int64,
            expYear: Int64,
            amountAuthorized: Int64? = nil,
            authorizationCode: String? = nil,
            brand: String? = nil,
            checks: Stripe.PaymentMethodDetailsCardChecks? = nil,
            country: String? = nil,
            electronicCommerceIndicator: String? = nil,
            fingerprint: String? = nil,
            funding: String? = nil,
            last4: String? = nil,
            network: String? = nil,
            networkToken: Stripe.PaymentMethodDetailsCardNetworkToken? = nil,
            networkTransactionId: String? = nil,
            regulatedStatus: Stripe.PaymentMethodDetailsLinkFundingSourceCard.RegulatedStatus? = nil,
            threeDSecure: Stripe.ThreeDSecureDetailsCharge? = nil,
            transactionLinkId: String? = nil
        ) {
            self.expMonth = expMonth
            self.expYear = expYear
            self.amountAuthorized = amountAuthorized
            self.authorizationCode = authorizationCode
            self.brand = brand
            self.checks = checks
            self.country = country
            self.electronicCommerceIndicator = electronicCommerceIndicator
            self.fingerprint = fingerprint
            self.funding = funding
            self.last4 = last4
            self.network = network
            self.networkToken = networkToken
            self.networkTransactionId = networkTransactionId
            self.regulatedStatus = regulatedStatus
            self.threeDSecure = threeDSecure
            self.transactionLinkId = transactionLinkId
        }
    }
}

extension Stripe.PaymentMethodDetailsLinkFundingSourceCard.RegulatedStatus {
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

extension Stripe.PaymentMethodDetailsLinkFundingSourceCard {
    public enum RegulatedStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case regulated
        case unregulated
        case other(String)
    }
}
