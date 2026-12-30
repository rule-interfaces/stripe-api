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
    public struct TreasuryOutboundPayment: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var cancelable: Bool
        public var created: Int64
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var expectedArrivalDate: Int64
        public var financialAccount: String
        public var id: String
        public var livemode: Bool
        public var metadata: [String: String]
        public let object: Stripe.TreasuryOutboundPayment.Object
        public var statementDescriptor: String
        public var status: Stripe.TreasuryOutboundPayment.Status
        public var statusTransitions: Stripe.TreasuryOutboundPaymentsResourceOutboundPaymentResourceStatusTransitions
        public var transaction: Stripe.Expandable<Stripe.TreasuryTransaction>
        public var customer: String?
        public var description: String?
        public var destinationPaymentMethod: String?
        public var destinationPaymentMethodDetails: Stripe.OutboundPaymentsPaymentMethodDetails?
        public var endUserDetails: Stripe.TreasuryOutboundPaymentsResourceOutboundPaymentResourceEndUserDetails?
        public var hostedRegulatoryReceiptUrl: String?
        public var returnedDetails: Stripe.TreasuryOutboundPaymentsResourceReturnedStatus?
        public var trackingDetails: Stripe.TreasuryOutboundPaymentsResourceOutboundPaymentResourceTrackingDetails?

        @inline(never)
        public init(
            amount: Int64,
            cancelable: Bool,
            created: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            expectedArrivalDate: Int64,
            financialAccount: String,
            id: String,
            livemode: Bool,
            metadata: [String: String],
            statementDescriptor: String,
            status: Stripe.TreasuryOutboundPayment.Status,
            statusTransitions: Stripe.TreasuryOutboundPaymentsResourceOutboundPaymentResourceStatusTransitions,
            transaction: Stripe.Expandable<Stripe.TreasuryTransaction>,
            customer: String? = nil,
            description: String? = nil,
            destinationPaymentMethod: String? = nil,
            destinationPaymentMethodDetails: Stripe.OutboundPaymentsPaymentMethodDetails? = nil,
            endUserDetails: Stripe.TreasuryOutboundPaymentsResourceOutboundPaymentResourceEndUserDetails? = nil,
            hostedRegulatoryReceiptUrl: String? = nil,
            returnedDetails: Stripe.TreasuryOutboundPaymentsResourceReturnedStatus? = nil,
            trackingDetails: Stripe.TreasuryOutboundPaymentsResourceOutboundPaymentResourceTrackingDetails? = nil
        ) {
            self.amount = amount
            self.cancelable = cancelable
            self.created = created
            self.currency = currency
            self.expectedArrivalDate = expectedArrivalDate
            self.financialAccount = financialAccount
            self.id = id
            self.livemode = livemode
            self.metadata = metadata
            self.statementDescriptor = statementDescriptor
            self.status = status
            self.statusTransitions = statusTransitions
            self.transaction = transaction
            self.customer = customer
            self.description = description
            self.destinationPaymentMethod = destinationPaymentMethod
            self.destinationPaymentMethodDetails = destinationPaymentMethodDetails
            self.endUserDetails = endUserDetails
            self.hostedRegulatoryReceiptUrl = hostedRegulatoryReceiptUrl
            self.returnedDetails = returnedDetails
            self.trackingDetails = trackingDetails
            self.object = .treasuryOutboundPayment
        }

        private init(
            amount: Int64,
            cancelable: Bool,
            created: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            expectedArrivalDate: Int64,
            financialAccount: String,
            id: String,
            livemode: Bool,
            metadata: [String: String],
            object: Stripe.TreasuryOutboundPayment.Object,
            statementDescriptor: String,
            status: Stripe.TreasuryOutboundPayment.Status,
            statusTransitions: Stripe.TreasuryOutboundPaymentsResourceOutboundPaymentResourceStatusTransitions,
            transaction: Stripe.Expandable<Stripe.TreasuryTransaction>,
            customer: String?,
            description: String?,
            destinationPaymentMethod: String?,
            destinationPaymentMethodDetails: Stripe.OutboundPaymentsPaymentMethodDetails?,
            endUserDetails: Stripe.TreasuryOutboundPaymentsResourceOutboundPaymentResourceEndUserDetails?,
            hostedRegulatoryReceiptUrl: String?,
            returnedDetails: Stripe.TreasuryOutboundPaymentsResourceReturnedStatus?,
            trackingDetails: Stripe.TreasuryOutboundPaymentsResourceOutboundPaymentResourceTrackingDetails?
        ) {
            self.amount = amount
            self.cancelable = cancelable
            self.created = created
            self.currency = currency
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
            self.customer = customer
            self.description = description
            self.destinationPaymentMethod = destinationPaymentMethod
            self.destinationPaymentMethodDetails = destinationPaymentMethodDetails
            self.endUserDetails = endUserDetails
            self.hostedRegulatoryReceiptUrl = hostedRegulatoryReceiptUrl
            self.returnedDetails = returnedDetails
            self.trackingDetails = trackingDetails
        }
    }
}

extension Stripe.TreasuryOutboundPayment.Object {
    public var description: String { rawValue }
}

extension Stripe.TreasuryOutboundPayment.Status {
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

extension Stripe.TreasuryOutboundPayment {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case treasuryOutboundPayment = "treasury.outbound_payment"
    }
}

extension Stripe.TreasuryOutboundPayment {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case canceled
        case failed
        case posted
        case processing
        case returned
        case other(String)
    }
}
