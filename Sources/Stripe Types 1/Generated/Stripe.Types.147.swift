public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GelatoDocumentReportError: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.GelatoDocumentReportError.Code?
        public var reason: String?

        public init(code: Stripe.GelatoDocumentReportError.Code? = nil, reason: String? = nil) {
            self.code = code
            self.reason = reason
        }
    }
}

extension Stripe.GelatoDocumentReportError.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "document_expired": .documentExpired
            case "document_type_not_supported": .documentTypeNotSupported
            case "document_unverified_other": .documentUnverifiedOther
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .documentExpired: "document_expired"
        case .documentTypeNotSupported: "document_type_not_supported"
        case .documentUnverifiedOther: "document_unverified_other"
        case .other(let value): value
        }
    }
}

extension Stripe.GelatoDocumentReportError {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case documentExpired
        case documentTypeNotSupported
        case documentUnverifiedOther
        case other(String)
    }
}
