public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GelatoPhoneReport: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.GelatoPhoneReport.Status
        public var error: Stripe.GelatoPhoneReportError?
        public var phone: String?

        public init(status: Stripe.GelatoPhoneReport.Status, error: Stripe.GelatoPhoneReportError? = nil, phone: String? = nil) {
            self.status = status
            self.error = error
            self.phone = phone
        }
    }
}

extension Stripe.GelatoPhoneReport.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unverified": .unverified
            case "verified": .verified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unverified: "unverified"
        case .verified: "verified"
        case .other(let value): value
        }
    }
}

extension Stripe.GelatoPhoneReport {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unverified
        case verified
        case other(String)
    }
}
