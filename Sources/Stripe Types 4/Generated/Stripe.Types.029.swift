public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2MoneyManagementOutboundPayment: Hashable, Sendable, JSON.Coded {
        public var amount: Stripe.V2MoneyManagementOutboundPayment.Amount
        public var cancelable: Bool
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var from: Stripe.V2MoneyManagementOutboundPayment.From
        public var id: String
        public var livemode: Bool
        public let object: Stripe.V2MoneyManagementOutboundPayment.Object
        public var recipientNotification: Stripe.V2MoneyManagementOutboundPayment.RecipientNotification
        public var statementDescriptor: String
        public var status: Stripe.V2MoneyManagementOutboundPayment.Status
        public var to: Stripe.V2MoneyManagementOutboundPayment.To
        public var description: String?
        public var expectedArrivalDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var metadata: [String: String]?
        public var payoutIntent: String?
        public var recipientVerification: String?
        public var statusDetails: Stripe.V2MoneyManagementOutboundPayment.StatusDetails?
        public var statusTransitions: Stripe.V2MoneyManagementOutboundPayment.StatusTransitions?
        public var trackingDetails: Stripe.V2MoneyManagementOutboundPayment.TrackingDetails?

        @inline(never)
        public init(
            amount: Stripe.V2MoneyManagementOutboundPayment.Amount,
            cancelable: Bool,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            from: Stripe.V2MoneyManagementOutboundPayment.From,
            id: String,
            livemode: Bool,
            recipientNotification: Stripe.V2MoneyManagementOutboundPayment.RecipientNotification,
            statementDescriptor: String,
            status: Stripe.V2MoneyManagementOutboundPayment.Status,
            to: Stripe.V2MoneyManagementOutboundPayment.To,
            description: String? = nil,
            expectedArrivalDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            metadata: [String: String]? = nil,
            payoutIntent: String? = nil,
            recipientVerification: String? = nil,
            statusDetails: Stripe.V2MoneyManagementOutboundPayment.StatusDetails? = nil,
            statusTransitions: Stripe.V2MoneyManagementOutboundPayment.StatusTransitions? = nil,
            trackingDetails: Stripe.V2MoneyManagementOutboundPayment.TrackingDetails? = nil
        ) {
            self.amount = amount
            self.cancelable = cancelable
            self.created = created
            self.from = from
            self.id = id
            self.livemode = livemode
            self.recipientNotification = recipientNotification
            self.statementDescriptor = statementDescriptor
            self.status = status
            self.to = to
            self.description = description
            self.expectedArrivalDate = expectedArrivalDate
            self.metadata = metadata
            self.payoutIntent = payoutIntent
            self.recipientVerification = recipientVerification
            self.statusDetails = statusDetails
            self.statusTransitions = statusTransitions
            self.trackingDetails = trackingDetails
            self.object = .v2MoneyManagementOutboundPayment
        }

        private init(
            amount: Stripe.V2MoneyManagementOutboundPayment.Amount,
            cancelable: Bool,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            from: Stripe.V2MoneyManagementOutboundPayment.From,
            id: String,
            livemode: Bool,
            object: Stripe.V2MoneyManagementOutboundPayment.Object,
            recipientNotification: Stripe.V2MoneyManagementOutboundPayment.RecipientNotification,
            statementDescriptor: String,
            status: Stripe.V2MoneyManagementOutboundPayment.Status,
            to: Stripe.V2MoneyManagementOutboundPayment.To,
            description: String?,
            expectedArrivalDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            metadata: [String: String]?,
            payoutIntent: String?,
            recipientVerification: String?,
            statusDetails: Stripe.V2MoneyManagementOutboundPayment.StatusDetails?,
            statusTransitions: Stripe.V2MoneyManagementOutboundPayment.StatusTransitions?,
            trackingDetails: Stripe.V2MoneyManagementOutboundPayment.TrackingDetails?
        ) {
            self.amount = amount
            self.cancelable = cancelable
            self.created = created
            self.from = from
            self.id = id
            self.livemode = livemode
            self.object = object
            self.recipientNotification = recipientNotification
            self.statementDescriptor = statementDescriptor
            self.status = status
            self.to = to
            self.description = description
            self.expectedArrivalDate = expectedArrivalDate
            self.metadata = metadata
            self.payoutIntent = payoutIntent
            self.recipientVerification = recipientVerification
            self.statusDetails = statusDetails
            self.statusTransitions = statusTransitions
            self.trackingDetails = trackingDetails
        }
    }
}

