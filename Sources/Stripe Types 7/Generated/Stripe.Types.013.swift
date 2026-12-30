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
    public struct Dispute: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var balanceTransactions: [Stripe.BalanceTransaction]
        public var charge: Stripe.Expandable<Stripe.Charge>
        public var created: Int64
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var enhancedEligibilityTypes: [Stripe.Dispute.EnhancedEligibilityTypes]
        public var evidence: Stripe.DisputeEvidence
        public var evidenceDetails: Stripe.DisputeEvidenceDetails
        public var id: String
        public var isChargeRefundable: Bool
        public var livemode: Bool
        public var metadata: [String: String]
        public let object: Stripe.Dispute.Object
        public var reason: String
        public var status: Stripe.Dispute.Status
        public var intendedSubmissionMethod: Stripe.Dispute.IntendedSubmissionMethod?
        public var paymentIntent: Stripe.Expandable<Stripe.PaymentIntent>?
        public var paymentMethodDetails: Stripe.DisputePaymentMethodDetails?

        @inline(never)
        public init(
            amount: Int64,
            balanceTransactions: [Stripe.BalanceTransaction],
            charge: Stripe.Expandable<Stripe.Charge>,
            created: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            enhancedEligibilityTypes: [Stripe.Dispute.EnhancedEligibilityTypes],
            evidence: Stripe.DisputeEvidence,
            evidenceDetails: Stripe.DisputeEvidenceDetails,
            id: String,
            isChargeRefundable: Bool,
            livemode: Bool,
            metadata: [String: String],
            reason: String,
            status: Stripe.Dispute.Status,
            intendedSubmissionMethod: Stripe.Dispute.IntendedSubmissionMethod? = nil,
            paymentIntent: Stripe.Expandable<Stripe.PaymentIntent>? = nil,
            paymentMethodDetails: Stripe.DisputePaymentMethodDetails? = nil
        ) {
            self.amount = amount
            self.balanceTransactions = balanceTransactions
            self.charge = charge
            self.created = created
            self.currency = currency
            self.enhancedEligibilityTypes = enhancedEligibilityTypes
            self.evidence = evidence
            self.evidenceDetails = evidenceDetails
            self.id = id
            self.isChargeRefundable = isChargeRefundable
            self.livemode = livemode
            self.metadata = metadata
            self.reason = reason
            self.status = status
            self.intendedSubmissionMethod = intendedSubmissionMethod
            self.paymentIntent = paymentIntent
            self.paymentMethodDetails = paymentMethodDetails
            self.object = .dispute
        }

        private init(
            amount: Int64,
            balanceTransactions: [Stripe.BalanceTransaction],
            charge: Stripe.Expandable<Stripe.Charge>,
            created: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            enhancedEligibilityTypes: [Stripe.Dispute.EnhancedEligibilityTypes],
            evidence: Stripe.DisputeEvidence,
            evidenceDetails: Stripe.DisputeEvidenceDetails,
            id: String,
            isChargeRefundable: Bool,
            livemode: Bool,
            metadata: [String: String],
            object: Stripe.Dispute.Object,
            reason: String,
            status: Stripe.Dispute.Status,
            intendedSubmissionMethod: Stripe.Dispute.IntendedSubmissionMethod?,
            paymentIntent: Stripe.Expandable<Stripe.PaymentIntent>?,
            paymentMethodDetails: Stripe.DisputePaymentMethodDetails?
        ) {
            self.amount = amount
            self.balanceTransactions = balanceTransactions
            self.charge = charge
            self.created = created
            self.currency = currency
            self.enhancedEligibilityTypes = enhancedEligibilityTypes
            self.evidence = evidence
            self.evidenceDetails = evidenceDetails
            self.id = id
            self.isChargeRefundable = isChargeRefundable
            self.livemode = livemode
            self.metadata = metadata
            self.object = object
            self.reason = reason
            self.status = status
            self.intendedSubmissionMethod = intendedSubmissionMethod
            self.paymentIntent = paymentIntent
            self.paymentMethodDetails = paymentMethodDetails
        }
    }
}

extension Stripe.Dispute.EnhancedEligibilityTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "mastercard_compliance": .mastercardCompliance
            case "visa_compelling_evidence_3": .visaCompellingEvidence3
            case "visa_compliance": .visaCompliance
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mastercardCompliance: "mastercard_compliance"
        case .visaCompellingEvidence3: "visa_compelling_evidence_3"
        case .visaCompliance: "visa_compliance"
        case .other(let value): value
        }
    }
}

extension Stripe.Dispute.IntendedSubmissionMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "manual": .manual
            case "prefer_manual": .preferManual
            case "prefer_smart_disputes": .preferSmartDisputes
            case "smart_disputes": .smartDisputes
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .manual: "manual"
        case .preferManual: "prefer_manual"
        case .preferSmartDisputes: "prefer_smart_disputes"
        case .smartDisputes: "smart_disputes"
        case .other(let value): value
        }
    }
}

extension Stripe.Dispute.Object {
    public var description: String { rawValue }
}

extension Stripe.Dispute.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "appeal_needs_response": .appealNeedsResponse
            case "appeal_under_review": .appealUnderReview
            case "lost": .lost
            case "needs_response": .needsResponse
            case "prevented": .prevented
            case "under_review": .underReview
            case "warning_closed": .warningClosed
            case "warning_needs_response": .warningNeedsResponse
            case "warning_under_review": .warningUnderReview
            case "won": .won
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .appealNeedsResponse: "appeal_needs_response"
        case .appealUnderReview: "appeal_under_review"
        case .lost: "lost"
        case .needsResponse: "needs_response"
        case .prevented: "prevented"
        case .underReview: "under_review"
        case .warningClosed: "warning_closed"
        case .warningNeedsResponse: "warning_needs_response"
        case .warningUnderReview: "warning_under_review"
        case .won: "won"
        case .other(let value): value
        }
    }
}

extension Stripe.Dispute {
    public enum EnhancedEligibilityTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mastercardCompliance
        case visaCompellingEvidence3
        case visaCompliance
        case other(String)
    }
}

extension Stripe.Dispute {
    public enum IntendedSubmissionMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case manual
        case preferManual
        case preferSmartDisputes
        case smartDisputes
        case other(String)
    }
}

extension Stripe.Dispute {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dispute
    }
}

extension Stripe.Dispute {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case appealNeedsResponse
        case appealUnderReview
        case lost
        case needsResponse
        case prevented
        case underReview
        case warningClosed
        case warningNeedsResponse
        case warningUnderReview
        case won
        case other(String)
    }
}
