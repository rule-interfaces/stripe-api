public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_7

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TreasuryReceivedCreditsResourceSourceFlowsDetails: Hashable, Sendable, JSON.Coded {
        public var type: Stripe.TreasuryReceivedCreditsResourceSourceFlowsDetails.TypeValue
        public var creditReversal: Stripe.TreasuryCreditReversal?
        public var outboundPayment: Stripe.TreasuryOutboundPayment?
        public var outboundTransfer: Stripe.TreasuryOutboundTransfer?
        public var payout: Stripe.Payout?

        @inline(never)
        public init(
            type: Stripe.TreasuryReceivedCreditsResourceSourceFlowsDetails.TypeValue,
            creditReversal: Stripe.TreasuryCreditReversal? = nil,
            outboundPayment: Stripe.TreasuryOutboundPayment? = nil,
            outboundTransfer: Stripe.TreasuryOutboundTransfer? = nil,
            payout: Stripe.Payout? = nil
        ) {
            self.type = type
            self.creditReversal = creditReversal
            self.outboundPayment = outboundPayment
            self.outboundTransfer = outboundTransfer
            self.payout = payout
        }
    }
}

extension Stripe.TreasuryReceivedCreditsResourceSourceFlowsDetails.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "credit_reversal": .creditReversal
            case "other": .other
            case "outbound_payment": .outboundPayment
            case "outbound_transfer": .outboundTransfer
            case "payout": .payout
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .creditReversal: "credit_reversal"
        case .other: "other"
        case .outboundPayment: "outbound_payment"
        case .outboundTransfer: "outbound_transfer"
        case .payout: "payout"
        case .otherValue(let value): value
        }
    }
}

extension Stripe.TreasuryReceivedCreditsResourceSourceFlowsDetails {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case creditReversal
        case other
        case outboundPayment
        case outboundTransfer
        case payout
        case otherValue(String)
    }
}
