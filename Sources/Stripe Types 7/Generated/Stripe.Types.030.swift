public import Coder
public import ISO_4217
public import JSON
import JSON_ISO_4217
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_4
public import Stripe_Types_5
public import Stripe_Types_6

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuingAuthorization: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var approved: Bool
        public var authorizationMethod: Stripe.IssuingAuthorization.AuthorizationMethod
        public var balanceTransactions: [Stripe.BalanceTransaction]
        public var card: Stripe.IssuingCard
        public var created: Int64
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var id: String
        public var livemode: Bool
        public var merchantAmount: Int64
        public var merchantCurrency: Coder::Coder.Text<ISO.`4217`.Code>
        public var merchantData: Stripe.IssuingAuthorizationMerchantData
        public var metadata: [String: String]
        public let object: Stripe.IssuingAuthorization.Object
        public var requestHistory: [Stripe.IssuingAuthorizationRequest]
        public var status: Stripe.IssuingAuthorization.Status
        public var transactions: [Stripe.IssuingTransaction]
        public var verificationData: Stripe.IssuingAuthorizationVerificationData
        public var amountDetails: Stripe.IssuingAuthorizationAmountDetails?
        public var cardPresence: Stripe.IssuingAuthorization.CardPresence?
        public var cardholder: Stripe.Expandable<Stripe.IssuingCardholder>?
        public var fleet: Stripe.IssuingAuthorizationFleetData?
        public var fraudChallenges: [Stripe.IssuingAuthorizationFraudChallenge]?
        public var fuel: Stripe.IssuingAuthorizationFuelData?
        public var networkData: Stripe.IssuingAuthorizationNetworkData?
        public var pendingRequest: Stripe.IssuingAuthorizationPendingRequest?
        public var token: Stripe.Expandable<Stripe.IssuingToken>?
        public var treasury: Stripe.IssuingAuthorizationTreasury?
        public var verifiedByFraudChallenge: Bool?
        public var wallet: String?

        @inline(never)
        public init(
            amount: Int64,
            approved: Bool,
            authorizationMethod: Stripe.IssuingAuthorization.AuthorizationMethod,
            balanceTransactions: [Stripe.BalanceTransaction],
            card: Stripe.IssuingCard,
            created: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            id: String,
            livemode: Bool,
            merchantAmount: Int64,
            merchantCurrency: Coder::Coder.Text<ISO.`4217`.Code>,
            merchantData: Stripe.IssuingAuthorizationMerchantData,
            metadata: [String: String],
            requestHistory: [Stripe.IssuingAuthorizationRequest],
            status: Stripe.IssuingAuthorization.Status,
            transactions: [Stripe.IssuingTransaction],
            verificationData: Stripe.IssuingAuthorizationVerificationData,
            amountDetails: Stripe.IssuingAuthorizationAmountDetails? = nil,
            cardPresence: Stripe.IssuingAuthorization.CardPresence? = nil,
            cardholder: Stripe.Expandable<Stripe.IssuingCardholder>? = nil,
            fleet: Stripe.IssuingAuthorizationFleetData? = nil,
            fraudChallenges: [Stripe.IssuingAuthorizationFraudChallenge]? = nil,
            fuel: Stripe.IssuingAuthorizationFuelData? = nil,
            networkData: Stripe.IssuingAuthorizationNetworkData? = nil,
            pendingRequest: Stripe.IssuingAuthorizationPendingRequest? = nil,
            token: Stripe.Expandable<Stripe.IssuingToken>? = nil,
            treasury: Stripe.IssuingAuthorizationTreasury? = nil,
            verifiedByFraudChallenge: Bool? = nil,
            wallet: String? = nil
        ) {
            self.amount = amount
            self.approved = approved
            self.authorizationMethod = authorizationMethod
            self.balanceTransactions = balanceTransactions
            self.card = card
            self.created = created
            self.currency = currency
            self.id = id
            self.livemode = livemode
            self.merchantAmount = merchantAmount
            self.merchantCurrency = merchantCurrency
            self.merchantData = merchantData
            self.metadata = metadata
            self.requestHistory = requestHistory
            self.status = status
            self.transactions = transactions
            self.verificationData = verificationData
            self.amountDetails = amountDetails
            self.cardPresence = cardPresence
            self.cardholder = cardholder
            self.fleet = fleet
            self.fraudChallenges = fraudChallenges
            self.fuel = fuel
            self.networkData = networkData
            self.pendingRequest = pendingRequest
            self.token = token
            self.treasury = treasury
            self.verifiedByFraudChallenge = verifiedByFraudChallenge
            self.wallet = wallet
            self.object = .issuingAuthorization
        }

        private init(
            amount: Int64,
            approved: Bool,
            authorizationMethod: Stripe.IssuingAuthorization.AuthorizationMethod,
            balanceTransactions: [Stripe.BalanceTransaction],
            card: Stripe.IssuingCard,
            created: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            id: String,
            livemode: Bool,
            merchantAmount: Int64,
            merchantCurrency: Coder::Coder.Text<ISO.`4217`.Code>,
            merchantData: Stripe.IssuingAuthorizationMerchantData,
            metadata: [String: String],
            object: Stripe.IssuingAuthorization.Object,
            requestHistory: [Stripe.IssuingAuthorizationRequest],
            status: Stripe.IssuingAuthorization.Status,
            transactions: [Stripe.IssuingTransaction],
            verificationData: Stripe.IssuingAuthorizationVerificationData,
            amountDetails: Stripe.IssuingAuthorizationAmountDetails?,
            cardPresence: Stripe.IssuingAuthorization.CardPresence?,
            cardholder: Stripe.Expandable<Stripe.IssuingCardholder>?,
            fleet: Stripe.IssuingAuthorizationFleetData?,
            fraudChallenges: [Stripe.IssuingAuthorizationFraudChallenge]?,
            fuel: Stripe.IssuingAuthorizationFuelData?,
            networkData: Stripe.IssuingAuthorizationNetworkData?,
            pendingRequest: Stripe.IssuingAuthorizationPendingRequest?,
            token: Stripe.Expandable<Stripe.IssuingToken>?,
            treasury: Stripe.IssuingAuthorizationTreasury?,
            verifiedByFraudChallenge: Bool?,
            wallet: String?
        ) {
            self.amount = amount
            self.approved = approved
            self.authorizationMethod = authorizationMethod
            self.balanceTransactions = balanceTransactions
            self.card = card
            self.created = created
            self.currency = currency
            self.id = id
            self.livemode = livemode
            self.merchantAmount = merchantAmount
            self.merchantCurrency = merchantCurrency
            self.merchantData = merchantData
            self.metadata = metadata
            self.object = object
            self.requestHistory = requestHistory
            self.status = status
            self.transactions = transactions
            self.verificationData = verificationData
            self.amountDetails = amountDetails
            self.cardPresence = cardPresence
            self.cardholder = cardholder
            self.fleet = fleet
            self.fraudChallenges = fraudChallenges
            self.fuel = fuel
            self.networkData = networkData
            self.pendingRequest = pendingRequest
            self.token = token
            self.treasury = treasury
            self.verifiedByFraudChallenge = verifiedByFraudChallenge
            self.wallet = wallet
        }
    }
}

