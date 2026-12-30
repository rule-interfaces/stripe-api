public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MandateBlik: Hashable, Sendable, JSON.Coded {
        public let type: Stripe.MandateBlik.TypeValue
        public var expiresAt: Int64?

        public init(expiresAt: Int64? = nil) {
            self.expiresAt = expiresAt
            self.type = .offSession
        }

        private init(type: Stripe.MandateBlik.TypeValue, expiresAt: Int64?) {
            self.type = type
            self.expiresAt = expiresAt
        }
    }
}

extension Stripe.MandateBlik.TypeValue {
    public var description: String { rawValue }
}

extension Stripe.MandateBlik {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case offSession = "off_session"
    }
}
