public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Token: Hashable, Sendable, JSON.Coded {
        public var created: Int64
        public var id: String
        public var livemode: Bool
        public let object: Stripe.Token.Object
        public var type: String
        public var used: Bool
        public var bankAccount: Stripe.BankAccount?
        public var card: Stripe.Card?
        public var clientIp: String?

        @inline(never)
        public init(created: Int64, id: String, livemode: Bool, type: String, used: Bool, bankAccount: Stripe.BankAccount? = nil, card: Stripe.Card? = nil, clientIp: String? = nil) {
            self.created = created
            self.id = id
            self.livemode = livemode
            self.type = type
            self.used = used
            self.bankAccount = bankAccount
            self.card = card
            self.clientIp = clientIp
            self.object = .token
        }

        private init(created: Int64, id: String, livemode: Bool, object: Stripe.Token.Object, type: String, used: Bool, bankAccount: Stripe.BankAccount?, card: Stripe.Card?, clientIp: String?) {
            self.created = created
            self.id = id
            self.livemode = livemode
            self.object = object
            self.type = type
            self.used = used
            self.bankAccount = bankAccount
            self.card = card
            self.clientIp = clientIp
        }
    }
}

extension Stripe.Token.Object {
    public var description: String { rawValue }
}

extension Stripe.Token {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case token
    }
}