extension Stripe.V2MoneyManagementOutboundPayment.From {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Debited: Hashable, Sendable, JSON.Coded {
        public var currency: String
        public var value: Int64

        public init(currency: String, value: Int64) {
            self.currency = currency
            self.value = value
        }
    }
}

extension Stripe.V2MoneyManagementOutboundPayment.Object {
    public var description: String { rawValue }
}

extension Stripe.V2MoneyManagementOutboundPayment.RecipientNotification.Setting {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "configured": .configured
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .configured: "configured"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension Stripe.V2MoneyManagementOutboundPayment.RecipientNotification {
    public enum Setting: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case configured
        case none
        case other(String)
    }
}

extension Stripe.V2MoneyManagementOutboundPayment.Status {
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

extension Stripe.V2MoneyManagementOutboundPayment.StatusDetails.Failed.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fx_rate_drift_exceeded_after_review": .fxRateDriftExceededAfterReview
            case "payout_method_amount_limit_exceeded": .payoutMethodAmountLimitExceeded
            case "payout_method_declined": .payoutMethodDeclined
            case "payout_method_does_not_exist": .payoutMethodDoesNotExist
            case "payout_method_expired": .payoutMethodExpired
            case "payout_method_unsupported": .payoutMethodUnsupported
            case "payout_method_usage_frequency_limit_exceeded": .payoutMethodUsageFrequencyLimitExceeded
            case "review_rejected": .reviewRejected
            case "unknown_failure": .unknownFailure
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fxRateDriftExceededAfterReview: "fx_rate_drift_exceeded_after_review"
        case .payoutMethodAmountLimitExceeded: "payout_method_amount_limit_exceeded"
        case .payoutMethodDeclined: "payout_method_declined"
        case .payoutMethodDoesNotExist: "payout_method_does_not_exist"
        case .payoutMethodExpired: "payout_method_expired"
        case .payoutMethodUnsupported: "payout_method_unsupported"
        case .payoutMethodUsageFrequencyLimitExceeded: "payout_method_usage_frequency_limit_exceeded"
        case .reviewRejected: "review_rejected"
        case .unknownFailure: "unknown_failure"
        case .other(let value): value
        }
    }
}

extension Stripe.V2MoneyManagementOutboundPayment.StatusDetails.Failed {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fxRateDriftExceededAfterReview
        case payoutMethodAmountLimitExceeded
        case payoutMethodDeclined
        case payoutMethodDoesNotExist
        case payoutMethodExpired
        case payoutMethodUnsupported
        case payoutMethodUsageFrequencyLimitExceeded
        case reviewRejected
        case unknownFailure
        case other(String)
    }
}

extension Stripe.V2MoneyManagementOutboundPayment.StatusDetails.Processing.Reason {
    public var description: String { rawValue }
}

extension Stripe.V2MoneyManagementOutboundPayment.StatusDetails.Processing {
    public enum Reason: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case underReview = "under_review"
    }
}

extension Stripe.V2MoneyManagementOutboundPayment.StatusDetails.Returned.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "payout_method_canceled_by_customer": .payoutMethodCanceledByCustomer
            case "payout_method_closed": .payoutMethodClosed
            case "payout_method_currency_unsupported": .payoutMethodCurrencyUnsupported
            case "payout_method_does_not_exist": .payoutMethodDoesNotExist
            case "payout_method_holder_address_incorrect": .payoutMethodHolderAddressIncorrect
            case "payout_method_holder_details_incorrect": .payoutMethodHolderDetailsIncorrect
            case "payout_method_holder_name_incorrect": .payoutMethodHolderNameIncorrect
            case "payout_method_invalid_account_number": .payoutMethodInvalidAccountNumber
            case "payout_method_restricted": .payoutMethodRestricted
            case "recalled": .recalled
            case "unknown_failure": .unknownFailure
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .payoutMethodCanceledByCustomer: "payout_method_canceled_by_customer"
        case .payoutMethodClosed: "payout_method_closed"
        case .payoutMethodCurrencyUnsupported: "payout_method_currency_unsupported"
        case .payoutMethodDoesNotExist: "payout_method_does_not_exist"
        case .payoutMethodHolderAddressIncorrect: "payout_method_holder_address_incorrect"
        case .payoutMethodHolderDetailsIncorrect: "payout_method_holder_details_incorrect"
        case .payoutMethodHolderNameIncorrect: "payout_method_holder_name_incorrect"
        case .payoutMethodInvalidAccountNumber: "payout_method_invalid_account_number"
        case .payoutMethodRestricted: "payout_method_restricted"
        case .recalled: "recalled"
        case .unknownFailure: "unknown_failure"
        case .other(let value): value
        }
    }
}

