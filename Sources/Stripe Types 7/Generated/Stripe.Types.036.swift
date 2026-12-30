public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentRecord: Hashable, Sendable, JSON.Coded {
        public var amount: Stripe.PaymentsPrimitivesPaymentRecordsResourceAmount
        public var amountAuthorized: Stripe.PaymentsPrimitivesPaymentRecordsResourceAmount
        public var amountCanceled: Stripe.PaymentsPrimitivesPaymentRecordsResourceAmount
        public var amountFailed: Stripe.PaymentsPrimitivesPaymentRecordsResourceAmount
        public var amountGuaranteed: Stripe.PaymentsPrimitivesPaymentRecordsResourceAmount
        public var amountRefunded: Stripe.PaymentsPrimitivesPaymentRecordsResourceAmount
        public var amountRequested: Stripe.PaymentsPrimitivesPaymentRecordsResourceAmount
        public var created: Int64
        public var id: String
        public var livemode: Bool
        public var metadata: [String: String]
        public let object: Stripe.PaymentRecord.Object
        public var processorDetails: Stripe.PaymentsPrimitivesPaymentRecordsResourceProcessorDetails
        public var reportedBy: Stripe.PaymentRecord.ReportedBy
        public var application: String?
        public var customerDetails: Stripe.PaymentsPrimitivesPaymentRecordsResourceCustomerDetails?
        public var customerPresence: Stripe.PaymentRecord.CustomerPresence?
        public var description: String?
        public var latestPaymentAttemptRecord: String?
        public var paymentMethodDetails: Stripe.Indirect<Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodDetails>?
        public var shippingDetails: Stripe.PaymentsPrimitivesPaymentRecordsResourceShippingDetails?

        @inline(never)
        public init(
            amount: Stripe.PaymentsPrimitivesPaymentRecordsResourceAmount,
            amountAuthorized: Stripe.PaymentsPrimitivesPaymentRecordsResourceAmount,
            amountCanceled: Stripe.PaymentsPrimitivesPaymentRecordsResourceAmount,
            amountFailed: Stripe.PaymentsPrimitivesPaymentRecordsResourceAmount,
            amountGuaranteed: Stripe.PaymentsPrimitivesPaymentRecordsResourceAmount,
            amountRefunded: Stripe.PaymentsPrimitivesPaymentRecordsResourceAmount,
            amountRequested: Stripe.PaymentsPrimitivesPaymentRecordsResourceAmount,
            created: Int64,
            id: String,
            livemode: Bool,
            metadata: [String: String],
            processorDetails: Stripe.PaymentsPrimitivesPaymentRecordsResourceProcessorDetails,
            reportedBy: Stripe.PaymentRecord.ReportedBy,
            application: String? = nil,
            customerDetails: Stripe.PaymentsPrimitivesPaymentRecordsResourceCustomerDetails? = nil,
            customerPresence: Stripe.PaymentRecord.CustomerPresence? = nil,
            description: String? = nil,
            latestPaymentAttemptRecord: String? = nil,
            paymentMethodDetails: Stripe.Indirect<Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodDetails>? = nil,
            shippingDetails: Stripe.PaymentsPrimitivesPaymentRecordsResourceShippingDetails? = nil
        ) {
            self.amount = amount
            self.amountAuthorized = amountAuthorized
            self.amountCanceled = amountCanceled
            self.amountFailed = amountFailed
            self.amountGuaranteed = amountGuaranteed
            self.amountRefunded = amountRefunded
            self.amountRequested = amountRequested
            self.created = created
            self.id = id
            self.livemode = livemode
            self.metadata = metadata
            self.processorDetails = processorDetails
            self.reportedBy = reportedBy
            self.application = application
            self.customerDetails = customerDetails
            self.customerPresence = customerPresence
            self.description = description
            self.latestPaymentAttemptRecord = latestPaymentAttemptRecord
            self.paymentMethodDetails = paymentMethodDetails
            self.shippingDetails = shippingDetails
            self.object = .paymentRecord
        }

        private init(
            amount: Stripe.PaymentsPrimitivesPaymentRecordsResourceAmount,
            amountAuthorized: Stripe.PaymentsPrimitivesPaymentRecordsResourceAmount,
            amountCanceled: Stripe.PaymentsPrimitivesPaymentRecordsResourceAmount,
            amountFailed: Stripe.PaymentsPrimitivesPaymentRecordsResourceAmount,
            amountGuaranteed: Stripe.PaymentsPrimitivesPaymentRecordsResourceAmount,
            amountRefunded: Stripe.PaymentsPrimitivesPaymentRecordsResourceAmount,
            amountRequested: Stripe.PaymentsPrimitivesPaymentRecordsResourceAmount,
            created: Int64,
            id: String,
            livemode: Bool,
            metadata: [String: String],
            object: Stripe.PaymentRecord.Object,
            processorDetails: Stripe.PaymentsPrimitivesPaymentRecordsResourceProcessorDetails,
            reportedBy: Stripe.PaymentRecord.ReportedBy,
            application: String?,
            customerDetails: Stripe.PaymentsPrimitivesPaymentRecordsResourceCustomerDetails?,
            customerPresence: Stripe.PaymentRecord.CustomerPresence?,
            description: String?,
            latestPaymentAttemptRecord: String?,
            paymentMethodDetails: Stripe.Indirect<Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodDetails>?,
            shippingDetails: Stripe.PaymentsPrimitivesPaymentRecordsResourceShippingDetails?
        ) {
            self.amount = amount
            self.amountAuthorized = amountAuthorized
            self.amountCanceled = amountCanceled
            self.amountFailed = amountFailed
            self.amountGuaranteed = amountGuaranteed
            self.amountRefunded = amountRefunded
            self.amountRequested = amountRequested
            self.created = created
            self.id = id
            self.livemode = livemode
            self.metadata = metadata
            self.object = object
            self.processorDetails = processorDetails
            self.reportedBy = reportedBy
            self.application = application
            self.customerDetails = customerDetails
            self.customerPresence = customerPresence
            self.description = description
            self.latestPaymentAttemptRecord = latestPaymentAttemptRecord
            self.paymentMethodDetails = paymentMethodDetails
            self.shippingDetails = shippingDetails
        }
    }
}

extension Stripe.PaymentRecord.CustomerPresence {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "off_session": .offSession
            case "on_session": .onSession
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .offSession: "off_session"
        case .onSession: "on_session"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentRecord.Object {
    public var description: String { rawValue }
}

extension Stripe.PaymentRecord.ReportedBy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "self": .`self`
            case "stripe": .stripe
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`self`: "self"
        case .stripe: "stripe"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentRecord {
    public enum CustomerPresence: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case offSession
        case onSession
        case other(String)
    }
}

extension Stripe.PaymentRecord {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paymentRecord = "payment_record"
    }
}

extension Stripe.PaymentRecord {
    public enum ReportedBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `self`
        case stripe
        case other(String)
    }
}
