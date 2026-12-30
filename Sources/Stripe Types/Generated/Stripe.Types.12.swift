public import Coder
public import ISO_4217
public import JSON
import JSON_ISO_4217
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2
public import Stripe_Types_6
public import Stripe_Types_7

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TreasuryInboundTransfer: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var cancelable: Bool
        public var created: Int64
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var financialAccount: String
        public var id: String
        public var linkedFlows: Stripe.TreasuryInboundTransfersResourceInboundTransferResourceLinkedFlows
        public var livemode: Bool
        public var metadata: [String: String]
        public let object: Stripe.TreasuryInboundTransfer.Object
        public var statementDescriptor: String
        public var status: Stripe.TreasuryInboundTransfer.Status
        public var statusTransitions: Stripe.TreasuryInboundTransfersResourceInboundTransferResourceStatusTransitions
        public var description: String?
        public var failureDetails: Stripe.TreasuryInboundTransfersResourceFailureDetails?
        public var hostedRegulatoryReceiptUrl: String?
        public var originPaymentMethod: String?
        public var originPaymentMethodDetails: Stripe.InboundTransfers?
        public var returned: Bool?
        public var transaction: Stripe.Expandable<Stripe.TreasuryTransaction>?

        @inline(never)
        public init(
            amount: Int64,
            cancelable: Bool,
            created: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            financialAccount: String,
            id: String,
            linkedFlows: Stripe.TreasuryInboundTransfersResourceInboundTransferResourceLinkedFlows,
            livemode: Bool,
            metadata: [String: String],
            statementDescriptor: String,
            status: Stripe.TreasuryInboundTransfer.Status,
            statusTransitions: Stripe.TreasuryInboundTransfersResourceInboundTransferResourceStatusTransitions,
            description: String? = nil,
            failureDetails: Stripe.TreasuryInboundTransfersResourceFailureDetails? = nil,
            hostedRegulatoryReceiptUrl: String? = nil,
            originPaymentMethod: String? = nil,
            originPaymentMethodDetails: Stripe.InboundTransfers? = nil,
            returned: Bool? = nil,
            transaction: Stripe.Expandable<Stripe.TreasuryTransaction>? = nil
        ) {
            self.amount = amount
            self.cancelable = cancelable
            self.created = created
            self.currency = currency
            self.financialAccount = financialAccount
            self.id = id
            self.linkedFlows = linkedFlows
            self.livemode = livemode
            self.metadata = metadata
            self.statementDescriptor = statementDescriptor
            self.status = status
            self.statusTransitions = statusTransitions
            self.description = description
            self.failureDetails = failureDetails
            self.hostedRegulatoryReceiptUrl = hostedRegulatoryReceiptUrl
            self.originPaymentMethod = originPaymentMethod
            self.originPaymentMethodDetails = originPaymentMethodDetails
            self.returned = returned
            self.transaction = transaction
            self.object = .treasuryInboundTransfer
        }

        private init(
            amount: Int64,
            cancelable: Bool,
            created: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            financialAccount: String,
            id: String,
            linkedFlows: Stripe.TreasuryInboundTransfersResourceInboundTransferResourceLinkedFlows,
            livemode: Bool,
            metadata: [String: String],
            object: Stripe.TreasuryInboundTransfer.Object,
            statementDescriptor: String,
            status: Stripe.TreasuryInboundTransfer.Status,
            statusTransitions: Stripe.TreasuryInboundTransfersResourceInboundTransferResourceStatusTransitions,
            description: String?,
            failureDetails: Stripe.TreasuryInboundTransfersResourceFailureDetails?,
            hostedRegulatoryReceiptUrl: String?,
            originPaymentMethod: String?,
            originPaymentMethodDetails: Stripe.InboundTransfers?,
            returned: Bool?,
            transaction: Stripe.Expandable<Stripe.TreasuryTransaction>?
        ) {
            self.amount = amount
            self.cancelable = cancelable
            self.created = created
            self.currency = currency
            self.financialAccount = financialAccount
            self.id = id
            self.linkedFlows = linkedFlows
            self.livemode = livemode
            self.metadata = metadata
            self.object = object
            self.statementDescriptor = statementDescriptor
            self.status = status
            self.statusTransitions = statusTransitions
            self.description = description
            self.failureDetails = failureDetails
            self.hostedRegulatoryReceiptUrl = hostedRegulatoryReceiptUrl
            self.originPaymentMethod = originPaymentMethod
            self.originPaymentMethodDetails = originPaymentMethodDetails
            self.returned = returned
            self.transaction = transaction
        }
    }
}

extension Stripe.TreasuryInboundTransfer.Object {
    public var description: String { rawValue }
}

extension Stripe.TreasuryInboundTransfer.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "canceled": .canceled
            case "failed": .failed
            case "processing": .processing
            case "succeeded": .succeeded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .canceled: "canceled"
        case .failed: "failed"
        case .processing: "processing"
        case .succeeded: "succeeded"
        case .other(let value): value
        }
    }
}

extension Stripe.TreasuryInboundTransfer {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case treasuryInboundTransfer = "treasury.inbound_transfer"
    }
}

extension Stripe.TreasuryInboundTransfer {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case canceled
        case failed
        case processing
        case succeeded
        case other(String)
    }
}