extension Stripe.V2MoneyManagementOutboundPayment.StatusDetails.Returned {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case payoutMethodCanceledByCustomer
        case payoutMethodClosed
        case payoutMethodCurrencyUnsupported
        case payoutMethodDoesNotExist
        case payoutMethodHolderAddressIncorrect
        case payoutMethodHolderDetailsIncorrect
        case payoutMethodHolderNameIncorrect
        case payoutMethodInvalidAccountNumber
        case payoutMethodRestricted
        case recalled
        case unknownFailure
        case other(String)
    }
}

extension Stripe.V2MoneyManagementOutboundPayment.StatusDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Failed: Hashable, Sendable, JSON.Coded {
        public var reason: Stripe.V2MoneyManagementOutboundPayment.StatusDetails.Failed.Reason

        public init(reason: Stripe.V2MoneyManagementOutboundPayment.StatusDetails.Failed.Reason) {
            self.reason = reason
        }
    }
}

extension Stripe.V2MoneyManagementOutboundPayment.StatusDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Processing: Hashable, Sendable, JSON.Coded {
        public let reason: Stripe.V2MoneyManagementOutboundPayment.StatusDetails.Processing.Reason

        public init() {
            self.reason = .underReview
        }

        private init(reason: Stripe.V2MoneyManagementOutboundPayment.StatusDetails.Processing.Reason) {
            self.reason = reason
        }
    }
}

extension Stripe.V2MoneyManagementOutboundPayment.StatusDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Returned: Hashable, Sendable, JSON.Coded {
        public var reason: Stripe.V2MoneyManagementOutboundPayment.StatusDetails.Returned.Reason

        public init(reason: Stripe.V2MoneyManagementOutboundPayment.StatusDetails.Returned.Reason) {
            self.reason = reason
        }
    }
}

extension Stripe.V2MoneyManagementOutboundPayment.To.PayoutMethodOptions.BankAccount.PreferredNetworkOptions.Ach.Submission {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "next_day": .nextDay
            case "same_day": .sameDay
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .nextDay: "next_day"
        case .sameDay: "same_day"
        case .other(let value): value
        }
    }
}

extension Stripe.V2MoneyManagementOutboundPayment.To.PayoutMethodOptions.BankAccount.PreferredNetworkOptions.Ach {
    public enum Submission: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case nextDay
        case sameDay
        case other(String)
    }
}

extension Stripe.V2MoneyManagementOutboundPayment.To.PayoutMethodOptions.BankAccount.PreferredNetworkOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ach: Hashable, Sendable, JSON.Coded {
        public var submission: Stripe.V2MoneyManagementOutboundPayment.To.PayoutMethodOptions.BankAccount.PreferredNetworkOptions.Ach.Submission?
        public var transactionPurpose: String?

        public init(submission: Stripe.V2MoneyManagementOutboundPayment.To.PayoutMethodOptions.BankAccount.PreferredNetworkOptions.Ach.Submission? = nil, transactionPurpose: String? = nil) {
            self.submission = submission
            self.transactionPurpose = transactionPurpose
        }
    }
}

extension Stripe.V2MoneyManagementOutboundPayment.To.PayoutMethodOptions.BankAccount.PreferredNetworks {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ach": .ach
            case "fedwire": .fedwire
            case "fps": .fps
            case "rtp": .rtp
            case "sepa": .sepa
            case "sepa_instant": .sepaInstant
            case "swift": .swift
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ach: "ach"
        case .fedwire: "fedwire"
        case .fps: "fps"
        case .rtp: "rtp"
        case .sepa: "sepa"
        case .sepaInstant: "sepa_instant"
        case .swift: "swift"
        case .other(let value): value
        }
    }
}

