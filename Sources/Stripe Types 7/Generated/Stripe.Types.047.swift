public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_5
public import Stripe_Types_6

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Topup: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var created: Int64
        public var currency: String
        public var id: String
        public var livemode: Bool
        public var metadata: [String: String]
        public let object: Stripe.Topup.Object
        public var status: Stripe.Topup.Status
        public var balanceTransaction: Stripe.Expandable<Stripe.BalanceTransaction>?
        public var description: String?
        public var expectedAvailabilityDate: Int64?
        public var failureCode: String?
        public var failureMessage: String?
        public var initiatedBy: Stripe.Topup.InitiatedBy?
        public var paymentMethod: Stripe.Expandable<Stripe.PaymentMethod>?
        public var paymentMethodOptions: Stripe.TopupResourcePaymentMethodOptions?
        public var source: Stripe.Indirect<Stripe.Source>?
        public var statementDescriptor: String?
        public var transferGroup: String?

        public init(
            amount: Int64,
            created: Int64,
            currency: String,
            id: String,
            livemode: Bool,
            metadata: [String: String],
            status: Stripe.Topup.Status,
            balanceTransaction: Stripe.Expandable<Stripe.BalanceTransaction>? = nil,
            description: String? = nil,
            expectedAvailabilityDate: Int64? = nil,
            failureCode: String? = nil,
            failureMessage: String? = nil,
            initiatedBy: Stripe.Topup.InitiatedBy? = nil,
            paymentMethod: Stripe.Expandable<Stripe.PaymentMethod>? = nil,
            paymentMethodOptions: Stripe.TopupResourcePaymentMethodOptions? = nil,
            source: Stripe.Indirect<Stripe.Source>? = nil,
            statementDescriptor: String? = nil,
            transferGroup: String? = nil
        ) {
            self.amount = amount
            self.created = created
            self.currency = currency
            self.id = id
            self.livemode = livemode
            self.metadata = metadata
            self.status = status
            self.balanceTransaction = balanceTransaction
            self.description = description
            self.expectedAvailabilityDate = expectedAvailabilityDate
            self.failureCode = failureCode
            self.failureMessage = failureMessage
            self.initiatedBy = initiatedBy
            self.paymentMethod = paymentMethod
            self.paymentMethodOptions = paymentMethodOptions
            self.source = source
            self.statementDescriptor = statementDescriptor
            self.transferGroup = transferGroup
            self.object = .topup
        }

        private init(
            amount: Int64,
            created: Int64,
            currency: String,
            id: String,
            livemode: Bool,
            metadata: [String: String],
            object: Stripe.Topup.Object,
            status: Stripe.Topup.Status,
            balanceTransaction: Stripe.Expandable<Stripe.BalanceTransaction>?,
            description: String?,
            expectedAvailabilityDate: Int64?,
            failureCode: String?,
            failureMessage: String?,
            initiatedBy: Stripe.Topup.InitiatedBy?,
            paymentMethod: Stripe.Expandable<Stripe.PaymentMethod>?,
            paymentMethodOptions: Stripe.TopupResourcePaymentMethodOptions?,
            source: Stripe.Indirect<Stripe.Source>?,
            statementDescriptor: String?,
            transferGroup: String?
        ) {
            self.amount = amount
            self.created = created
            self.currency = currency
            self.id = id
            self.livemode = livemode
            self.metadata = metadata
            self.object = object
            self.status = status
            self.balanceTransaction = balanceTransaction
            self.description = description
            self.expectedAvailabilityDate = expectedAvailabilityDate
            self.failureCode = failureCode
            self.failureMessage = failureMessage
            self.initiatedBy = initiatedBy
            self.paymentMethod = paymentMethod
            self.paymentMethodOptions = paymentMethodOptions
            self.source = source
            self.statementDescriptor = statementDescriptor
            self.transferGroup = transferGroup
        }
    }
}

extension Stripe.Topup.InitiatedBy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "stripe": .stripe
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stripe: "stripe"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension Stripe.Topup.Object {
    public var description: String { rawValue }
}

extension Stripe.Topup.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "canceled": .canceled
            case "failed": .failed
            case "pending": .pending
            case "reversed": .reversed
            case "succeeded": .succeeded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .canceled: "canceled"
        case .failed: "failed"
        case .pending: "pending"
        case .reversed: "reversed"
        case .succeeded: "succeeded"
        case .other(let value): value
        }
    }
}

extension Stripe.Topup {
    public enum InitiatedBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stripe
        case user
        case other(String)
    }
}

extension Stripe.Topup {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case topup
    }
}

extension Stripe.Topup {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case canceled
        case failed
        case pending
        case reversed
        case succeeded
        case other(String)
    }
}
