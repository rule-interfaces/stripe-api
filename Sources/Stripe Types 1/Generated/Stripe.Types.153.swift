public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GelatoPhoneReportError: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.GelatoPhoneReportError.Code?
        public var reason: String?

        public init(code: Stripe.GelatoPhoneReportError.Code? = nil, reason: String? = nil) {
            self.code = code
            self.reason = reason
        }
    }
}

extension Stripe.GelatoPhoneReportError.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "phone_unverified_other": .phoneUnverifiedOther
            case "phone_verification_declined": .phoneVerificationDeclined
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .phoneUnverifiedOther: "phone_unverified_other"
        case .phoneVerificationDeclined: "phone_verification_declined"
        case .other(let value): value
        }
    }
}

extension Stripe.GelatoPhoneReportError {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case phoneUnverifiedOther
        case phoneVerificationDeclined
        case other(String)
    }
}
