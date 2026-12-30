public import Coder
import Form_IETF_RFC_3339
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2MoneyManagementPayoutIntent: Hashable, Sendable, JSON.Coded {
        public var amount: Stripe.V2MoneyManagementPayoutIntent.Amount
        public var confirmationMethod: Stripe.V2MoneyManagementPayoutIntent.ConfirmationMethod
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var from: Stripe.V2MoneyManagementPayoutIntent.From
        public var id: String
        public var livemode: Bool
        public let object: Stripe.V2MoneyManagementPayoutIntent.Object
        public var status: Stripe.V2MoneyManagementPayoutIntent.Status
        public var to: Stripe.V2MoneyManagementPayoutIntent.To
        public var description: String?
        public var estimatedFees: [Stripe.V2MoneyManagementPayoutIntent.EstimatedFees]?
        public var fxQuote: Stripe.V2MoneyManagementPayoutIntent.FxQuote?
        public var latestPayout: Stripe.V2MoneyManagementPayoutIntent.LatestPayout?
        public var metadata: [String: String]?
        public var nextAction: Stripe.V2MoneyManagementPayoutIntent.NextAction?
        public var recipientNotification: Stripe.V2MoneyManagementPayoutIntent.RecipientNotification?
        public var recipientVerification: Stripe.V2MoneyManagementPayoutIntent.RecipientVerification?
        public var scheduleOptions: Stripe.V2MoneyManagementPayoutIntent.ScheduleOptions?
        public var statementDescriptor: String?
        public var statusTransitions: Stripe.V2MoneyManagementPayoutIntent.StatusTransitions?

        @inline(never)
        public init(
            amount: Stripe.V2MoneyManagementPayoutIntent.Amount,
            confirmationMethod: Stripe.V2MoneyManagementPayoutIntent.ConfirmationMethod,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            from: Stripe.V2MoneyManagementPayoutIntent.From,
            id: String,
            livemode: Bool,
            status: Stripe.V2MoneyManagementPayoutIntent.Status,
            to: Stripe.V2MoneyManagementPayoutIntent.To,
            description: String? = nil,
            estimatedFees: [Stripe.V2MoneyManagementPayoutIntent.EstimatedFees]? = nil,
            fxQuote: Stripe.V2MoneyManagementPayoutIntent.FxQuote? = nil,
            latestPayout: Stripe.V2MoneyManagementPayoutIntent.LatestPayout? = nil,
            metadata: [String: String]? = nil,
            nextAction: Stripe.V2MoneyManagementPayoutIntent.NextAction? = nil,
            recipientNotification: Stripe.V2MoneyManagementPayoutIntent.RecipientNotification? = nil,
            recipientVerification: Stripe.V2MoneyManagementPayoutIntent.RecipientVerification? = nil,
            scheduleOptions: Stripe.V2MoneyManagementPayoutIntent.ScheduleOptions? = nil,
            statementDescriptor: String? = nil,
            statusTransitions: Stripe.V2MoneyManagementPayoutIntent.StatusTransitions? = nil
        ) {
            self.amount = amount
            self.confirmationMethod = confirmationMethod
            self.created = created
            self.from = from
            self.id = id
            self.livemode = livemode
            self.status = status
            self.to = to
            self.description = description
            self.estimatedFees = estimatedFees
            self.fxQuote = fxQuote
            self.latestPayout = latestPayout
            self.metadata = metadata
            self.nextAction = nextAction
            self.recipientNotification = recipientNotification
            self.recipientVerification = recipientVerification
            self.scheduleOptions = scheduleOptions
            self.statementDescriptor = statementDescriptor
            self.statusTransitions = statusTransitions
            self.object = .v2MoneyManagementPayoutIntent
        }

        private init(
            amount: Stripe.V2MoneyManagementPayoutIntent.Amount,
            confirmationMethod: Stripe.V2MoneyManagementPayoutIntent.ConfirmationMethod,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            from: Stripe.V2MoneyManagementPayoutIntent.From,
            id: String,
            livemode: Bool,
            object: Stripe.V2MoneyManagementPayoutIntent.Object,
            status: Stripe.V2MoneyManagementPayoutIntent.Status,
            to: Stripe.V2MoneyManagementPayoutIntent.To,
            description: String?,
            estimatedFees: [Stripe.V2MoneyManagementPayoutIntent.EstimatedFees]?,
            fxQuote: Stripe.V2MoneyManagementPayoutIntent.FxQuote?,
            latestPayout: Stripe.V2MoneyManagementPayoutIntent.LatestPayout?,
            metadata: [String: String]?,
            nextAction: Stripe.V2MoneyManagementPayoutIntent.NextAction?,
            recipientNotification: Stripe.V2MoneyManagementPayoutIntent.RecipientNotification?,
            recipientVerification: Stripe.V2MoneyManagementPayoutIntent.RecipientVerification?,
            scheduleOptions: Stripe.V2MoneyManagementPayoutIntent.ScheduleOptions?,
            statementDescriptor: String?,
            statusTransitions: Stripe.V2MoneyManagementPayoutIntent.StatusTransitions?
        ) {
            self.amount = amount
            self.confirmationMethod = confirmationMethod
            self.created = created
            self.from = from
            self.id = id
            self.livemode = livemode
            self.object = object
            self.status = status
            self.to = to
            self.description = description
            self.estimatedFees = estimatedFees
            self.fxQuote = fxQuote
            self.latestPayout = latestPayout
            self.metadata = metadata
            self.nextAction = nextAction
            self.recipientNotification = recipientNotification
            self.recipientVerification = recipientVerification
            self.scheduleOptions = scheduleOptions
            self.statementDescriptor = statementDescriptor
            self.statusTransitions = statusTransitions
        }
    }
}