extension Stripe.V2MoneyManagementOutboundPayment.To.PayoutMethodOptions.BankAccount {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreferredNetworkOptions: Hashable, Sendable, JSON.Coded {
        public var ach: Stripe.V2MoneyManagementOutboundPayment.To.PayoutMethodOptions.BankAccount.PreferredNetworkOptions.Ach?

        public init(ach: Stripe.V2MoneyManagementOutboundPayment.To.PayoutMethodOptions.BankAccount.PreferredNetworkOptions.Ach? = nil) {
            self.ach = ach
        }
    }
}

extension Stripe.V2MoneyManagementOutboundPayment.To.PayoutMethodOptions.BankAccount {
    public enum PreferredNetworks: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ach
        case fedwire
        case fps
        case rtp
        case sepa
        case sepaInstant
        case swift
        case other(String)
    }
}

extension Stripe.V2MoneyManagementOutboundPayment.To.PayoutMethodOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BankAccount: Hashable, Sendable, JSON.Coded {
        public var preferredNetworkOptions: Stripe.V2MoneyManagementOutboundPayment.To.PayoutMethodOptions.BankAccount.PreferredNetworkOptions?
        public var preferredNetworks: [Stripe.V2MoneyManagementOutboundPayment.To.PayoutMethodOptions.BankAccount.PreferredNetworks]?

        public init(
            preferredNetworkOptions: Stripe.V2MoneyManagementOutboundPayment.To.PayoutMethodOptions.BankAccount.PreferredNetworkOptions? = nil,
            preferredNetworks: [Stripe.V2MoneyManagementOutboundPayment.To.PayoutMethodOptions.BankAccount.PreferredNetworks]? = nil
        ) {
            self.preferredNetworkOptions = preferredNetworkOptions
            self.preferredNetworks = preferredNetworks
        }
    }
}

extension Stripe.V2MoneyManagementOutboundPayment.To {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Credited: Hashable, Sendable, JSON.Coded {
        public var currency: String
        public var value: Int64

        public init(currency: String, value: Int64) {
            self.currency = currency
            self.value = value
        }
    }
}

extension Stripe.V2MoneyManagementOutboundPayment.To {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayoutMethodOptions: Hashable, Sendable, JSON.Coded {
        public var bankAccount: Stripe.V2MoneyManagementOutboundPayment.To.PayoutMethodOptions.BankAccount?

        public init(bankAccount: Stripe.V2MoneyManagementOutboundPayment.To.PayoutMethodOptions.BankAccount? = nil) {
            self.bankAccount = bankAccount
        }
    }
}

extension Stripe.V2MoneyManagementOutboundPayment.TrackingDetails.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "supported": .supported
            case "unsupported": .unsupported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .supported: "supported"
        case .unsupported: "unsupported"
        case .other(let value): value
        }
    }
}

extension Stripe.V2MoneyManagementOutboundPayment.TrackingDetails.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bank_account": .bankAccount
            case "card": .card
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bankAccount: "bank_account"
        case .card: "card"
        case .other(let value): value
        }
    }
}

extension Stripe.V2MoneyManagementOutboundPayment.TrackingDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BankAccount: Hashable, Sendable, JSON.Coded {
        public var traceId: String?

        public init(traceId: String? = nil) {
            self.traceId = traceId
        }
    }
}

extension Stripe.V2MoneyManagementOutboundPayment.TrackingDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Card: Hashable, Sendable, JSON.Coded {
        public var retrievalReference: String?

        public init(retrievalReference: String? = nil) {
            self.retrievalReference = retrievalReference
        }
    }
}

extension Stripe.V2MoneyManagementOutboundPayment.TrackingDetails {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case supported
        case unsupported
        case other(String)
    }
}

extension Stripe.V2MoneyManagementOutboundPayment.TrackingDetails {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bankAccount
        case card
        case other(String)
    }
}

