public import Coder
public import ISO_4217
public import JSON
import JSON_ISO_4217
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TreasuryTransactionEntry: Hashable, Sendable, JSON.Coded {
        public var balanceImpact: Stripe.TreasuryTransactionsResourceBalanceImpact
        public var created: Int64
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var effectiveAt: Int64
        public var financialAccount: String
        public var flowType: Stripe.TreasuryTransactionEntry.FlowType
        public var id: String
        public var livemode: Bool
        public let object: Stripe.TreasuryTransactionEntry.Object
        public var transaction: Stripe.Expandable<Stripe.TreasuryTransaction>
        public var type: Stripe.TreasuryTransactionEntry.TypeValue
        public var flow: String?
        public var flowDetails: Stripe.Indirect<Stripe.TreasuryTransactionsResourceFlowDetails>?

        public init(
            balanceImpact: Stripe.TreasuryTransactionsResourceBalanceImpact,
            created: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            effectiveAt: Int64,
            financialAccount: String,
            flowType: Stripe.TreasuryTransactionEntry.FlowType,
            id: String,
            livemode: Bool,
            transaction: Stripe.Expandable<Stripe.TreasuryTransaction>,
            type: Stripe.TreasuryTransactionEntry.TypeValue,
            flow: String? = nil,
            flowDetails: Stripe.Indirect<Stripe.TreasuryTransactionsResourceFlowDetails>? = nil
        ) {
            self.balanceImpact = balanceImpact
            self.created = created
            self.currency = currency
            self.effectiveAt = effectiveAt
            self.financialAccount = financialAccount
            self.flowType = flowType
            self.id = id
            self.livemode = livemode
            self.transaction = transaction
            self.type = type
            self.flow = flow
            self.flowDetails = flowDetails
            self.object = .treasuryTransactionEntry
        }

        private init(
            balanceImpact: Stripe.TreasuryTransactionsResourceBalanceImpact,
            created: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            effectiveAt: Int64,
            financialAccount: String,
            flowType: Stripe.TreasuryTransactionEntry.FlowType,
            id: String,
            livemode: Bool,
            object: Stripe.TreasuryTransactionEntry.Object,
            transaction: Stripe.Expandable<Stripe.TreasuryTransaction>,
            type: Stripe.TreasuryTransactionEntry.TypeValue,
            flow: String?,
            flowDetails: Stripe.Indirect<Stripe.TreasuryTransactionsResourceFlowDetails>?
        ) {
            self.balanceImpact = balanceImpact
            self.created = created
            self.currency = currency
            self.effectiveAt = effectiveAt
            self.financialAccount = financialAccount
            self.flowType = flowType
            self.id = id
            self.livemode = livemode
            self.object = object
            self.transaction = transaction
            self.type = type
            self.flow = flow
            self.flowDetails = flowDetails
        }
    }
}

extension Stripe.TreasuryTransactionEntry.FlowType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "credit_reversal": .creditReversal
            case "debit_reversal": .debitReversal
            case "inbound_transfer": .inboundTransfer
            case "issuing_authorization": .issuingAuthorization
            case "other": .other
            case "outbound_payment": .outboundPayment
            case "outbound_transfer": .outboundTransfer
            case "received_credit": .receivedCredit
            case "received_debit": .receivedDebit
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .creditReversal: "credit_reversal"
        case .debitReversal: "debit_reversal"
        case .inboundTransfer: "inbound_transfer"
        case .issuingAuthorization: "issuing_authorization"
        case .other: "other"
        case .outboundPayment: "outbound_payment"
        case .outboundTransfer: "outbound_transfer"
        case .receivedCredit: "received_credit"
        case .receivedDebit: "received_debit"
        case .otherValue(let value): value
        }
    }
}

extension Stripe.TreasuryTransactionEntry.Object {
    public var description: String { rawValue }
}

extension Stripe.TreasuryTransactionEntry.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "credit_reversal": .creditReversal
            case "credit_reversal_posting": .creditReversalPosting
            case "debit_reversal": .debitReversal
            case "inbound_transfer": .inboundTransfer
            case "inbound_transfer_return": .inboundTransferReturn
            case "issuing_authorization_hold": .issuingAuthorizationHold
            case "issuing_authorization_release": .issuingAuthorizationRelease
            case "other": .other
            case "outbound_payment": .outboundPayment
            case "outbound_payment_cancellation": .outboundPaymentCancellation
            case "outbound_payment_failure": .outboundPaymentFailure
            case "outbound_payment_posting": .outboundPaymentPosting
            case "outbound_payment_return": .outboundPaymentReturn
            case "outbound_transfer": .outboundTransfer
            case "outbound_transfer_cancellation": .outboundTransferCancellation
            case "outbound_transfer_failure": .outboundTransferFailure
            case "outbound_transfer_posting": .outboundTransferPosting
            case "outbound_transfer_return": .outboundTransferReturn
            case "received_credit": .receivedCredit
            case "received_debit": .receivedDebit
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .creditReversal: "credit_reversal"
        case .creditReversalPosting: "credit_reversal_posting"
        case .debitReversal: "debit_reversal"
        case .inboundTransfer: "inbound_transfer"
        case .inboundTransferReturn: "inbound_transfer_return"
        case .issuingAuthorizationHold: "issuing_authorization_hold"
        case .issuingAuthorizationRelease: "issuing_authorization_release"
        case .other: "other"
        case .outboundPayment: "outbound_payment"
        case .outboundPaymentCancellation: "outbound_payment_cancellation"
        case .outboundPaymentFailure: "outbound_payment_failure"
        case .outboundPaymentPosting: "outbound_payment_posting"
        case .outboundPaymentReturn: "outbound_payment_return"
        case .outboundTransfer: "outbound_transfer"
        case .outboundTransferCancellation: "outbound_transfer_cancellation"
        case .outboundTransferFailure: "outbound_transfer_failure"
        case .outboundTransferPosting: "outbound_transfer_posting"
        case .outboundTransferReturn: "outbound_transfer_return"
        case .receivedCredit: "received_credit"
        case .receivedDebit: "received_debit"
        case .otherValue(let value): value
        }
    }
}

extension Stripe.TreasuryTransactionEntry {
    public enum FlowType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case creditReversal
        case debitReversal
        case inboundTransfer
        case issuingAuthorization
        case other
        case outboundPayment
        case outboundTransfer
        case receivedCredit
        case receivedDebit
        case otherValue(String)
    }
}

extension Stripe.TreasuryTransactionEntry {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case treasuryTransactionEntry = "treasury.transaction_entry"
    }
}

extension Stripe.TreasuryTransactionEntry {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case creditReversal
        case creditReversalPosting
        case debitReversal
        case inboundTransfer
        case inboundTransferReturn
        case issuingAuthorizationHold
        case issuingAuthorizationRelease
        case other
        case outboundPayment
        case outboundPaymentCancellation
        case outboundPaymentFailure
        case outboundPaymentPosting
        case outboundPaymentReturn
        case outboundTransfer
        case outboundTransferCancellation
        case outboundTransferFailure
        case outboundTransferPosting
        case outboundTransferReturn
        case receivedCredit
        case receivedDebit
        case otherValue(String)
    }
}
