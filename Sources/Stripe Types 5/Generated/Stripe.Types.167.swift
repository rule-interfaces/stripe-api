public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuingNetworkTokenWalletProvider: Hashable, Sendable, JSON.Coded {
        public var accountId: String?
        public var accountTrustScore: Int64?
        public var cardNumberSource: Stripe.IssuingNetworkTokenWalletProvider.CardNumberSource?
        public var cardholderAddress: Stripe.IssuingNetworkTokenAddress?
        public var cardholderName: String?
        public var deviceTrustScore: Int64?
        public var hashedAccountEmailAddress: String?
        public var reasonCodes: [Stripe.IssuingNetworkTokenWalletProvider.ReasonCodes]?
        public var suggestedDecision: Stripe.IssuingNetworkTokenWalletProvider.SuggestedDecision?
        public var suggestedDecisionVersion: String?

        public init(
            accountId: String? = nil,
            accountTrustScore: Int64? = nil,
            cardNumberSource: Stripe.IssuingNetworkTokenWalletProvider.CardNumberSource? = nil,
            cardholderAddress: Stripe.IssuingNetworkTokenAddress? = nil,
            cardholderName: String? = nil,
            deviceTrustScore: Int64? = nil,
            hashedAccountEmailAddress: String? = nil,
            reasonCodes: [Stripe.IssuingNetworkTokenWalletProvider.ReasonCodes]? = nil,
            suggestedDecision: Stripe.IssuingNetworkTokenWalletProvider.SuggestedDecision? = nil,
            suggestedDecisionVersion: String? = nil
        ) {
            self.accountId = accountId
            self.accountTrustScore = accountTrustScore
            self.cardNumberSource = cardNumberSource
            self.cardholderAddress = cardholderAddress
            self.cardholderName = cardholderName
            self.deviceTrustScore = deviceTrustScore
            self.hashedAccountEmailAddress = hashedAccountEmailAddress
            self.reasonCodes = reasonCodes
            self.suggestedDecision = suggestedDecision
            self.suggestedDecisionVersion = suggestedDecisionVersion
        }
    }
}

extension Stripe.IssuingNetworkTokenWalletProvider.CardNumberSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "app": .app
            case "manual": .manual
            case "on_file": .onFile
            case "other": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .app: "app"
        case .manual: "manual"
        case .onFile: "on_file"
        case .other: "other"
        case .otherValue(let value): value
        }
    }
}

extension Stripe.IssuingNetworkTokenWalletProvider.ReasonCodes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "account_card_too_new": .accountCardTooNew
            case "account_recently_changed": .accountRecentlyChanged
            case "account_too_new": .accountTooNew
            case "account_too_new_since_launch": .accountTooNewSinceLaunch
            case "additional_device": .additionalDevice
            case "data_expired": .dataExpired
            case "defer_id_v_decision": .deferIdVDecision
            case "device_recently_lost": .deviceRecentlyLost
            case "good_activity_history": .goodActivityHistory
            case "has_suspended_tokens": .hasSuspendedTokens
            case "high_risk": .highRisk
            case "inactive_account": .inactiveAccount
            case "long_account_tenure": .longAccountTenure
            case "low_account_score": .lowAccountScore
            case "low_device_score": .lowDeviceScore
            case "low_phone_number_score": .lowPhoneNumberScore
            case "network_service_error": .networkServiceError
            case "outside_home_territory": .outsideHomeTerritory
            case "provisioning_cardholder_mismatch": .provisioningCardholderMismatch
            case "provisioning_device_and_cardholder_mismatch": .provisioningDeviceAndCardholderMismatch
            case "provisioning_device_mismatch": .provisioningDeviceMismatch
            case "same_device_no_prior_authentication": .sameDeviceNoPriorAuthentication
            case "same_device_successful_prior_authentication": .sameDeviceSuccessfulPriorAuthentication
            case "software_update": .softwareUpdate
            case "suspicious_activity": .suspiciousActivity
            case "too_many_different_cardholders": .tooManyDifferentCardholders
            case "too_many_recent_attempts": .tooManyRecentAttempts
            case "too_many_recent_tokens": .tooManyRecentTokens
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accountCardTooNew: "account_card_too_new"
        case .accountRecentlyChanged: "account_recently_changed"
        case .accountTooNew: "account_too_new"
        case .accountTooNewSinceLaunch: "account_too_new_since_launch"
        case .additionalDevice: "additional_device"
        case .dataExpired: "data_expired"
        case .deferIdVDecision: "defer_id_v_decision"
        case .deviceRecentlyLost: "device_recently_lost"
        case .goodActivityHistory: "good_activity_history"
        case .hasSuspendedTokens: "has_suspended_tokens"
        case .highRisk: "high_risk"
        case .inactiveAccount: "inactive_account"
        case .longAccountTenure: "long_account_tenure"
        case .lowAccountScore: "low_account_score"
        case .lowDeviceScore: "low_device_score"
        case .lowPhoneNumberScore: "low_phone_number_score"
        case .networkServiceError: "network_service_error"
        case .outsideHomeTerritory: "outside_home_territory"
        case .provisioningCardholderMismatch: "provisioning_cardholder_mismatch"
        case .provisioningDeviceAndCardholderMismatch: "provisioning_device_and_cardholder_mismatch"
        case .provisioningDeviceMismatch: "provisioning_device_mismatch"
        case .sameDeviceNoPriorAuthentication: "same_device_no_prior_authentication"
        case .sameDeviceSuccessfulPriorAuthentication: "same_device_successful_prior_authentication"
        case .softwareUpdate: "software_update"
        case .suspiciousActivity: "suspicious_activity"
        case .tooManyDifferentCardholders: "too_many_different_cardholders"
        case .tooManyRecentAttempts: "too_many_recent_attempts"
        case .tooManyRecentTokens: "too_many_recent_tokens"
        case .other(let value): value
        }
    }
}

extension Stripe.IssuingNetworkTokenWalletProvider.SuggestedDecision {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "approve": .approve
            case "decline": .decline
            case "require_auth": .requireAuth
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approve: "approve"
        case .decline: "decline"
        case .requireAuth: "require_auth"
        case .other(let value): value
        }
    }
}

extension Stripe.IssuingNetworkTokenWalletProvider {
    public enum CardNumberSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case app
        case manual
        case onFile
        case other
        case otherValue(String)
    }
}

extension Stripe.IssuingNetworkTokenWalletProvider {
    public enum ReasonCodes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accountCardTooNew
        case accountRecentlyChanged
        case accountTooNew
        case accountTooNewSinceLaunch
        case additionalDevice
        case dataExpired
        case deferIdVDecision
        case deviceRecentlyLost
        case goodActivityHistory
        case hasSuspendedTokens
        case highRisk
        case inactiveAccount
        case longAccountTenure
        case lowAccountScore
        case lowDeviceScore
        case lowPhoneNumberScore
        case networkServiceError
        case outsideHomeTerritory
        case provisioningCardholderMismatch
        case provisioningDeviceAndCardholderMismatch
        case provisioningDeviceMismatch
        case sameDeviceNoPriorAuthentication
        case sameDeviceSuccessfulPriorAuthentication
        case softwareUpdate
        case suspiciousActivity
        case tooManyDifferentCardholders
        case tooManyRecentAttempts
        case tooManyRecentTokens
        case other(String)
    }
}

extension Stripe.IssuingNetworkTokenWalletProvider {
    public enum SuggestedDecision: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approve
        case decline
        case requireAuth
        case other(String)
    }
}
