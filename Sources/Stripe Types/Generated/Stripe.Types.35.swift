public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_7

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TreasuryTransactionsResourceFlowDetails: Hashable, Sendable, JSON.Coded {
        public var type: Stripe.TreasuryTransactionsResourceFlowDetails.TypeValue
        public var creditReversal: Stripe.TreasuryCreditReversal?
        public var debitReversal: Stripe.TreasuryDebitReversal?
        public var inboundTransfer: Stripe.TreasuryInboundTransfer?
        public var issuingAuthorization: Stripe.Indirect<Stripe.IssuingAuthorization>?
        public var outboundPayment: Stripe.TreasuryOutboundPayment?
        public var outboundTransfer: Stripe.TreasuryOutboundTransfer?
        public var receivedCredit: Stripe.TreasuryReceivedCredit?
        public var receivedDebit: Stripe.TreasuryReceivedDebit?

        @inline(never)
        public init(
            type: Stripe.TreasuryTransactionsResourceFlowDetails.TypeValue,
            creditReversal: Stripe.TreasuryCreditReversal? = nil,
            debitReversal: Stripe.TreasuryDebitReversal? = nil,
            inboundTransfer: Stripe.TreasuryInboundTransfer? = nil,
            issuingAuthorization: Stripe.Indirect<Stripe.IssuingAuthorization>? = nil,
            outboundPayment: Stripe.TreasuryOutboundPayment? = nil,
            outboundTransfer: Stripe.TreasuryOutboundTransfer? = nil,
            receivedCredit: Stripe.TreasuryReceivedCredit? = nil,
            receivedDebit: Stripe.TreasuryReceivedDebit? = nil
        ) {
            self.type = type
            self.creditReversal = creditReversal
            self.debitReversal = debitReversal
            self.inboundTransfer = inboundTransfer
            self.issuingAuthorization = issuingAuthorization
            self.outboundPayment = outboundPayment
            self.outboundTransfer = outboundTransfer
            self.receivedCredit = receivedCredit
            self.receivedDebit = receivedDebit
        }
    }
}

extension Stripe.TreasuryTransactionsResourceFlowDetails.TypeValue {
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

extension Stripe.TreasuryTransactionsResourceFlowDetails {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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
