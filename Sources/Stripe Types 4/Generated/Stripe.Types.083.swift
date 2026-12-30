public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomerAcceptance: Hashable, Sendable, JSON.Coded {
        public var type: Stripe.CustomerAcceptance.TypeValue
        public var acceptedAt: Int64?
        public var offline: JSON?
        public var online: Stripe.OnlineAcceptance?

        public init(type: Stripe.CustomerAcceptance.TypeValue, acceptedAt: Int64? = nil, offline: JSON? = nil, online: Stripe.OnlineAcceptance? = nil) {
            self.type = type
            self.acceptedAt = acceptedAt
            self.offline = offline
            self.online = online
        }
    }
}

extension Stripe.CustomerAcceptance.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "offline": .offline
            case "online": .online
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .offline: "offline"
        case .online: "online"
        case .other(let value): value
        }
    }
}

extension Stripe.CustomerAcceptance {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case offline
        case online
        case other(String)
    }
}