extension Stripe.V2MoneyManagementPayoutIntent.ConfirmationMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "automatic": .automatic
            case "manual": .manual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .automatic: "automatic"
        case .manual: "manual"
        case .other(let value): value
        }
    }
}

extension Stripe.V2MoneyManagementPayoutIntent.EstimatedFees.NetworkFeeDetails.Network {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ach": .ach
            case "fedwire": .fedwire
            case "fps": .fps
            case "local": .local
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
        case .local: "local"
        case .rtp: "rtp"
        case .sepa: "sepa"
        case .sepaInstant: "sepa_instant"
        case .swift: "swift"
        case .other(let value): value
        }
    }
}

extension Stripe.V2MoneyManagementPayoutIntent.EstimatedFees.NetworkFeeDetails.NetworkOptions.Ach.Submission {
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

extension Stripe.V2MoneyManagementPayoutIntent.EstimatedFees.NetworkFeeDetails.NetworkOptions.Ach {
    public enum Submission: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case nextDay
        case sameDay
        case other(String)
    }
}

extension Stripe.V2MoneyManagementPayoutIntent.EstimatedFees.NetworkFeeDetails.NetworkOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ach: Hashable, Sendable, JSON.Coded {
        public var submission: Stripe.V2MoneyManagementPayoutIntent.EstimatedFees.NetworkFeeDetails.NetworkOptions.Ach.Submission?

        public init(submission: Stripe.V2MoneyManagementPayoutIntent.EstimatedFees.NetworkFeeDetails.NetworkOptions.Ach.Submission? = nil) {
            self.submission = submission
        }
    }
}

extension Stripe.V2MoneyManagementPayoutIntent.EstimatedFees.NetworkFeeDetails {
    public enum Network: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ach
        case fedwire
        case fps
        case local
        case rtp
        case sepa
        case sepaInstant
        case swift
        case other(String)
    }
}

extension Stripe.V2MoneyManagementPayoutIntent.EstimatedFees.NetworkFeeDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NetworkOptions: Hashable, Sendable, JSON.Coded {
        public var ach: Stripe.V2MoneyManagementPayoutIntent.EstimatedFees.NetworkFeeDetails.NetworkOptions.Ach?

        public init(ach: Stripe.V2MoneyManagementPayoutIntent.EstimatedFees.NetworkFeeDetails.NetworkOptions.Ach? = nil) {
            self.ach = ach
        }
    }
}

