public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuingAuthorizationRequest: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var approved: Bool
        public var created: Int64
        public var currency: String
        public var merchantAmount: Int64
        public var merchantCurrency: String
        public var reason: Stripe.IssuingAuthorizationRequest.Reason
        public var amountDetails: Stripe.IssuingAuthorizationAmountDetails?
        public var authorizationCode: String?
        public var networkRiskScore: Int64?
        public var reasonMessage: String?
        public var requestedAt: Int64?

        public init(
            amount: Int64,
            approved: Bool,
            created: Int64,
            currency: String,
            merchantAmount: Int64,
            merchantCurrency: String,
            reason: Stripe.IssuingAuthorizationRequest.Reason,
            amountDetails: Stripe.IssuingAuthorizationAmountDetails? = nil,
            authorizationCode: String? = nil,
            networkRiskScore: Int64? = nil,
            reasonMessage: String? = nil,
            requestedAt: Int64? = nil
        ) {
            self.amount = amount
            self.approved = approved
            self.created = created
            self.currency = currency
            self.merchantAmount = merchantAmount
            self.merchantCurrency = merchantCurrency
            self.reason = reason
            self.amountDetails = amountDetails
            self.authorizationCode = authorizationCode
            self.networkRiskScore = networkRiskScore
            self.reasonMessage = reasonMessage
            self.requestedAt = requestedAt
        }
    }
}

extension Stripe.IssuingAuthorizationRequest.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "account_disabled": .accountDisabled
            case "card_active": .cardActive
            case "card_canceled": .cardCanceled
            case "card_expired": .cardExpired
            case "card_inactive": .cardInactive
            case "cardholder_blocked": .cardholderBlocked
            case "cardholder_inactive": .cardholderInactive
            case "cardholder_verification_required": .cardholderVerificationRequired
            case "insecure_authorization_method": .insecureAuthorizationMethod
            case "insufficient_funds": .insufficientFunds
            case "network_fallback": .networkFallback
            case "not_allowed": .notAllowed
            case "pin_blocked": .pinBlocked
            case "spending_controls": .spendingControls
            case "stripe_internal_error": .stripeInternalError
            case "suspected_fraud": .suspectedFraud
            case "verification_failed": .verificationFailed
            case "webhook_approved": .webhookApproved
            case "webhook_declined": .webhookDeclined
            case "webhook_error": .webhookError
            case "webhook_timeout": .webhookTimeout
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accountDisabled: "account_disabled"
        case .cardActive: "card_active"
        case .cardCanceled: "card_canceled"
        case .cardExpired: "card_expired"
        case .cardInactive: "card_inactive"
        case .cardholderBlocked: "cardholder_blocked"
        case .cardholderInactive: "cardholder_inactive"
        case .cardholderVerificationRequired: "cardholder_verification_required"
        case .insecureAuthorizationMethod: "insecure_authorization_method"
        case .insufficientFunds: "insufficient_funds"
        case .networkFallback: "network_fallback"
        case .notAllowed: "not_allowed"
        case .pinBlocked: "pin_blocked"
        case .spendingControls: "spending_controls"
        case .stripeInternalError: "stripe_internal_error"
        case .suspectedFraud: "suspected_fraud"
        case .verificationFailed: "verification_failed"
        case .webhookApproved: "webhook_approved"
        case .webhookDeclined: "webhook_declined"
        case .webhookError: "webhook_error"
        case .webhookTimeout: "webhook_timeout"
        case .other(let value): value
        }
    }
}

extension Stripe.IssuingAuthorizationRequest {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accountDisabled
        case cardActive
        case cardCanceled
        case cardExpired
        case cardInactive
        case cardholderBlocked
        case cardholderInactive
        case cardholderVerificationRequired
        case insecureAuthorizationMethod
        case insufficientFunds
        case networkFallback
        case notAllowed
        case pinBlocked
        case spendingControls
        case stripeInternalError
        case suspectedFraud
        case verificationFailed
        case webhookApproved
        case webhookDeclined
        case webhookError
        case webhookTimeout
        case other(String)
    }
}
