public import Coder
public import ISO_4217
public import JSON
import JSON_ISO_4217
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuingDispute: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var created: Int64
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var evidence: Stripe.IssuingDisputeEvidence
        public var id: String
        public var livemode: Bool
        public var metadata: [String: String]
        public let object: Stripe.IssuingDispute.Object
        public var status: Stripe.IssuingDispute.Status
        public var transaction: Stripe.Expandable<Stripe.IssuingTransaction>
        public var balanceTransactions: [Stripe.BalanceTransaction]?
        public var lossReason: Stripe.IssuingDispute.LossReason?
        public var treasury: Stripe.IssuingDisputeTreasury?

        @inline(never)
        public init(
            amount: Int64,
            created: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            evidence: Stripe.IssuingDisputeEvidence,
            id: String,
            livemode: Bool,
            metadata: [String: String],
            status: Stripe.IssuingDispute.Status,
            transaction: Stripe.Expandable<Stripe.IssuingTransaction>,
            balanceTransactions: [Stripe.BalanceTransaction]? = nil,
            lossReason: Stripe.IssuingDispute.LossReason? = nil,
            treasury: Stripe.IssuingDisputeTreasury? = nil
        ) {
            self.amount = amount
            self.created = created
            self.currency = currency
            self.evidence = evidence
            self.id = id
            self.livemode = livemode
            self.metadata = metadata
            self.status = status
            self.transaction = transaction
            self.balanceTransactions = balanceTransactions
            self.lossReason = lossReason
            self.treasury = treasury
            self.object = .issuingDispute
        }

        private init(
            amount: Int64,
            created: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            evidence: Stripe.IssuingDisputeEvidence,
            id: String,
            livemode: Bool,
            metadata: [String: String],
            object: Stripe.IssuingDispute.Object,
            status: Stripe.IssuingDispute.Status,
            transaction: Stripe.Expandable<Stripe.IssuingTransaction>,
            balanceTransactions: [Stripe.BalanceTransaction]?,
            lossReason: Stripe.IssuingDispute.LossReason?,
            treasury: Stripe.IssuingDisputeTreasury?
        ) {
            self.amount = amount
            self.created = created
            self.currency = currency
            self.evidence = evidence
            self.id = id
            self.livemode = livemode
            self.metadata = metadata
            self.object = object
            self.status = status
            self.transaction = transaction
            self.balanceTransactions = balanceTransactions
            self.lossReason = lossReason
            self.treasury = treasury
        }
    }
}

extension Stripe.IssuingDispute.LossReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cardholder_authentication_issuer_liability": .cardholderAuthenticationIssuerLiability
            case "eci5_token_transaction_with_tavv": .eci5TokenTransactionWithTavv
            case "excess_disputes_in_timeframe": .excessDisputesInTimeframe
            case "has_not_met_the_minimum_dispute_amount_requirements": .hasNotMetTheMinimumDisputeAmountRequirements
            case "invalid_duplicate_dispute": .invalidDuplicateDispute
            case "invalid_incorrect_amount_dispute": .invalidIncorrectAmountDispute
            case "invalid_no_authorization": .invalidNoAuthorization
            case "invalid_use_of_disputes": .invalidUseOfDisputes
            case "merchandise_delivered_or_shipped": .merchandiseDeliveredOrShipped
            case "merchandise_or_service_as_described": .merchandiseOrServiceAsDescribed
            case "not_cancelled": .notCancelled
            case "other": .other
            case "refund_issued": .refundIssued
            case "submitted_beyond_allowable_time_limit": .submittedBeyondAllowableTimeLimit
            case "transaction_3ds_required": .transaction3DsRequired
            case "transaction_approved_after_prior_fraud_dispute": .transactionApprovedAfterPriorFraudDispute
            case "transaction_authorized": .transactionAuthorized
            case "transaction_electronically_read": .transactionElectronicallyRead
            case "transaction_qualifies_for_visa_easy_payment_service": .transactionQualifiesForVisaEasyPaymentService
            case "transaction_unattended": .transactionUnattended
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cardholderAuthenticationIssuerLiability: "cardholder_authentication_issuer_liability"
        case .eci5TokenTransactionWithTavv: "eci5_token_transaction_with_tavv"
        case .excessDisputesInTimeframe: "excess_disputes_in_timeframe"
        case .hasNotMetTheMinimumDisputeAmountRequirements: "has_not_met_the_minimum_dispute_amount_requirements"
        case .invalidDuplicateDispute: "invalid_duplicate_dispute"
        case .invalidIncorrectAmountDispute: "invalid_incorrect_amount_dispute"
        case .invalidNoAuthorization: "invalid_no_authorization"
        case .invalidUseOfDisputes: "invalid_use_of_disputes"
        case .merchandiseDeliveredOrShipped: "merchandise_delivered_or_shipped"
        case .merchandiseOrServiceAsDescribed: "merchandise_or_service_as_described"
        case .notCancelled: "not_cancelled"
        case .other: "other"
        case .refundIssued: "refund_issued"
        case .submittedBeyondAllowableTimeLimit: "submitted_beyond_allowable_time_limit"
        case .transaction3DsRequired: "transaction_3ds_required"
        case .transactionApprovedAfterPriorFraudDispute: "transaction_approved_after_prior_fraud_dispute"
        case .transactionAuthorized: "transaction_authorized"
        case .transactionElectronicallyRead: "transaction_electronically_read"
        case .transactionQualifiesForVisaEasyPaymentService: "transaction_qualifies_for_visa_easy_payment_service"
        case .transactionUnattended: "transaction_unattended"
        case .otherValue(let value): value
        }
    }
}

extension Stripe.IssuingDispute.Object {
    public var description: String { rawValue }
}

extension Stripe.IssuingDispute.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "expired": .expired
            case "lost": .lost
            case "submitted": .submitted
            case "unsubmitted": .unsubmitted
            case "won": .won
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .expired: "expired"
        case .lost: "lost"
        case .submitted: "submitted"
        case .unsubmitted: "unsubmitted"
        case .won: "won"
        case .other(let value): value
        }
    }
}

extension Stripe.IssuingDispute {
    public enum LossReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cardholderAuthenticationIssuerLiability
        case eci5TokenTransactionWithTavv
        case excessDisputesInTimeframe
        case hasNotMetTheMinimumDisputeAmountRequirements
        case invalidDuplicateDispute
        case invalidIncorrectAmountDispute
        case invalidNoAuthorization
        case invalidUseOfDisputes
        case merchandiseDeliveredOrShipped
        case merchandiseOrServiceAsDescribed
        case notCancelled
        case other
        case refundIssued
        case submittedBeyondAllowableTimeLimit
        case transaction3DsRequired
        case transactionApprovedAfterPriorFraudDispute
        case transactionAuthorized
        case transactionElectronicallyRead
        case transactionQualifiesForVisaEasyPaymentService
        case transactionUnattended
        case otherValue(String)
    }
}

extension Stripe.IssuingDispute {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case issuingDispute = "issuing.dispute"
    }
}

extension Stripe.IssuingDispute {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case expired
        case lost
        case submitted
        case unsubmitted
        case won
        case other(String)
    }
}