extension Stripe.V2MoneyManagementPayoutIntent.EstimatedFees.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cross_border_fee": .crossBorderFee
            case "foreign_exchange_fee": .foreignExchangeFee
            case "instant_card_payout_fee": .instantCardPayoutFee
            case "network_fee": .networkFee
            case "next_day_payout_fee": .nextDayPayoutFee
            case "real_time_payout_fee": .realTimePayoutFee
            case "standard_payout_fee": .standardPayoutFee
            case "wire_payout_fee": .wirePayoutFee
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .crossBorderFee: "cross_border_fee"
        case .foreignExchangeFee: "foreign_exchange_fee"
        case .instantCardPayoutFee: "instant_card_payout_fee"
        case .networkFee: "network_fee"
        case .nextDayPayoutFee: "next_day_payout_fee"
        case .realTimePayoutFee: "real_time_payout_fee"
        case .standardPayoutFee: "standard_payout_fee"
        case .wirePayoutFee: "wire_payout_fee"
        case .other(let value): value
        }
    }
}

extension Stripe.V2MoneyManagementPayoutIntent.EstimatedFees {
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

extension Stripe.V2MoneyManagementPayoutIntent.EstimatedFees {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NetworkFeeDetails: Hashable, Sendable, JSON.Coded {
        public var network: Stripe.V2MoneyManagementPayoutIntent.EstimatedFees.NetworkFeeDetails.Network
        public var networkOptions: Stripe.V2MoneyManagementPayoutIntent.EstimatedFees.NetworkFeeDetails.NetworkOptions

        public init(
            network: Stripe.V2MoneyManagementPayoutIntent.EstimatedFees.NetworkFeeDetails.Network,
            networkOptions: Stripe.V2MoneyManagementPayoutIntent.EstimatedFees.NetworkFeeDetails.NetworkOptions
        ) {
            self.network = network
            self.networkOptions = networkOptions
        }
    }
}

extension Stripe.V2MoneyManagementPayoutIntent.EstimatedFees {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxAmount: Hashable, Sendable, JSON.Coded {
        public var currency: String
        public var valueDecimal: String

        public init(currency: String, valueDecimal: String) {
            self.currency = currency
            self.valueDecimal = valueDecimal
        }
    }
}

extension Stripe.V2MoneyManagementPayoutIntent.EstimatedFees {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case crossBorderFee
        case foreignExchangeFee
        case instantCardPayoutFee
        case networkFee
        case nextDayPayoutFee
        case realTimePayoutFee
        case standardPayoutFee
        case wirePayoutFee
        case other(String)
    }
}

extension Stripe.V2MoneyManagementPayoutIntent.From {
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

extension Stripe.V2MoneyManagementPayoutIntent.FxQuote.LockDuration {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "five_minutes": .fiveMinutes
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fiveMinutes: "five_minutes"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension Stripe.V2MoneyManagementPayoutIntent.FxQuote.LockStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "expired": .expired
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .expired: "expired"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension Stripe.V2MoneyManagementPayoutIntent.FxQuote {
    public enum LockDuration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fiveMinutes
        case none
        case other(String)
    }
}

extension Stripe.V2MoneyManagementPayoutIntent.FxQuote {
    public enum LockStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case expired
        case none
        case other(String)
    }
}

extension Stripe.V2MoneyManagementPayoutIntent.FxQuote {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rates: Hashable, Sendable, JSON.Coded {
        public var exchangeRate: String

        public init(exchangeRate: String) {
            self.exchangeRate = exchangeRate
        }
    }
}

extension Stripe.V2MoneyManagementPayoutIntent.LatestPayout.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "outbound_payment": .outboundPayment
            case "outbound_transfer": .outboundTransfer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .outboundPayment: "outbound_payment"
        case .outboundTransfer: "outbound_transfer"
        case .other(let value): value
        }
    }
}

extension Stripe.V2MoneyManagementPayoutIntent.LatestPayout {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case outboundPayment
        case outboundTransfer
        case other(String)
    }
}

extension Stripe.V2MoneyManagementPayoutIntent.NextAction.Confirm.FieldsToReview {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "estimated_fees": .estimatedFees
            case "fx_quote": .fxQuote
            case "recipient_verification": .recipientVerification
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .estimatedFees: "estimated_fees"
        case .fxQuote: "fx_quote"
        case .recipientVerification: "recipient_verification"
        case .other(let value): value
        }
    }
}

