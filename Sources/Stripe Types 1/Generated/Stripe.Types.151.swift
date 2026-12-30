public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GelatoIdNumberReportError: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.GelatoIdNumberReportError.Code?
        public var reason: String?

        public init(code: Stripe.GelatoIdNumberReportError.Code? = nil, reason: String? = nil) {
            self.code = code
            self.reason = reason
        }
    }
}

extension Stripe.GelatoIdNumberReportError.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "id_number_insufficient_document_data": .idNumberInsufficientDocumentData
            case "id_number_mismatch": .idNumberMismatch
            case "id_number_unverified_other": .idNumberUnverifiedOther
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .idNumberInsufficientDocumentData: "id_number_insufficient_document_data"
        case .idNumberMismatch: "id_number_mismatch"
        case .idNumberUnverifiedOther: "id_number_unverified_other"
        case .other(let value): value
        }
    }
}

extension Stripe.GelatoIdNumberReportError {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case idNumberInsufficientDocumentData
        case idNumberMismatch
        case idNumberUnverifiedOther
        case other(String)
    }
}
