public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2MoneyManagementRecipientVerification: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var livemode: Bool
        public var matchResult: Stripe.V2MoneyManagementRecipientVerification.MatchResult
        public var matchResultDetails: Stripe.V2MoneyManagementRecipientVerification.MatchResultDetails
        public let object: Stripe.V2MoneyManagementRecipientVerification.Object
        public var payoutMethod: String
        public var status: Stripe.V2MoneyManagementRecipientVerification.Status
        public var verificationType: Stripe.V2MoneyManagementRecipientVerification.VerificationType
        public var consumedBy: Stripe.V2MoneyManagementRecipientVerification.ConsumedBy?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var recipient: String?
        public var statusTransitions: Stripe.V2MoneyManagementRecipientVerification.StatusTransitions?

        public init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            livemode: Bool,
            matchResult: Stripe.V2MoneyManagementRecipientVerification.MatchResult,
            matchResultDetails: Stripe.V2MoneyManagementRecipientVerification.MatchResultDetails,
            payoutMethod: String,
            status: Stripe.V2MoneyManagementRecipientVerification.Status,
            verificationType: Stripe.V2MoneyManagementRecipientVerification.VerificationType,
            consumedBy: Stripe.V2MoneyManagementRecipientVerification.ConsumedBy? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            recipient: String? = nil,
            statusTransitions: Stripe.V2MoneyManagementRecipientVerification.StatusTransitions? = nil
        ) {
            self.created = created
            self.id = id
            self.livemode = livemode
            self.matchResult = matchResult
            self.matchResultDetails = matchResultDetails
            self.payoutMethod = payoutMethod
            self.status = status
            self.verificationType = verificationType
            self.consumedBy = consumedBy
            self.expiresAt = expiresAt
            self.recipient = recipient
            self.statusTransitions = statusTransitions
            self.object = .v2MoneyManagementRecipientVerification
        }

        private init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            livemode: Bool,
            matchResult: Stripe.V2MoneyManagementRecipientVerification.MatchResult,
            matchResultDetails: Stripe.V2MoneyManagementRecipientVerification.MatchResultDetails,
            object: Stripe.V2MoneyManagementRecipientVerification.Object,
            payoutMethod: String,
            status: Stripe.V2MoneyManagementRecipientVerification.Status,
            verificationType: Stripe.V2MoneyManagementRecipientVerification.VerificationType,
            consumedBy: Stripe.V2MoneyManagementRecipientVerification.ConsumedBy?,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            recipient: String?,
            statusTransitions: Stripe.V2MoneyManagementRecipientVerification.StatusTransitions?
        ) {
            self.created = created
            self.id = id
            self.livemode = livemode
            self.matchResult = matchResult
            self.matchResultDetails = matchResultDetails
            self.object = object
            self.payoutMethod = payoutMethod
            self.status = status
            self.verificationType = verificationType
            self.consumedBy = consumedBy
            self.expiresAt = expiresAt
            self.recipient = recipient
            self.statusTransitions = statusTransitions
        }
    }
}

extension Stripe.V2MoneyManagementRecipientVerification.ConsumedBy.TypeValue {
    public var description: String { rawValue }
}

extension Stripe.V2MoneyManagementRecipientVerification.ConsumedBy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case outboundPayment = "outbound_payment"
    }
}

extension Stripe.V2MoneyManagementRecipientVerification.MatchResult {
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

extension Stripe.V2MoneyManagementRecipientVerification.MatchResultDetails.MatchedBusinessType {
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

extension Stripe.V2MoneyManagementRecipientVerification.MatchResultDetails.ProvidedBusinessType {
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

extension Stripe.V2MoneyManagementRecipientVerification.MatchResultDetails {
    public enum MatchedBusinessType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case business
        case personal
        case other(String)
    }
}

extension Stripe.V2MoneyManagementRecipientVerification.MatchResultDetails {
    public enum ProvidedBusinessType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case business
        case personal
        case other(String)
    }
}

extension Stripe.V2MoneyManagementRecipientVerification.Object {
    public var description: String { rawValue }
}

extension Stripe.V2MoneyManagementRecipientVerification.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "acknowledged": .acknowledged
            case "awaiting_acknowledgement": .awaitingAcknowledgement
            case "consumed": .consumed
            case "expired": .expired
            case "verified": .verified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .acknowledged: "acknowledged"
        case .awaitingAcknowledgement: "awaiting_acknowledgement"
        case .consumed: "consumed"
        case .expired: "expired"
        case .verified: "verified"
        case .other(let value): value
        }
    }
}

extension Stripe.V2MoneyManagementRecipientVerification.VerificationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "confirmation_of_payee": .confirmationOfPayee
            case "verification_of_payee": .verificationOfPayee
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .confirmationOfPayee: "confirmation_of_payee"
        case .verificationOfPayee: "verification_of_payee"
        case .other(let value): value
        }
    }
}

extension Stripe.V2MoneyManagementRecipientVerification {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConsumedBy: Hashable, Sendable, JSON.Coded {
        public let type: Stripe.V2MoneyManagementRecipientVerification.ConsumedBy.TypeValue
        public var outboundPayment: String?

        public init(outboundPayment: String? = nil) {
            self.outboundPayment = outboundPayment
            self.type = .outboundPayment
        }

        private init(type: Stripe.V2MoneyManagementRecipientVerification.ConsumedBy.TypeValue, outboundPayment: String?) {
            self.type = type
            self.outboundPayment = outboundPayment
        }
    }
}

extension Stripe.V2MoneyManagementRecipientVerification {
    public enum MatchResult: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case closeMatch
        case match
        case noMatch
        case unavailable
        case other(String)
    }
}

extension Stripe.V2MoneyManagementRecipientVerification {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MatchResultDetails: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var providedName: String
        public var matchedBusinessType: Stripe.V2MoneyManagementRecipientVerification.MatchResultDetails.MatchedBusinessType?
        public var matchedName: String?
        public var providedBusinessType: Stripe.V2MoneyManagementRecipientVerification.MatchResultDetails.ProvidedBusinessType?

        public init(
            message: String,
            providedName: String,
            matchedBusinessType: Stripe.V2MoneyManagementRecipientVerification.MatchResultDetails.MatchedBusinessType? = nil,
            matchedName: String? = nil,
            providedBusinessType: Stripe.V2MoneyManagementRecipientVerification.MatchResultDetails.ProvidedBusinessType? = nil
        ) {
            self.message = message
            self.providedName = providedName
            self.matchedBusinessType = matchedBusinessType
            self.matchedName = matchedName
            self.providedBusinessType = providedBusinessType
        }
    }
}

extension Stripe.V2MoneyManagementRecipientVerification {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case v2MoneyManagementRecipientVerification = "v2.money_management.recipient_verification"
    }
}

extension Stripe.V2MoneyManagementRecipientVerification {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case acknowledged
        case awaitingAcknowledgement
        case consumed
        case expired
        case verified
        case other(String)
    }
}

extension Stripe.V2MoneyManagementRecipientVerification {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusTransitions: Hashable, Sendable, JSON.Coded {
        public var acknowledgedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var consumedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(acknowledgedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, consumedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.acknowledgedAt = acknowledgedAt
            self.consumedAt = consumedAt
        }
    }
}

extension Stripe.V2MoneyManagementRecipientVerification {
    public enum VerificationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case confirmationOfPayee
        case verificationOfPayee
        case other(String)
    }
}