extension Stripe.V2MoneyManagementPayoutIntent.NextAction.Confirm.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "automatically_required": .automaticallyRequired
            case "manually_requested": .manuallyRequested
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .automaticallyRequired: "automatically_required"
        case .manuallyRequested: "manually_requested"
        case .other(let value): value
        }
    }
}

extension Stripe.V2MoneyManagementPayoutIntent.NextAction.Confirm {
    public enum FieldsToReview: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case estimatedFees
        case fxQuote
        case recipientVerification
        case other(String)
    }
}

extension Stripe.V2MoneyManagementPayoutIntent.NextAction.Confirm {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case automaticallyRequired
        case manuallyRequested
        case other(String)
    }
}

extension Stripe.V2MoneyManagementPayoutIntent.NextAction.HandleFailure.FailureReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "account_not_configured_as_recipient": .accountNotConfiguredAsRecipient
            case "fx_rate_drift_exceeded_after_review": .fxRateDriftExceededAfterReview
            case "insufficient_funds": .insufficientFunds
            case "payout_method_account_type_incorrect": .payoutMethodAccountTypeIncorrect
            case "payout_method_amount_limit_exceeded": .payoutMethodAmountLimitExceeded
            case "payout_method_canceled_by_customer": .payoutMethodCanceledByCustomer
            case "payout_method_closed": .payoutMethodClosed
            case "payout_method_currency_unsupported": .payoutMethodCurrencyUnsupported
            case "payout_method_declined": .payoutMethodDeclined
            case "payout_method_does_not_exist": .payoutMethodDoesNotExist
            case "payout_method_expired": .payoutMethodExpired
            case "payout_method_holder_address_incorrect": .payoutMethodHolderAddressIncorrect
            case "payout_method_holder_details_incorrect": .payoutMethodHolderDetailsIncorrect
            case "payout_method_holder_name_incorrect": .payoutMethodHolderNameIncorrect
            case "payout_method_invalid": .payoutMethodInvalid
            case "payout_method_invalid_account_number": .payoutMethodInvalidAccountNumber
            case "payout_method_restricted": .payoutMethodRestricted
            case "payout_method_unsupported": .payoutMethodUnsupported
            case "payout_method_usage_frequency_limit_exceeded": .payoutMethodUsageFrequencyLimitExceeded
            case "recalled": .recalled
            case "recipient_capability_not_active": .recipientCapabilityNotActive
            case "review_rejected": .reviewRejected
            case "transaction_limit_exceeded": .transactionLimitExceeded
            case "unknown_failure": .unknownFailure
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accountNotConfiguredAsRecipient: "account_not_configured_as_recipient"
        case .fxRateDriftExceededAfterReview: "fx_rate_drift_exceeded_after_review"
        case .insufficientFunds: "insufficient_funds"
        case .payoutMethodAccountTypeIncorrect: "payout_method_account_type_incorrect"
        case .payoutMethodAmountLimitExceeded: "payout_method_amount_limit_exceeded"
        case .payoutMethodCanceledByCustomer: "payout_method_canceled_by_customer"
        case .payoutMethodClosed: "payout_method_closed"
        case .payoutMethodCurrencyUnsupported: "payout_method_currency_unsupported"
        case .payoutMethodDeclined: "payout_method_declined"
        case .payoutMethodDoesNotExist: "payout_method_does_not_exist"
        case .payoutMethodExpired: "payout_method_expired"
        case .payoutMethodHolderAddressIncorrect: "payout_method_holder_address_incorrect"
        case .payoutMethodHolderDetailsIncorrect: "payout_method_holder_details_incorrect"
        case .payoutMethodHolderNameIncorrect: "payout_method_holder_name_incorrect"
        case .payoutMethodInvalid: "payout_method_invalid"
        case .payoutMethodInvalidAccountNumber: "payout_method_invalid_account_number"
        case .payoutMethodRestricted: "payout_method_restricted"
        case .payoutMethodUnsupported: "payout_method_unsupported"
        case .payoutMethodUsageFrequencyLimitExceeded: "payout_method_usage_frequency_limit_exceeded"
        case .recalled: "recalled"
        case .recipientCapabilityNotActive: "recipient_capability_not_active"
        case .reviewRejected: "review_rejected"
        case .transactionLimitExceeded: "transaction_limit_exceeded"
        case .unknownFailure: "unknown_failure"
        case .other(let value): value
        }
    }
}

