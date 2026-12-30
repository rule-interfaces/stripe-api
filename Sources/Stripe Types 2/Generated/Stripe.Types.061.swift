public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxIdVerification: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.TaxIdVerification.Status
        public var verifiedAddress: String?
        public var verifiedName: String?

        public init(status: Stripe.TaxIdVerification.Status, verifiedAddress: String? = nil, verifiedName: String? = nil) {
            self.status = status
            self.verifiedAddress = verifiedAddress
            self.verifiedName = verifiedName
        }
    }
}

extension Stripe.TaxIdVerification.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "unavailable": .unavailable
            case "unverified": .unverified
            case "verified": .verified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .unavailable: "unavailable"
        case .unverified: "unverified"
        case .verified: "verified"
        case .other(let value): value
        }
    }
}

extension Stripe.TaxIdVerification {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case unavailable
        case unverified
        case verified
        case other(String)
    }
}
