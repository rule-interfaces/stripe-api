public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FinancialConnectionsAccountOwner: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public let object: Stripe.FinancialConnectionsAccountOwner.Object
        public var ownership: String
        public var email: String?
        public var phone: String?
        public var rawAddress: String?
        public var refreshedAt: Int64?

        public init(id: String, name: String, ownership: String, email: String? = nil, phone: String? = nil, rawAddress: String? = nil, refreshedAt: Int64? = nil) {
            self.id = id
            self.name = name
            self.ownership = ownership
            self.email = email
            self.phone = phone
            self.rawAddress = rawAddress
            self.refreshedAt = refreshedAt
            self.object = .financialConnectionsAccountOwner
        }

        private init(id: String, name: String, object: Stripe.FinancialConnectionsAccountOwner.Object, ownership: String, email: String?, phone: String?, rawAddress: String?, refreshedAt: Int64?) {
            self.id = id
            self.name = name
            self.object = object
            self.ownership = ownership
            self.email = email
            self.phone = phone
            self.rawAddress = rawAddress
            self.refreshedAt = refreshedAt
        }
    }
}

extension Stripe.FinancialConnectionsAccountOwner.Object {
    public var description: String { rawValue }
}

extension Stripe.FinancialConnectionsAccountOwner {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case financialConnectionsAccountOwner = "financial_connections.account_owner"
    }
}
