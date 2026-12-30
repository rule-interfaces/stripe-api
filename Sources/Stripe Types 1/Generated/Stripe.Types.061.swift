public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GelatoSessionLastError: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.GelatoSessionLastError.Code?
        public var reason: String?

        public init(code: Stripe.GelatoSessionLastError.Code? = nil, reason: String? = nil) {
            self.code = code
            self.reason = reason
        }
    }
}

extension Stripe.GelatoSessionLastError.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "abandoned": .abandoned
            case "consent_declined": .consentDeclined
            case "country_not_supported": .countryNotSupported
            case "device_not_supported": .deviceNotSupported
            case "document_expired": .documentExpired
            case "document_type_not_supported": .documentTypeNotSupported
            case "document_unverified_other": .documentUnverifiedOther
            case "email_unverified_other": .emailUnverifiedOther
            case "email_verification_declined": .emailVerificationDeclined
            case "id_number_insufficient_document_data": .idNumberInsufficientDocumentData
            case "id_number_mismatch": .idNumberMismatch
            case "id_number_unverified_other": .idNumberUnverifiedOther
            case "phone_unverified_other": .phoneUnverifiedOther
            case "phone_verification_declined": .phoneVerificationDeclined
            case "selfie_document_missing_photo": .selfieDocumentMissingPhoto
            case "selfie_face_mismatch": .selfieFaceMismatch
            case "selfie_manipulated": .selfieManipulated
            case "selfie_unverified_other": .selfieUnverifiedOther
            case "under_supported_age": .underSupportedAge
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .abandoned: "abandoned"
        case .consentDeclined: "consent_declined"
        case .countryNotSupported: "country_not_supported"
        case .deviceNotSupported: "device_not_supported"
        case .documentExpired: "document_expired"
        case .documentTypeNotSupported: "document_type_not_supported"
        case .documentUnverifiedOther: "document_unverified_other"
        case .emailUnverifiedOther: "email_unverified_other"
        case .emailVerificationDeclined: "email_verification_declined"
        case .idNumberInsufficientDocumentData: "id_number_insufficient_document_data"
        case .idNumberMismatch: "id_number_mismatch"
        case .idNumberUnverifiedOther: "id_number_unverified_other"
        case .phoneUnverifiedOther: "phone_unverified_other"
        case .phoneVerificationDeclined: "phone_verification_declined"
        case .selfieDocumentMissingPhoto: "selfie_document_missing_photo"
        case .selfieFaceMismatch: "selfie_face_mismatch"
        case .selfieManipulated: "selfie_manipulated"
        case .selfieUnverifiedOther: "selfie_unverified_other"
        case .underSupportedAge: "under_supported_age"
        case .other(let value): value
        }
    }
}

extension Stripe.GelatoSessionLastError {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case abandoned
        case consentDeclined
        case countryNotSupported
        case deviceNotSupported
        case documentExpired
        case documentTypeNotSupported
        case documentUnverifiedOther
        case emailUnverifiedOther
        case emailVerificationDeclined
        case idNumberInsufficientDocumentData
        case idNumberMismatch
        case idNumberUnverifiedOther
        case phoneUnverifiedOther
        case phoneVerificationDeclined
        case selfieDocumentMissingPhoto
        case selfieFaceMismatch
        case selfieManipulated
        case selfieUnverifiedOther
        case underSupportedAge
        case other(String)
    }
}
