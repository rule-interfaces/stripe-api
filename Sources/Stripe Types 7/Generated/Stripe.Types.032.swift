public import Coder
public import ISO_4217
public import JSON
import JSON_ISO_4217
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_6

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuingTransaction: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var card: Stripe.Expandable<Stripe.IssuingCard>
        public var created: Int64
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var id: String
        public var livemode: Bool
        public var merchantAmount: Int64
        public var merchantCurrency: Coder::Coder.Text<ISO.`4217`.Code>
        public var merchantData: Stripe.IssuingAuthorizationMerchantData
        public var metadata: [String: String]
        public let object: Stripe.IssuingTransaction.Object
        public var type: Stripe.IssuingTransaction.TypeValue
        public var amountDetails: Stripe.IssuingTransactionAmountDetails?
        public var authorization: Stripe.Expandable<Stripe.IssuingAuthorization>?
        public var balanceTransaction: Stripe.Expandable<Stripe.BalanceTransaction>?
        public var cardholder: Stripe.Expandable<Stripe.IssuingCardholder>?
        public var dispute: Stripe.Expandable<Stripe.IssuingDispute>?
        public var networkData: Stripe.IssuingTransactionNetworkData?
        public var purchaseDetails: Stripe.IssuingTransactionPurchaseDetails?
        public var token: Stripe.Expandable<Stripe.IssuingToken>?
        public var treasury: Stripe.IssuingTransactionTreasury?
        public var wallet: Stripe.IssuingTransaction.Wallet?

        @inline(never)
        public init(
            amount: Int64,
            card: Stripe.Expandable<Stripe.IssuingCard>,
            created: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            id: String,
            livemode: Bool,
            merchantAmount: Int64,
            merchantCurrency: Coder::Coder.Text<ISO.`4217`.Code>,
            merchantData: Stripe.IssuingAuthorizationMerchantData,
            metadata: [String: String],
            type: Stripe.IssuingTransaction.TypeValue,
            amountDetails: Stripe.IssuingTransactionAmountDetails? = nil,
            authorization: Stripe.Expandable<Stripe.IssuingAuthorization>? = nil,
            balanceTransaction: Stripe.Expandable<Stripe.BalanceTransaction>? = nil,
            cardholder: Stripe.Expandable<Stripe.IssuingCardholder>? = nil,
            dispute: Stripe.Expandable<Stripe.IssuingDispute>? = nil,
            networkData: Stripe.IssuingTransactionNetworkData? = nil,
            purchaseDetails: Stripe.IssuingTransactionPurchaseDetails? = nil,
            token: Stripe.Expandable<Stripe.IssuingToken>? = nil,
            treasury: Stripe.IssuingTransactionTreasury? = nil,
            wallet: Stripe.IssuingTransaction.Wallet? = nil
        ) {
            self.amount = amount
            self.card = card
            self.created = created
            self.currency = currency
            self.id = id
            self.livemode = livemode
            self.merchantAmount = merchantAmount
            self.merchantCurrency = merchantCurrency
            self.merchantData = merchantData
            self.metadata = metadata
            self.type = type
            self.amountDetails = amountDetails
            self.authorization = authorization
            self.balanceTransaction = balanceTransaction
            self.cardholder = cardholder
            self.dispute = dispute
            self.networkData = networkData
            self.purchaseDetails = purchaseDetails
            self.token = token
            self.treasury = treasury
            self.wallet = wallet
            self.object = .issuingTransaction
        }

        private init(
            amount: Int64,
            card: Stripe.Expandable<Stripe.IssuingCard>,
            created: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            id: String,
            livemode: Bool,
            merchantAmount: Int64,
            merchantCurrency: Coder::Coder.Text<ISO.`4217`.Code>,
            merchantData: Stripe.IssuingAuthorizationMerchantData,
            metadata: [String: String],
            object: Stripe.IssuingTransaction.Object,
            type: Stripe.IssuingTransaction.TypeValue,
            amountDetails: Stripe.IssuingTransactionAmountDetails?,
            authorization: Stripe.Expandable<Stripe.IssuingAuthorization>?,
            balanceTransaction: Stripe.Expandable<Stripe.BalanceTransaction>?,
            cardholder: Stripe.Expandable<Stripe.IssuingCardholder>?,
            dispute: Stripe.Expandable<Stripe.IssuingDispute>?,
            networkData: Stripe.IssuingTransactionNetworkData?,
            purchaseDetails: Stripe.IssuingTransactionPurchaseDetails?,
            token: Stripe.Expandable<Stripe.IssuingToken>?,
            treasury: Stripe.IssuingTransactionTreasury?,
            wallet: Stripe.IssuingTransaction.Wallet?
        ) {
            self.amount = amount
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
            self.type = type
            self.amountDetails = amountDetails
            self.authorization = authorization
            self.balanceTransaction = balanceTransaction
            self.cardholder = cardholder
            self.dispute = dispute
            self.networkData = networkData
            self.purchaseDetails = purchaseDetails
            self.token = token
            self.treasury = treasury
            self.wallet = wallet
        }
    }
}

extension Stripe.IssuingTransaction.Object {
    public var description: String { rawValue }
}

extension Stripe.IssuingTransaction.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "capture": .capture
            case "refund": .refund
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .capture: "capture"
        case .refund: "refund"
        case .other(let value): value
        }
    }
}

extension Stripe.IssuingTransaction.Wallet {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "apple_pay": .applePay
            case "google_pay": .googlePay
            case "samsung_pay": .samsungPay
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .applePay: "apple_pay"
        case .googlePay: "google_pay"
        case .samsungPay: "samsung_pay"
        case .other(let value): value
        }
    }
}

extension Stripe.IssuingTransaction {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case issuingTransaction = "issuing.transaction"
    }
}

extension Stripe.IssuingTransaction {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case capture
        case refund
        case other(String)
    }
}

extension Stripe.IssuingTransaction {
    public enum Wallet: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case applePay
        case googlePay
        case samsungPay
        case other(String)
    }
}
