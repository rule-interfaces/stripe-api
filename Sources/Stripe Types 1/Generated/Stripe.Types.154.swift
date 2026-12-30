public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GelatoSelfieReportError: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.GelatoSelfieReportError.Code?
        public var reason: String?

        public init(code: Stripe.GelatoSelfieReportError.Code? = nil, reason: String? = nil) {
            self.code = code
            self.reason = reason
        }
    }
}

extension Stripe.GelatoSelfieReportError.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "selfie_document_missing_photo": .selfieDocumentMissingPhoto
            case "selfie_face_mismatch": .selfieFaceMismatch
            case "selfie_manipulated": .selfieManipulated
            case "selfie_unverified_other": .selfieUnverifiedOther
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .selfieDocumentMissingPhoto: "selfie_document_missing_photo"
        case .selfieFaceMismatch: "selfie_face_mismatch"
        case .selfieManipulated: "selfie_manipulated"
        case .selfieUnverifiedOther: "selfie_unverified_other"
        case .other(let value): value
        }
    }
}

extension Stripe.GelatoSelfieReportError {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case selfieDocumentMissingPhoto
        case selfieFaceMismatch
        case selfieManipulated
        case selfieUnverifiedOther
        case other(String)
    }
}
