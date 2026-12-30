public import Coder
public import ISO_4217
public import JSON
import JSON_ISO_4217
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2
public import Stripe_Types_4
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Charge: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var amountCaptured: Int64
        public var amountRefunded: Int64
        public var billingDetails: Stripe.BillingDetails
        public var captured: Bool
        public var created: Int64
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var disputed: Bool
        public var id: String
        public var livemode: Bool
        public var metadata: [String: String]
        public let object: Stripe.Charge.Object
        public var paid: Bool
        public var refunded: Bool
        public var status: Stripe.Charge.Status
        public var application: Stripe.Expandable<Stripe.Application>?
        public var applicationFee: Stripe.Expandable<Stripe.ApplicationFee>?
        public var applicationFeeAmount: Int64?
        public var balanceTransaction: Stripe.Expandable<Stripe.BalanceTransaction>?
        public var calculatedStatementDescriptor: String?
        public var customer: Stripe.Charge.Customer?
        public var description: String?
        public var failureBalanceTransaction: Stripe.Expandable<Stripe.BalanceTransaction>?
        public var failureCode: String?
        public var failureMessage: String?
        public var fraudDetails: Stripe.ChargeFraudDetails?
        public var onBehalfOf: Stripe.Expandable<Stripe.Account>?
        public var outcome: Stripe.ChargeOutcome?
        public var paymentIntent: Stripe.Expandable<Stripe.PaymentIntent>?
        public var paymentMethod: String?
        public var paymentMethodDetails: Stripe.Indirect<Stripe.PaymentMethodDetails>?
        public var presentmentDetails: Stripe.PaymentFlowsPaymentIntentPresentmentDetails?
        public var radarOptions: Stripe.RadarRadarOptions?
        public var receiptEmail: String?
        public var receiptNumber: String?
        public var receiptUrl: String?
        public var refunds: Stripe.Charge.Refunds?
        public var review: Stripe.Expandable<Stripe.Review>?
        public var shipping: Stripe.Shipping?
        public var sourceTransfer: Stripe.Expandable<Stripe.Transfer>?
        public var statementDescriptor: String?
        public var statementDescriptorSuffix: String?
        public var transfer: Stripe.Expandable<Stripe.Transfer>?
        public var transferData: Stripe.ChargeTransferData?
        public var transferGroup: String?

        @inline(never)
        public init(
            amount: Int64,
            amountCaptured: Int64,
            amountRefunded: Int64,
            billingDetails: Stripe.BillingDetails,
            captured: Bool,
            created: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            disputed: Bool,
            id: String,
            livemode: Bool,
            metadata: [String: String],
            paid: Bool,
            refunded: Bool,
            status: Stripe.Charge.Status,
            application: Stripe.Expandable<Stripe.Application>? = nil,
            applicationFee: Stripe.Expandable<Stripe.ApplicationFee>? = nil,
            applicationFeeAmount: Int64? = nil,
            balanceTransaction: Stripe.Expandable<Stripe.BalanceTransaction>? = nil,
            calculatedStatementDescriptor: String? = nil,
            customer: Stripe.Charge.Customer? = nil,
            description: String? = nil,
            failureBalanceTransaction: Stripe.Expandable<Stripe.BalanceTransaction>? = nil,
            failureCode: String? = nil,
            failureMessage: String? = nil,
            fraudDetails: Stripe.ChargeFraudDetails? = nil,
            onBehalfOf: Stripe.Expandable<Stripe.Account>? = nil,
            outcome: Stripe.ChargeOutcome? = nil,
            paymentIntent: Stripe.Expandable<Stripe.PaymentIntent>? = nil,
            paymentMethod: String? = nil,
            paymentMethodDetails: Stripe.Indirect<Stripe.PaymentMethodDetails>? = nil,
            presentmentDetails: Stripe.PaymentFlowsPaymentIntentPresentmentDetails? = nil,
            radarOptions: Stripe.RadarRadarOptions? = nil,
            receiptEmail: String? = nil,
            receiptNumber: String? = nil,
            receiptUrl: String? = nil,
            refunds: Stripe.Charge.Refunds? = nil,
            review: Stripe.Expandable<Stripe.Review>? = nil,
            shipping: Stripe.Shipping? = nil,
            sourceTransfer: Stripe.Expandable<Stripe.Transfer>? = nil,
            statementDescriptor: String? = nil,
            statementDescriptorSuffix: String? = nil,
            transfer: Stripe.Expandable<Stripe.Transfer>? = nil,
            transferData: Stripe.ChargeTransferData? = nil,
            transferGroup: String? = nil
        ) {
            self.amount = amount
            self.amountCaptured = amountCaptured
            self.amountRefunded = amountRefunded
            self.billingDetails = billingDetails
            self.captured = captured
            self.created = created
            self.currency = currency
            self.disputed = disputed
            self.id = id
            self.livemode = livemode
            self.metadata = metadata
            self.paid = paid
            self.refunded = refunded
            self.status = status
            self.application = application
            self.applicationFee = applicationFee
            self.applicationFeeAmount = applicationFeeAmount
            self.balanceTransaction = balanceTransaction
            self.calculatedStatementDescriptor = calculatedStatementDescriptor
            self.customer = customer
            self.description = description
            self.failureBalanceTransaction = failureBalanceTransaction
            self.failureCode = failureCode
            self.failureMessage = failureMessage
            self.fraudDetails = fraudDetails
            self.onBehalfOf = onBehalfOf
            self.outcome = outcome
            self.paymentIntent = paymentIntent
            self.paymentMethod = paymentMethod
            self.paymentMethodDetails = paymentMethodDetails
            self.presentmentDetails = presentmentDetails
            self.radarOptions = radarOptions
            self.receiptEmail = receiptEmail
            self.receiptNumber = receiptNumber
            self.receiptUrl = receiptUrl
            self.refunds = refunds
            self.review = review
            self.shipping = shipping
            self.sourceTransfer = sourceTransfer
            self.statementDescriptor = statementDescriptor
            self.statementDescriptorSuffix = statementDescriptorSuffix
            self.transfer = transfer
            self.transferData = transferData
            self.transferGroup = transferGroup
            self.object = .charge
        }

        private init(
            amount: Int64,
            amountCaptured: Int64,
            amountRefunded: Int64,
            billingDetails: Stripe.BillingDetails,
            captured: Bool,
            created: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            disputed: Bool,
            id: String,
            livemode: Bool,
            metadata: [String: String],
            object: Stripe.Charge.Object,
            paid: Bool,
            refunded: Bool,
            status: Stripe.Charge.Status,
            application: Stripe.Expandable<Stripe.Application>?,
            applicationFee: Stripe.Expandable<Stripe.ApplicationFee>?,
            applicationFeeAmount: Int64?,
            balanceTransaction: Stripe.Expandable<Stripe.BalanceTransaction>?,
            calculatedStatementDescriptor: String?,
            customer: Stripe.Charge.Customer?,
            description: String?,
            failureBalanceTransaction: Stripe.Expandable<Stripe.BalanceTransaction>?,
            failureCode: String?,
            failureMessage: String?,
            fraudDetails: Stripe.ChargeFraudDetails?,
            onBehalfOf: Stripe.Expandable<Stripe.Account>?,
            outcome: Stripe.ChargeOutcome?,
            paymentIntent: Stripe.Expandable<Stripe.PaymentIntent>?,
            paymentMethod: String?,
            paymentMethodDetails: Stripe.Indirect<Stripe.PaymentMethodDetails>?,
            presentmentDetails: Stripe.PaymentFlowsPaymentIntentPresentmentDetails?,
            radarOptions: Stripe.RadarRadarOptions?,
            receiptEmail: String?,
            receiptNumber: String?,
            receiptUrl: String?,
            refunds: Stripe.Charge.Refunds?,
            review: Stripe.Expandable<Stripe.Review>?,
            shipping: Stripe.Shipping?,
            sourceTransfer: Stripe.Expandable<Stripe.Transfer>?,
            statementDescriptor: String?,
            statementDescriptorSuffix: String?,
            transfer: Stripe.Expandable<Stripe.Transfer>?,
            transferData: Stripe.ChargeTransferData?,
            transferGroup: String?
        ) {
            self.amount = amount
            self.amountCaptured = amountCaptured
            self.amountRefunded = amountRefunded
            self.billingDetails = billingDetails
            self.captured = captured
            self.created = created
            self.currency = currency
            self.disputed = disputed
            self.id = id
            self.livemode = livemode
            self.metadata = metadata
            self.object = object
            self.paid = paid
            self.refunded = refunded
            self.status = status
            self.application = application
            self.applicationFee = applicationFee
            self.applicationFeeAmount = applicationFeeAmount
            self.balanceTransaction = balanceTransaction
            self.calculatedStatementDescriptor = calculatedStatementDescriptor
            self.customer = customer
            self.description = description
            self.failureBalanceTransaction = failureBalanceTransaction
            self.failureCode = failureCode
            self.failureMessage = failureMessage
            self.fraudDetails = fraudDetails
            self.onBehalfOf = onBehalfOf
            self.outcome = outcome
            self.paymentIntent = paymentIntent
            self.paymentMethod = paymentMethod
            self.paymentMethodDetails = paymentMethodDetails
            self.presentmentDetails = presentmentDetails
            self.radarOptions = radarOptions
            self.receiptEmail = receiptEmail
            self.receiptNumber = receiptNumber
            self.receiptUrl = receiptUrl
            self.refunds = refunds
            self.review = review
            self.shipping = shipping
            self.sourceTransfer = sourceTransfer
            self.statementDescriptor = statementDescriptor
            self.statementDescriptorSuffix = statementDescriptorSuffix
            self.transfer = transfer
            self.transferData = transferData
            self.transferGroup = transferGroup
        }
    }
}

extension Stripe.Charge.Customer {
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

extension Stripe.Charge.Object {
    public var description: String { rawValue }
}

extension Stripe.Charge.Refunds.Object {
    public var description: String { rawValue }
}

extension Stripe.Charge.Refunds {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension Stripe.Charge.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "failed": .failed
            case "pending": .pending
            case "succeeded": .succeeded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .failed: "failed"
        case .pending: "pending"
        case .succeeded: "succeeded"
        case .other(let value): value
        }
    }
}

extension Stripe.Charge {
    public enum Customer: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case customer(Stripe.Customer)
        indirect case deletedCustomer(Stripe.DeletedCustomer)
        case other(JSON)
    }
}

extension Stripe.Charge {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case charge
    }
}

extension Stripe.Charge {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Refunds: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.Refund]
        public var hasMore: Bool
        public let object: Stripe.Charge.Refunds.Object
        public var url: String

        public init(data: [Stripe.Refund], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.Refund], hasMore: Bool, object: Stripe.Charge.Refunds.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension Stripe.Charge {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case failed
        case pending
        case succeeded
        case other(String)
    }
}
