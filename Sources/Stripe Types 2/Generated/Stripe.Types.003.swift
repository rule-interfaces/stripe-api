public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SigmaSigmaApiQuery: Hashable, Sendable, JSON.Coded {
        public var created: Int64
        public var id: String
        public var livemode: Bool
        public var name: String
        public let object: Stripe.SigmaSigmaApiQuery.Object
        public var sql: String

        public init(created: Int64, id: String, livemode: Bool, name: String, sql: String) {
            self.created = created
            self.id = id
            self.livemode = livemode
            self.name = name
            self.sql = sql
            self.object = .sigmaSigmaApiQuery
        }

        private init(created: Int64, id: String, livemode: Bool, name: String, object: Stripe.SigmaSigmaApiQuery.Object, sql: String) {
            self.created = created
            self.id = id
            self.livemode = livemode
            self.name = name
            self.object = object
            self.sql = sql
        }
    }
}

extension Stripe.SigmaSigmaApiQuery.Object {
    public var description: String { rawValue }
}

extension Stripe.SigmaSigmaApiQuery {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sigmaSigmaApiQuery = "sigma.sigma_api_query"
    }
}