extension Stripe.IssuingAuthorization.AuthorizationMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "chip": .chip
            case "contactless": .contactless
            case "keyed_in": .keyedIn
            case "online": .online
            case "swipe": .swipe
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .chip: "chip"
        case .contactless: "contactless"
        case .keyedIn: "keyed_in"
        case .online: "online"
        case .swipe: "swipe"
        case .other(let value): value
        }
    }
}

extension Stripe.IssuingAuthorization.CardPresence {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "not_present": .notPresent
            case "present": .present
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .notPresent: "not_present"
        case .present: "present"
        case .other(let value): value
        }
    }
}

extension Stripe.IssuingAuthorization.Object {
    public var description: String { rawValue }
}

extension Stripe.IssuingAuthorization.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "closed": .closed
            case "expired": .expired
            case "pending": .pending
            case "reversed": .reversed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .closed: "closed"
        case .expired: "expired"
        case .pending: "pending"
        case .reversed: "reversed"
        case .other(let value): value
        }
    }
}

extension Stripe.IssuingAuthorization {
    public enum AuthorizationMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case chip
        case contactless
        case keyedIn
        case online
        case swipe
        case other(String)
    }
}

extension Stripe.IssuingAuthorization {
    public enum CardPresence: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notPresent
        case present
        case other(String)
    }
}

extension Stripe.IssuingAuthorization {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case issuingAuthorization = "issuing.authorization"
    }
}

extension Stripe.IssuingAuthorization {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case closed
        case expired
        case pending
        case reversed
        case other(String)
    }
}