extension Stripe.V2MoneyManagementPayoutIntent.NextAction.HandleFailure {
    public enum FailureReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accountNotConfiguredAsRecipient
        case fxRateDriftExceededAfterReview
        case insufficientFunds
        case payoutMethodAccountTypeIncorrect
        case payoutMethodAmountLimitExceeded
        case payoutMethodCanceledByCustomer
        case payoutMethodClosed
        case payoutMethodCurrencyUnsupported
        case payoutMethodDeclined
        case payoutMethodDoesNotExist
        case payoutMethodExpired
        case payoutMethodHolderAddressIncorrect
        case payoutMethodHolderDetailsIncorrect
        case payoutMethodHolderNameIncorrect
        case payoutMethodInvalid
        case payoutMethodInvalidAccountNumber
        case payoutMethodRestricted
        case payoutMethodUnsupported
        case payoutMethodUsageFrequencyLimitExceeded
        case recalled
        case recipientCapabilityNotActive
        case reviewRejected
        case transactionLimitExceeded
        case unknownFailure
        case other(String)
    }
}

extension Stripe.V2MoneyManagementPayoutIntent.NextAction.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "confirm": .confirm
            case "handle_failure": .handleFailure
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .confirm: "confirm"
        case .handleFailure: "handle_failure"
        case .other(let value): value
        }
    }
}

extension Stripe.V2MoneyManagementPayoutIntent.NextAction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Confirm: Hashable, Sendable, JSON.Coded {
        public var reason: Stripe.V2MoneyManagementPayoutIntent.NextAction.Confirm.Reason
        public var fieldsToReview: [Stripe.V2MoneyManagementPayoutIntent.NextAction.Confirm.FieldsToReview]?

        public init(reason: Stripe.V2MoneyManagementPayoutIntent.NextAction.Confirm.Reason, fieldsToReview: [Stripe.V2MoneyManagementPayoutIntent.NextAction.Confirm.FieldsToReview]? = nil) {
            self.reason = reason
            self.fieldsToReview = fieldsToReview
        }
    }
}

extension Stripe.V2MoneyManagementPayoutIntent.NextAction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HandleFailure: Hashable, Sendable, JSON.Coded {
        public var failureReason: Stripe.V2MoneyManagementPayoutIntent.NextAction.HandleFailure.FailureReason
        public var failureMessage: String?

        public init(failureReason: Stripe.V2MoneyManagementPayoutIntent.NextAction.HandleFailure.FailureReason, failureMessage: String? = nil) {
            self.failureReason = failureReason
            self.failureMessage = failureMessage
        }
    }
}

extension Stripe.V2MoneyManagementPayoutIntent.NextAction {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case confirm
        case handleFailure
        case other(String)
    }
}

extension Stripe.V2MoneyManagementPayoutIntent.Object {
    public var description: String { rawValue }
}

extension Stripe.V2MoneyManagementPayoutIntent.RecipientNotification.Setting {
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

extension Stripe.V2MoneyManagementPayoutIntent.RecipientNotification {
    public enum Setting: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case configured
        case none
        case other(String)
    }
}

extension Stripe.V2MoneyManagementPayoutIntent.RecipientVerification.MatchResult {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "close_match": .closeMatch
            case "match": .match
            case "no_match": .noMatch
            case "unavailable": .unavailable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .closeMatch: "close_match"
        case .match: "match"
        case .noMatch: "no_match"
        case .unavailable: "unavailable"
        case .other(let value): value
        }
    }
}

extension Stripe.V2MoneyManagementPayoutIntent.RecipientVerification.MatchResultDetails.MatchedBusinessType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "business": .business
            case "personal": .personal
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .business: "business"
        case .personal: "personal"
        case .other(let value): value
        }
    }
}

extension Stripe.V2MoneyManagementPayoutIntent.RecipientVerification.MatchResultDetails.ProvidedBusinessType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "business": .business
            case "personal": .personal
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .business: "business"
        case .personal: "personal"
        case .other(let value): value
        }
    }
}

extension Stripe.V2MoneyManagementPayoutIntent.RecipientVerification.MatchResultDetails {
    public enum MatchedBusinessType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case business
        case personal
        case other(String)
    }
}