extension Stripe.V2MoneyManagementOutboundPayment {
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

extension Stripe.V2MoneyManagementOutboundPayment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct From: Hashable, Sendable, JSON.Coded {
        public var debited: Stripe.V2MoneyManagementOutboundPayment.From.Debited
        public var financialAccount: String

        public init(debited: Stripe.V2MoneyManagementOutboundPayment.From.Debited, financialAccount: String) {
            self.debited = debited
            self.financialAccount = financialAccount
        }
    }
}

extension Stripe.V2MoneyManagementOutboundPayment {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case v2MoneyManagementOutboundPayment = "v2.money_management.outbound_payment"
    }
}

extension Stripe.V2MoneyManagementOutboundPayment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecipientNotification: Hashable, Sendable, JSON.Coded {
        public var setting: Stripe.V2MoneyManagementOutboundPayment.RecipientNotification.Setting

        public init(setting: Stripe.V2MoneyManagementOutboundPayment.RecipientNotification.Setting) {
            self.setting = setting
        }
    }
}

extension Stripe.V2MoneyManagementOutboundPayment {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case canceled
        case failed
        case posted
        case processing
        case returned
        case other(String)
    }
}

extension Stripe.V2MoneyManagementOutboundPayment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusDetails: Hashable, Sendable, JSON.Coded {
        public var failed: Stripe.V2MoneyManagementOutboundPayment.StatusDetails.Failed?
        public var processing: Stripe.V2MoneyManagementOutboundPayment.StatusDetails.Processing?
        public var returned: Stripe.V2MoneyManagementOutboundPayment.StatusDetails.Returned?

        public init(
            failed: Stripe.V2MoneyManagementOutboundPayment.StatusDetails.Failed? = nil,
            processing: Stripe.V2MoneyManagementOutboundPayment.StatusDetails.Processing? = nil,
            returned: Stripe.V2MoneyManagementOutboundPayment.StatusDetails.Returned? = nil
        ) {
            self.failed = failed
            self.processing = processing
            self.returned = returned
        }
    }
}

extension Stripe.V2MoneyManagementOutboundPayment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusTransitions: Hashable, Sendable, JSON.Coded {
        public var canceledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var failedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var postedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var returnedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            canceledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            failedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            postedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            returnedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.canceledAt = canceledAt
            self.failedAt = failedAt
            self.postedAt = postedAt
            self.returnedAt = returnedAt
        }
    }
}

extension Stripe.V2MoneyManagementOutboundPayment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct To: Hashable, Sendable, JSON.Coded {
        public var credited: Stripe.V2MoneyManagementOutboundPayment.To.Credited
        public var recipient: String
        public var payoutMethod: String?
        public var payoutMethodOptions: Stripe.V2MoneyManagementOutboundPayment.To.PayoutMethodOptions?

        public init(
            credited: Stripe.V2MoneyManagementOutboundPayment.To.Credited,
            recipient: String,
            payoutMethod: String? = nil,
            payoutMethodOptions: Stripe.V2MoneyManagementOutboundPayment.To.PayoutMethodOptions? = nil
        ) {
            self.credited = credited
            self.recipient = recipient
            self.payoutMethod = payoutMethod
            self.payoutMethodOptions = payoutMethodOptions
        }
    }
}

extension Stripe.V2MoneyManagementOutboundPayment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrackingDetails: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2MoneyManagementOutboundPayment.TrackingDetails.Status
        public var type: Stripe.V2MoneyManagementOutboundPayment.TrackingDetails.TypeValue
        public var bankAccount: Stripe.V2MoneyManagementOutboundPayment.TrackingDetails.BankAccount?
        public var card: Stripe.V2MoneyManagementOutboundPayment.TrackingDetails.Card?

        public init(
            status: Stripe.V2MoneyManagementOutboundPayment.TrackingDetails.Status,
            type: Stripe.V2MoneyManagementOutboundPayment.TrackingDetails.TypeValue,
            bankAccount: Stripe.V2MoneyManagementOutboundPayment.TrackingDetails.BankAccount? = nil,
            card: Stripe.V2MoneyManagementOutboundPayment.TrackingDetails.Card? = nil
        ) {
            self.status = status
            self.type = type
            self.bankAccount = bankAccount
            self.card = card
        }
    }
}
