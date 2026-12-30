public import Coder
public import ISO_4217
public import JSON
import JSON_ISO_4217
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Refund: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var created: Int64
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var id: String
        public let object: Stripe.Refund.Object
        public var application: Stripe.Expandable<Stripe.Application>?
        public var balanceTransaction: Stripe.Expandable<Stripe.BalanceTransaction>?
        public var charge: Stripe.Expandable<Stripe.Charge>?
        public var customer: Stripe.Refund.Customer?
        public var customerAccount: String?
        public var description: String?
        public var destinationDetails: Stripe.RefundDestinationDetails?
        public var failureBalanceTransaction: Stripe.Expandable<Stripe.BalanceTransaction>?
        public var failureReason: String?
        public var instructionsEmail: String?
        public var metadata: [String: String]?
        public var nextAction: Stripe.RefundNextAction?
        public var paymentIntent: Stripe.Expandable<Stripe.PaymentIntent>?
        public var paymentMethod: Stripe.Expandable<Stripe.PaymentMethod>?
        public var pendingReason: Stripe.Refund.PendingReason?
        public var presentmentDetails: Stripe.PaymentFlowsPaymentIntentPresentmentDetails?
        public var reason: Stripe.Refund.Reason?
        public var receiptNumber: String?
        public var sourceTransferReversal: Stripe.Expandable<Stripe.TransferReversal>?
        public var status: String?
        public var transferReversal: Stripe.Expandable<Stripe.TransferReversal>?

        @inline(never)
        public init(
            amount: Int64,
            created: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            id: String,
            application: Stripe.Expandable<Stripe.Application>? = nil,
            balanceTransaction: Stripe.Expandable<Stripe.BalanceTransaction>? = nil,
            charge: Stripe.Expandable<Stripe.Charge>? = nil,
            customer: Stripe.Refund.Customer? = nil,
            customerAccount: String? = nil,
            description: String? = nil,
            destinationDetails: Stripe.RefundDestinationDetails? = nil,
            failureBalanceTransaction: Stripe.Expandable<Stripe.BalanceTransaction>? = nil,
            failureReason: String? = nil,
            instructionsEmail: String? = nil,
            metadata: [String: String]? = nil,
            nextAction: Stripe.RefundNextAction? = nil,
            paymentIntent: Stripe.Expandable<Stripe.PaymentIntent>? = nil,
            paymentMethod: Stripe.Expandable<Stripe.PaymentMethod>? = nil,
            pendingReason: Stripe.Refund.PendingReason? = nil,
            presentmentDetails: Stripe.PaymentFlowsPaymentIntentPresentmentDetails? = nil,
            reason: Stripe.Refund.Reason? = nil,
            receiptNumber: String? = nil,
            sourceTransferReversal: Stripe.Expandable<Stripe.TransferReversal>? = nil,
            status: String? = nil,
            transferReversal: Stripe.Expandable<Stripe.TransferReversal>? = nil
        ) {
            self.amount = amount
            self.created = created
            self.currency = currency
            self.id = id
            self.application = application
            self.balanceTransaction = balanceTransaction
            self.charge = charge
            self.customer = customer
            self.customerAccount = customerAccount
            self.description = description
            self.destinationDetails = destinationDetails
            self.failureBalanceTransaction = failureBalanceTransaction
            self.failureReason = failureReason
            self.instructionsEmail = instructionsEmail
            self.metadata = metadata
            self.nextAction = nextAction
            self.paymentIntent = paymentIntent
            self.paymentMethod = paymentMethod
            self.pendingReason = pendingReason
            self.presentmentDetails = presentmentDetails
            self.reason = reason
            self.receiptNumber = receiptNumber
            self.sourceTransferReversal = sourceTransferReversal
            self.status = status
            self.transferReversal = transferReversal
            self.object = .refund
        }

        private init(
            amount: Int64,
            created: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            id: String,
            object: Stripe.Refund.Object,
            application: Stripe.Expandable<Stripe.Application>?,
            balanceTransaction: Stripe.Expandable<Stripe.BalanceTransaction>?,
            charge: Stripe.Expandable<Stripe.Charge>?,
            customer: Stripe.Refund.Customer?,
            customerAccount: String?,
            description: String?,
            destinationDetails: Stripe.RefundDestinationDetails?,
            failureBalanceTransaction: Stripe.Expandable<Stripe.BalanceTransaction>?,
            failureReason: String?,
            instructionsEmail: String?,
            metadata: [String: String]?,
            nextAction: Stripe.RefundNextAction?,
            paymentIntent: Stripe.Expandable<Stripe.PaymentIntent>?,
            paymentMethod: Stripe.Expandable<Stripe.PaymentMethod>?,
            pendingReason: Stripe.Refund.PendingReason?,
            presentmentDetails: Stripe.PaymentFlowsPaymentIntentPresentmentDetails?,
            reason: Stripe.Refund.Reason?,
            receiptNumber: String?,
            sourceTransferReversal: Stripe.Expandable<Stripe.TransferReversal>?,
            status: String?,
            transferReversal: Stripe.Expandable<Stripe.TransferReversal>?
        ) {
            self.amount = amount
            self.created = created
            self.currency = currency
            self.id = id
            self.object = object
            self.application = application
            self.balanceTransaction = balanceTransaction
            self.charge = charge
            self.customer = customer
            self.customerAccount = customerAccount
            self.description = description
            self.destinationDetails = destinationDetails
            self.failureBalanceTransaction = failureBalanceTransaction
            self.failureReason = failureReason
            self.instructionsEmail = instructionsEmail
            self.metadata = metadata
            self.nextAction = nextAction
            self.paymentIntent = paymentIntent
            self.paymentMethod = paymentMethod
            self.pendingReason = pendingReason
            self.presentmentDetails = presentmentDetails
            self.reason = reason
            self.receiptNumber = receiptNumber
            self.sourceTransferReversal = sourceTransferReversal
            self.status = status
            self.transferReversal = transferReversal
        }
    }
}

