public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_4
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdentityVerificationSession: Hashable, Sendable, JSON.Coded {
        public var created: Int64
        public var id: String
        public var livemode: Bool
        public var metadata: [String: String]
        public let object: Stripe.IdentityVerificationSession.Object
        public var status: Stripe.IdentityVerificationSession.Status
        public var type: Stripe.IdentityVerificationSession.TypeValue
        public var clientReferenceId: String?
        public var clientSecret: String?
        public var lastError: Stripe.GelatoSessionLastError?
        public var lastVerificationReport: Stripe.Expandable<Stripe.IdentityVerificationReport>?
        public var options: Stripe.GelatoVerificationSessionOptions?
        public var providedDetails: Stripe.GelatoProvidedDetails?
        public var redaction: Stripe.VerificationSessionRedaction?
        public var relatedCustomer: String?
        public var relatedCustomerAccount: String?
        public var relatedPerson: Stripe.GelatoRelatedPerson?
        public var url: String?
        public var verificationFlow: String?
        public var verifiedOutputs: Stripe.GelatoVerifiedOutputs?

        @inline(never)
        public init(
            created: Int64,
            id: String,
            livemode: Bool,
            metadata: [String: String],
            status: Stripe.IdentityVerificationSession.Status,
            type: Stripe.IdentityVerificationSession.TypeValue,
            clientReferenceId: String? = nil,
            clientSecret: String? = nil,
            lastError: Stripe.GelatoSessionLastError? = nil,
            lastVerificationReport: Stripe.Expandable<Stripe.IdentityVerificationReport>? = nil,
            options: Stripe.GelatoVerificationSessionOptions? = nil,
            providedDetails: Stripe.GelatoProvidedDetails? = nil,
            redaction: Stripe.VerificationSessionRedaction? = nil,
            relatedCustomer: String? = nil,
            relatedCustomerAccount: String? = nil,
            relatedPerson: Stripe.GelatoRelatedPerson? = nil,
            url: String? = nil,
            verificationFlow: String? = nil,
            verifiedOutputs: Stripe.GelatoVerifiedOutputs? = nil
        ) {
            self.created = created
            self.id = id
            self.livemode = livemode
            self.metadata = metadata
            self.status = status
            self.type = type
            self.clientReferenceId = clientReferenceId
            self.clientSecret = clientSecret
            self.lastError = lastError
            self.lastVerificationReport = lastVerificationReport
            self.options = options
            self.providedDetails = providedDetails
            self.redaction = redaction
            self.relatedCustomer = relatedCustomer
            self.relatedCustomerAccount = relatedCustomerAccount
            self.relatedPerson = relatedPerson
            self.url = url
            self.verificationFlow = verificationFlow
            self.verifiedOutputs = verifiedOutputs
            self.object = .identityVerificationSession
        }

        private init(
            created: Int64,
            id: String,
            livemode: Bool,
            metadata: [String: String],
            object: Stripe.IdentityVerificationSession.Object,
            status: Stripe.IdentityVerificationSession.Status,
            type: Stripe.IdentityVerificationSession.TypeValue,
            clientReferenceId: String?,
            clientSecret: String?,
            lastError: Stripe.GelatoSessionLastError?,
            lastVerificationReport: Stripe.Expandable<Stripe.IdentityVerificationReport>?,
            options: Stripe.GelatoVerificationSessionOptions?,
            providedDetails: Stripe.GelatoProvidedDetails?,
            redaction: Stripe.VerificationSessionRedaction?,
            relatedCustomer: String?,
            relatedCustomerAccount: String?,
            relatedPerson: Stripe.GelatoRelatedPerson?,
            url: String?,
            verificationFlow: String?,
            verifiedOutputs: Stripe.GelatoVerifiedOutputs?
        ) {
            self.created = created
            self.id = id
            self.livemode = livemode
            self.metadata = metadata
            self.object = object
            self.status = status
            self.type = type
            self.clientReferenceId = clientReferenceId
            self.clientSecret = clientSecret
            self.lastError = lastError
            self.lastVerificationReport = lastVerificationReport
            self.options = options
            self.providedDetails = providedDetails
            self.redaction = redaction
            self.relatedCustomer = relatedCustomer
            self.relatedCustomerAccount = relatedCustomerAccount
            self.relatedPerson = relatedPerson
            self.url = url
            self.verificationFlow = verificationFlow
            self.verifiedOutputs = verifiedOutputs
        }
    }
}

extension Stripe.IdentityVerificationSession.Object {
    public var description: String { rawValue }
}

extension Stripe.IdentityVerificationSession.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "canceled": .canceled
            case "processing": .processing
            case "requires_input": .requiresInput
            case "verified": .verified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .canceled: "canceled"
        case .processing: "processing"
        case .requiresInput: "requires_input"
        case .verified: "verified"
        case .other(let value): value
        }
    }
}

extension Stripe.IdentityVerificationSession.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "document": .document
            case "id_number": .idNumber
            case "verification_flow": .verificationFlow
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .document: "document"
        case .idNumber: "id_number"
        case .verificationFlow: "verification_flow"
        case .other(let value): value
        }
    }
}

extension Stripe.IdentityVerificationSession {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case identityVerificationSession = "identity.verification_session"
    }
}

extension Stripe.IdentityVerificationSession {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case canceled
        case processing
        case requiresInput
        case verified
        case other(String)
    }
}

extension Stripe.IdentityVerificationSession {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case document
        case idNumber
        case verificationFlow
        case other(String)
    }
}