extension Stripe.V2MoneyManagementPayoutIntent.RecipientVerification.MatchResultDetails {
    public enum ProvidedBusinessType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case business
        case personal
        case other(String)
    }
}

extension Stripe.V2MoneyManagementPayoutIntent.RecipientVerification {
    public enum MatchResult: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case closeMatch
        case match
        case noMatch
        case unavailable
        case other(String)
    }
}

extension Stripe.V2MoneyManagementPayoutIntent.RecipientVerification {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MatchResultDetails: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var providedName: String
        public var matchedBusinessType: Stripe.V2MoneyManagementPayoutIntent.RecipientVerification.MatchResultDetails.MatchedBusinessType?
        public var matchedName: String?
        public var providedBusinessType: Stripe.V2MoneyManagementPayoutIntent.RecipientVerification.MatchResultDetails.ProvidedBusinessType?

        public init(
            message: String,
            providedName: String,
            matchedBusinessType: Stripe.V2MoneyManagementPayoutIntent.RecipientVerification.MatchResultDetails.MatchedBusinessType? = nil,
            matchedName: String? = nil,
            providedBusinessType: Stripe.V2MoneyManagementPayoutIntent.RecipientVerification.MatchResultDetails.ProvidedBusinessType? = nil
        ) {
            self.message = message
            self.providedName = providedName
            self.matchedBusinessType = matchedBusinessType
            self.matchedName = matchedName
            self.providedBusinessType = providedBusinessType
        }
    }
}

extension Stripe.V2MoneyManagementPayoutIntent.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "canceled": .canceled
            case "pending": .pending
            case "posted": .posted
            case "processing": .processing
            case "requires_action": .requiresAction
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .canceled: "canceled"
        case .pending: "pending"
        case .posted: "posted"
        case .processing: "processing"
        case .requiresAction: "requires_action"
        case .other(let value): value
        }
    }
}

extension Stripe.V2MoneyManagementPayoutIntent.To.PayoutMethodOptions.BankAccount.PreferredNetworkOptions.Ach.Submission {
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

extension Stripe.V2MoneyManagementPayoutIntent.To.PayoutMethodOptions.BankAccount.PreferredNetworkOptions.Ach {
    public enum Submission: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case nextDay
        case sameDay
        case other(String)
    }
}

extension Stripe.V2MoneyManagementPayoutIntent.To.PayoutMethodOptions.BankAccount.PreferredNetworkOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ach: Hashable, Sendable, JSON.Coded {
        public var submission: Stripe.V2MoneyManagementPayoutIntent.To.PayoutMethodOptions.BankAccount.PreferredNetworkOptions.Ach.Submission?
        public var transactionPurpose: String?

        public init(submission: Stripe.V2MoneyManagementPayoutIntent.To.PayoutMethodOptions.BankAccount.PreferredNetworkOptions.Ach.Submission? = nil, transactionPurpose: String? = nil) {
            self.submission = submission
            self.transactionPurpose = transactionPurpose
        }
    }
}

extension Stripe.V2MoneyManagementPayoutIntent.To.PayoutMethodOptions.BankAccount.PreferredNetworks {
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

extension Stripe.V2MoneyManagementPayoutIntent.To.PayoutMethodOptions.BankAccount {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreferredNetworkOptions: Hashable, Sendable, JSON.Coded {
        public var ach: Stripe.V2MoneyManagementPayoutIntent.To.PayoutMethodOptions.BankAccount.PreferredNetworkOptions.Ach?

        public init(ach: Stripe.V2MoneyManagementPayoutIntent.To.PayoutMethodOptions.BankAccount.PreferredNetworkOptions.Ach? = nil) {
            self.ach = ach
        }
    }
}

extension Stripe.V2MoneyManagementPayoutIntent.To.PayoutMethodOptions.BankAccount {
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

extension Stripe.V2MoneyManagementPayoutIntent.To.PayoutMethodOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BankAccount: Hashable, Sendable, JSON.Coded {
        public var preferredNetworkOptions: Stripe.V2MoneyManagementPayoutIntent.To.PayoutMethodOptions.BankAccount.PreferredNetworkOptions?
        public var preferredNetworks: [Stripe.V2MoneyManagementPayoutIntent.To.PayoutMethodOptions.BankAccount.PreferredNetworks]?

