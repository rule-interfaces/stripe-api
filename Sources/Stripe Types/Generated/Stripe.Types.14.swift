public import Coder
public import ISO_4217
public import JSON
import JSON_ISO_4217
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TreasuryOutboundTransfer: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var cancelable: Bool
        public var created: Int64
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var destinationPaymentMethodDetails: Stripe.OutboundTransfersPaymentMethodDetails
        public var expectedArrivalDate: Int64
        public var financialAccount: String
        public var id: String
        public var livemode: Bool
        public var metadata: [String: String]
        public let object: Stripe.TreasuryOutboundTransfer.Object
        public var statementDescriptor: String
        public var status: Stripe.TreasuryOutboundTransfer.Status
        public var statusTransitions: Stripe.TreasuryOutboundTransfersResourceStatusTransitions
        public var transaction: Stripe.Expandable<Stripe.TreasuryTransaction>
        public var description: String?
        public var destinationPaymentMethod: String?
        public var hostedRegulatoryReceiptUrl: String?
        public var returnedDetails: Stripe.TreasuryOutboundTransfersResourceReturnedDetails?
        public var trackingDetails: Stripe.TreasuryOutboundTransfersResourceOutboundTransferResourceTrackingDetails?

        @inline(never)
        public init(
            amount: Int64,
            cancelable: Bool,
            created: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            destinationPaymentMethodDetails: Stripe.OutboundTransfersPaymentMethodDetails,
            expectedArrivalDate: Int64,
            financialAccount: String,
            id: String,
            livemode: Bool,
            metadata: [String: String],
            statementDescriptor: String,
            status: Stripe.TreasuryOutboundTransfer.Status,
            statusTransitions: Stripe.TreasuryOutboundTransfersResourceStatusTransitions,
            transaction: Stripe.Expandable<Stripe.TreasuryTransaction>,
            description: String? = nil,
            destinationPaymentMethod: String? = nil,
            hostedRegulatoryReceiptUrl: String? = nil,
            returnedDetails: Stripe.TreasuryOutboundTransfersResourceReturnedDetails? = nil,
            trackingDetails: Stripe.TreasuryOutboundTransfersResourceOutboundTransferResourceTrackingDetails? = nil
        ) {
            self.amount = amount
            self.cancelable = cancelable
            self.created = created
            self.currency = currency
            self.destinationPaymentMethodDetails = destinationPaymentMethodDetails
            self.expectedArrivalDate = expectedArrivalDate
            self.financialAccount = financialAccount
            self.id = id
            self.livemode = livemode
            self.metadata = metadata
            self.statementDescriptor = statementDescriptor
            self.status = status
            self.statusTransitions = statusTransitions
            self.transaction = transaction
            self.description = description
            self.destinationPaymentMethod = destinationPaymentMethod
            self.hostedRegulatoryReceiptUrl = hostedRegulatoryReceiptUrl
            self.returnedDetails = returnedDetails
            self.trackingDetails = trackingDetails
            self.object = .treasuryOutboundTransfer
        }

        private init(
            amount: Int64,
            cancelable: Bool,
            created: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            destinationPaymentMethodDetails: Stripe.OutboundTransfersPaymentMethodDetails,
            expectedArrivalDate: Int64,
            financialAccount: String,
            id: String,
            livemode: Bool,
            metadata: [String: String],
            object: Stripe.TreasuryOutboundTransfer.Object,
            statementDescriptor: String,
            status: Stripe.TreasuryOutboundTransfer.Status,
            statusTransitions: Stripe.TreasuryOutboundTransfersResourceStatusTransitions,
            transaction: Stripe.Expandable<Stripe.TreasuryTransaction>,
            description: String?,
            destinationPaymentMethod: String?,
            hostedRegulatoryReceiptUrl: String?,
            returnedDetails: Stripe.TreasuryOutboundTransfersResourceReturnedDetails?,
            trackingDetails: Stripe.TreasuryOutboundTransfersResourceOutboundTransferResourceTrackingDetails?
        ) {
            self.amount = amount
            self.cancelable = cancelable
            self.created = created
            self.currency = currency
            self.destinationPaymentMethodDetails = destinationPaymentMethodDetails
            self.expectedArrivalDate = expectedArrivalDate
            self.financialAccount = financialAccount
            self.id = id
            self.livemode = livemode
            self.metadata = metadata
            self.object = object
            self.statementDescriptor = statementDescriptor
            self.status = status
            self.statusTransitions = statusTransitions
            self.transaction = transaction
            self.description = description
            self.destinationPaymentMethod = destinationPaymentMethod
            self.hostedRegulatoryReceiptUrl = hostedRegulatoryReceiptUrl
            self.returnedDetails = returnedDetails
            self.trackingDetails = trackingDetails
        }
    }
}

extension Stripe.TreasuryOutboundTransfer.Object {
    public var description: String { rawValue }
}

extension Stripe.TreasuryOutboundTransfer.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "canceled": .canceled
            case "failed": .failed
            case "posted": .posted
            case "processing": .processing
            case "returned": .returned
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .canceled: "canceled"
        case .failed: "failed"
        case .posted: "posted"
        case .processing: "processing"
        case .returned: "returned"
        case .other(let value): value
        }
    }
}

extension Stripe.TreasuryOutboundTransfer {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case treasuryOutboundTransfer = "treasury.outbound_transfer"
    }
}

extension Stripe.TreasuryOutboundTransfer {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case canceled
        case failed
        case posted
        case processing
        case returned
        case other(String)
    }
}