extension Stripe.Refund.Customer {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["deleted"] == .bool(true) && json["object"] == .string("customer") { return .deletedCustomer(try Stripe.DeletedCustomer.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("customer") { return .customer(try Stripe.Customer.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .customer(let value): try Stripe.Customer.coder.json(value)
                case .deletedCustomer(let value): try Stripe.DeletedCustomer.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.Refund.Object {
    public var description: String { rawValue }
}

extension Stripe.Refund.PendingReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "charge_pending": .chargePending
            case "insufficient_funds": .insufficientFunds
            case "processing": .processing
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .chargePending: "charge_pending"
        case .insufficientFunds: "insufficient_funds"
        case .processing: "processing"
        case .other(let value): value
        }
    }
}

extension Stripe.Refund.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "duplicate": .duplicate
            case "expired_uncaptured_charge": .expiredUncapturedCharge
            case "fraudulent": .fraudulent
            case "requested_by_customer": .requestedByCustomer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .duplicate: "duplicate"
        case .expiredUncapturedCharge: "expired_uncaptured_charge"
        case .fraudulent: "fraudulent"
        case .requestedByCustomer: "requested_by_customer"
        case .other(let value): value
        }
    }
}

extension Stripe.Refund {
    public enum Customer: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case customer(Stripe.Customer)
        indirect case deletedCustomer(Stripe.DeletedCustomer)
        case other(JSON)
    }
}

extension Stripe.Refund {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case refund
    }
}

extension Stripe.Refund {
    public enum PendingReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case chargePending
        case insufficientFunds
        case processing
        case other(String)
    }
}

extension Stripe.Refund {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case duplicate
        case expiredUncapturedCharge
        case fraudulent
        case requestedByCustomer
        case other(String)
    }
}