        public init(
            preferredNetworkOptions: Stripe.V2MoneyManagementPayoutIntent.To.PayoutMethodOptions.BankAccount.PreferredNetworkOptions? = nil,
            preferredNetworks: [Stripe.V2MoneyManagementPayoutIntent.To.PayoutMethodOptions.BankAccount.PreferredNetworks]? = nil
        ) {
            self.preferredNetworkOptions = preferredNetworkOptions
            self.preferredNetworks = preferredNetworks
        }
    }
}

extension Stripe.V2MoneyManagementPayoutIntent.To {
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

extension Stripe.V2MoneyManagementPayoutIntent.To {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayoutMethodOptions: Hashable, Sendable, JSON.Coded {
        public var bankAccount: Stripe.V2MoneyManagementPayoutIntent.To.PayoutMethodOptions.BankAccount?

        public init(bankAccount: Stripe.V2MoneyManagementPayoutIntent.To.PayoutMethodOptions.BankAccount? = nil) {
            self.bankAccount = bankAccount
        }
    }
}

extension Stripe.V2MoneyManagementPayoutIntent {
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

extension Stripe.V2MoneyManagementPayoutIntent {
    public enum ConfirmationMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case automatic
        case manual
        case other(String)
    }
}

extension Stripe.V2MoneyManagementPayoutIntent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EstimatedFees: Hashable, Sendable, JSON.Coded {
        public var amount: Stripe.V2MoneyManagementPayoutIntent.EstimatedFees.Amount
        public var type: Stripe.V2MoneyManagementPayoutIntent.EstimatedFees.TypeValue
        public var networkFeeDetails: Stripe.V2MoneyManagementPayoutIntent.EstimatedFees.NetworkFeeDetails?
        public var taxAmount: Stripe.V2MoneyManagementPayoutIntent.EstimatedFees.TaxAmount?

        public init(
            amount: Stripe.V2MoneyManagementPayoutIntent.EstimatedFees.Amount,
            type: Stripe.V2MoneyManagementPayoutIntent.EstimatedFees.TypeValue,
            networkFeeDetails: Stripe.V2MoneyManagementPayoutIntent.EstimatedFees.NetworkFeeDetails? = nil,
            taxAmount: Stripe.V2MoneyManagementPayoutIntent.EstimatedFees.TaxAmount? = nil
        ) {
            self.amount = amount
            self.type = type
            self.networkFeeDetails = networkFeeDetails
            self.taxAmount = taxAmount
        }
    }
}

extension Stripe.V2MoneyManagementPayoutIntent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct From: Hashable, Sendable, JSON.Coded {
        public var currency: String
        public var financialAccount: String
        public var debited: Stripe.V2MoneyManagementPayoutIntent.From.Debited?

        public init(currency: String, financialAccount: String, debited: Stripe.V2MoneyManagementPayoutIntent.From.Debited? = nil) {
            self.currency = currency
            self.financialAccount = financialAccount
            self.debited = debited
        }
    }
}

extension Stripe.V2MoneyManagementPayoutIntent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FxQuote: Hashable, Sendable, JSON.Coded {
        public var lockDuration: Stripe.V2MoneyManagementPayoutIntent.FxQuote.LockDuration
        public var lockStatus: Stripe.V2MoneyManagementPayoutIntent.FxQuote.LockStatus
        public var rates: [String: Stripe.V2MoneyManagementPayoutIntent.FxQuote.Rates]
        public var toCurrency: String
        public var lockExpiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            lockDuration: Stripe.V2MoneyManagementPayoutIntent.FxQuote.LockDuration,
            lockStatus: Stripe.V2MoneyManagementPayoutIntent.FxQuote.LockStatus,
            rates: [String: Stripe.V2MoneyManagementPayoutIntent.FxQuote.Rates],
            toCurrency: String,
            lockExpiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.lockDuration = lockDuration
            self.lockStatus = lockStatus
            self.rates = rates
            self.toCurrency = toCurrency
            self.lockExpiresAt = lockExpiresAt
        }
    }
}

extension Stripe.V2MoneyManagementPayoutIntent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LatestPayout: Hashable, Sendable, JSON.Coded {
        public var type: Stripe.V2MoneyManagementPayoutIntent.LatestPayout.TypeValue
        public var outboundPayment: String?
        public var outboundTransfer: String?

