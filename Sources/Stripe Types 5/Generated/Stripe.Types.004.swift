public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_4

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdentityVerificationReport: Hashable, Sendable, JSON.Coded {
        public var created: Int64
        public var id: String
        public var livemode: Bool
        public let object: Stripe.IdentityVerificationReport.Object
        public var type: Stripe.IdentityVerificationReport.TypeValue
        public var clientReferenceId: String?
        public var document: Stripe.GelatoDocumentReport?
        public var email: Stripe.GelatoEmailReport?
        public var idNumber: Stripe.GelatoIdNumberReport?
        public var options: Stripe.GelatoVerificationReportOptions?
        public var phone: Stripe.GelatoPhoneReport?
        public var selfie: Stripe.GelatoSelfieReport?
        public var verificationFlow: String?
        public var verificationSession: String?

        @inline(never)
        public init(
            created: Int64,
            id: String,
            livemode: Bool,
            type: Stripe.IdentityVerificationReport.TypeValue,
            clientReferenceId: String? = nil,
            document: Stripe.GelatoDocumentReport? = nil,
            email: Stripe.GelatoEmailReport? = nil,
            idNumber: Stripe.GelatoIdNumberReport? = nil,
            options: Stripe.GelatoVerificationReportOptions? = nil,
            phone: Stripe.GelatoPhoneReport? = nil,
            selfie: Stripe.GelatoSelfieReport? = nil,
            verificationFlow: String? = nil,
            verificationSession: String? = nil
        ) {
            self.created = created
            self.id = id
            self.livemode = livemode
            self.type = type
            self.clientReferenceId = clientReferenceId
            self.document = document
            self.email = email
            self.idNumber = idNumber
            self.options = options
            self.phone = phone
            self.selfie = selfie
            self.verificationFlow = verificationFlow
            self.verificationSession = verificationSession
            self.object = .identityVerificationReport
        }

        private init(
            created: Int64,
            id: String,
            livemode: Bool,
            object: Stripe.IdentityVerificationReport.Object,
            type: Stripe.IdentityVerificationReport.TypeValue,
            clientReferenceId: String?,
            document: Stripe.GelatoDocumentReport?,
            email: Stripe.GelatoEmailReport?,
            idNumber: Stripe.GelatoIdNumberReport?,
            options: Stripe.GelatoVerificationReportOptions?,
            phone: Stripe.GelatoPhoneReport?,
            selfie: Stripe.GelatoSelfieReport?,
            verificationFlow: String?,
            verificationSession: String?
        ) {
            self.created = created
            self.id = id
            self.livemode = livemode
            self.object = object
            self.type = type
            self.clientReferenceId = clientReferenceId
            self.document = document
            self.email = email
            self.idNumber = idNumber
            self.options = options
            self.phone = phone
            self.selfie = selfie
            self.verificationFlow = verificationFlow
            self.verificationSession = verificationSession
        }
    }
}

extension Stripe.IdentityVerificationReport.Object {
    public var description: String { rawValue }
}

extension Stripe.IdentityVerificationReport.TypeValue {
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

extension Stripe.IdentityVerificationReport {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case identityVerificationReport = "identity.verification_report"
    }
}

extension Stripe.IdentityVerificationReport {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case document
        case idNumber
        case verificationFlow
        case other(String)
    }
}
