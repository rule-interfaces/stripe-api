public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FinancialConnectionsAccountOwnership: Hashable, Sendable, JSON.Coded {
        public var created: Int64
        public var id: String
        public let object: Stripe.FinancialConnectionsAccountOwnership.Object
        public var owners: Stripe.FinancialConnectionsAccountOwnership.Owners

        public init(created: Int64, id: String, owners: Stripe.FinancialConnectionsAccountOwnership.Owners) {
            self.created = created
            self.id = id
            self.owners = owners
            self.object = .financialConnectionsAccountOwnership
        }

        private init(created: Int64, id: String, object: Stripe.FinancialConnectionsAccountOwnership.Object, owners: Stripe.FinancialConnectionsAccountOwnership.Owners) {
            self.created = created
            self.id = id
            self.object = object
            self.owners = owners
        }
    }
}

extension Stripe.FinancialConnectionsAccountOwnership.Object {
    public var description: String { rawValue }
}

extension Stripe.FinancialConnectionsAccountOwnership.Owners.Object {
    public var description: String { rawValue }
}

extension Stripe.FinancialConnectionsAccountOwnership.Owners {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension Stripe.FinancialConnectionsAccountOwnership {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case financialConnectionsAccountOwnership = "financial_connections.account_ownership"
    }
}

extension Stripe.FinancialConnectionsAccountOwnership {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Owners: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.FinancialConnectionsAccountOwner]
        public var hasMore: Bool
        public let object: Stripe.FinancialConnectionsAccountOwnership.Owners.Object
        public var url: String

        public init(data: [Stripe.FinancialConnectionsAccountOwner], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.FinancialConnectionsAccountOwner], hasMore: Bool, object: Stripe.FinancialConnectionsAccountOwnership.Owners.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}