        public init(type: Stripe.V2MoneyManagementPayoutIntent.LatestPayout.TypeValue, outboundPayment: String? = nil, outboundTransfer: String? = nil) {
            self.type = type
            self.outboundPayment = outboundPayment
            self.outboundTransfer = outboundTransfer
        }
    }
}

extension Stripe.V2MoneyManagementPayoutIntent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NextAction: Hashable, Sendable, JSON.Coded {
        public var type: Stripe.V2MoneyManagementPayoutIntent.NextAction.TypeValue
        public var confirm: Stripe.V2MoneyManagementPayoutIntent.NextAction.Confirm?
        public var handleFailure: Stripe.V2MoneyManagementPayoutIntent.NextAction.HandleFailure?

        public init(
            type: Stripe.V2MoneyManagementPayoutIntent.NextAction.TypeValue,
            confirm: Stripe.V2MoneyManagementPayoutIntent.NextAction.Confirm? = nil,
            handleFailure: Stripe.V2MoneyManagementPayoutIntent.NextAction.HandleFailure? = nil
        ) {
            self.type = type
            self.confirm = confirm
            self.handleFailure = handleFailure
        }
    }
}

extension Stripe.V2MoneyManagementPayoutIntent {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case v2MoneyManagementPayoutIntent = "v2.money_management.payout_intent"
    }
}

extension Stripe.V2MoneyManagementPayoutIntent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecipientNotification: Hashable, Sendable, JSON.Coded {
        public var setting: Stripe.V2MoneyManagementPayoutIntent.RecipientNotification.Setting

        public init(setting: Stripe.V2MoneyManagementPayoutIntent.RecipientNotification.Setting) {
            self.setting = setting
        }
    }
}

extension Stripe.V2MoneyManagementPayoutIntent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecipientVerification: Hashable, Sendable, JSON.Coded {
        public var matchResult: Stripe.V2MoneyManagementPayoutIntent.RecipientVerification.MatchResult
        public var matchResultDetails: Stripe.V2MoneyManagementPayoutIntent.RecipientVerification.MatchResultDetails

        public init(
            matchResult: Stripe.V2MoneyManagementPayoutIntent.RecipientVerification.MatchResult,
            matchResultDetails: Stripe.V2MoneyManagementPayoutIntent.RecipientVerification.MatchResultDetails
        ) {
            self.matchResult = matchResult
            self.matchResultDetails = matchResultDetails
        }
    }
}

extension Stripe.V2MoneyManagementPayoutIntent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduleOptions: Hashable, Sendable, JSON.Coded {
        public var executeOn: String?

        public init(executeOn: String? = nil) {
            self.executeOn = executeOn
        }
    }
}

extension Stripe.V2MoneyManagementPayoutIntent {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case canceled
        case pending
        case posted
        case processing
        case requiresAction
        case other(String)
    }
}

extension Stripe.V2MoneyManagementPayoutIntent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusTransitions: Hashable, Sendable, JSON.Coded {
        public var canceledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var postedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var processingAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var requiresActionAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            canceledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            postedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            processingAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            requiresActionAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.canceledAt = canceledAt
            self.postedAt = postedAt
            self.processingAt = processingAt
            self.requiresActionAt = requiresActionAt
        }
    }
}

extension Stripe.V2MoneyManagementPayoutIntent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct To: Hashable, Sendable, JSON.Coded {
        public var credited: Stripe.V2MoneyManagementPayoutIntent.To.Credited?
        public var currency: String?
        public var payoutMethod: String?
        public var payoutMethodOptions: Stripe.V2MoneyManagementPayoutIntent.To.PayoutMethodOptions?
        public var recipient: String?

        public init(
            credited: Stripe.V2MoneyManagementPayoutIntent.To.Credited? = nil,
            currency: String? = nil,
            payoutMethod: String? = nil,
            payoutMethodOptions: Stripe.V2MoneyManagementPayoutIntent.To.PayoutMethodOptions? = nil,
            recipient: String? = nil
        ) {
            self.credited = credited
            self.currency = currency
            self.payoutMethod = payoutMethod
            self.payoutMethodOptions = payoutMethodOptions
            self.recipient = recipient
        }
    }
}
