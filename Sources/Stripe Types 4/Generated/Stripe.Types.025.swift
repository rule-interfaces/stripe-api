public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2MoneyManagementAdjustment: Hashable, Sendable, JSON.Coded {
        public var amount: Stripe.V2MoneyManagementAdjustment.Amount
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var financialAccount: String
        public var id: String
        public var livemode: Bool
        public let object: Stripe.V2MoneyManagementAdjustment.Object
        public var adjustedFlow: Stripe.V2MoneyManagementAdjustment.AdjustedFlow?
        public var description: String?

        public init(
            amount: Stripe.V2MoneyManagementAdjustment.Amount,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            financialAccount: String,
            id: String,
            livemode: Bool,
            adjustedFlow: Stripe.V2MoneyManagementAdjustment.AdjustedFlow? = nil,
            description: String? = nil
        ) {
            self.amount = amount
            self.created = created
            self.financialAccount = financialAccount
            self.id = id
            self.livemode = livemode
            self.adjustedFlow = adjustedFlow
            self.description = description
            self.object = .v2MoneyManagementAdjustment
        }

        private init(
            amount: Stripe.V2MoneyManagementAdjustment.Amount,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            financialAccount: String,
            id: String,
            livemode: Bool,
            object: Stripe.V2MoneyManagementAdjustment.Object,
            adjustedFlow: Stripe.V2MoneyManagementAdjustment.AdjustedFlow?,
            description: String?
        ) {
            self.amount = amount
            self.created = created
            self.financialAccount = financialAccount
            self.id = id
            self.livemode = livemode
            self.object = object
            self.adjustedFlow = adjustedFlow
            self.description = description
        }
    }
}

extension Stripe.V2MoneyManagementAdjustment.AdjustedFlow.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "adjustment": .adjustment
            case "inbound_transfer": .inboundTransfer
            case "outbound_payment": .outboundPayment
            case "outbound_transfer": .outboundTransfer
            case "received_credit": .receivedCredit
            case "received_debit": .receivedDebit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .adjustment: "adjustment"
        case .inboundTransfer: "inbound_transfer"
        case .outboundPayment: "outbound_payment"
        case .outboundTransfer: "outbound_transfer"
        case .receivedCredit: "received_credit"
        case .receivedDebit: "received_debit"
        case .other(let value): value
        }
    }
}

extension Stripe.V2MoneyManagementAdjustment.AdjustedFlow {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adjustment
        case inboundTransfer
        case outboundPayment
        case outboundTransfer
        case receivedCredit
        case receivedDebit
        case other(String)
    }
}

extension Stripe.V2MoneyManagementAdjustment.Object {
    public var description: String { rawValue }
}

extension Stripe.V2MoneyManagementAdjustment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdjustedFlow: Hashable, Sendable, JSON.Coded {
        public var type: Stripe.V2MoneyManagementAdjustment.AdjustedFlow.TypeValue
        public var adjustment: String?
        public var inboundTransfer: String?
        public var outboundPayment: String?
        public var outboundTransfer: String?
        public var receivedCredit: String?
        public var receivedDebit: String?

        public init(
            type: Stripe.V2MoneyManagementAdjustment.AdjustedFlow.TypeValue,
            adjustment: String? = nil,
            inboundTransfer: String? = nil,
            outboundPayment: String? = nil,
            outboundTransfer: String? = nil,
            receivedCredit: String? = nil,
            receivedDebit: String? = nil
        ) {
            self.type = type
            self.adjustment = adjustment
            self.inboundTransfer = inboundTransfer
            self.outboundPayment = outboundPayment
            self.outboundTransfer = outboundTransfer
            self.receivedCredit = receivedCredit
            self.receivedDebit = receivedDebit
        }
    }
}

extension Stripe.V2MoneyManagementAdjustment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Amount: Hashable, Sendable, JSON.Coded {
        public var currency: String
        public var value: Int64

        public init(currency: String, value: Int64) {
            self.currency = currency
            self.value = value
        }
    }
}

extension Stripe.V2MoneyManagementAdjustment {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case v2MoneyManagementAdjustment = "v2.money_management.adjustment"
    }
}
