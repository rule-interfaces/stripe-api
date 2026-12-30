public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalConnectionToken: Hashable, Sendable, JSON.Coded {
        public let object: Stripe.TerminalConnectionToken.Object
        public var secret: String
        public var location: String?

        public init(secret: String, location: String? = nil) {
            self.secret = secret
            self.location = location
            self.object = .terminalConnectionToken
        }

        private init(object: Stripe.TerminalConnectionToken.Object, secret: String, location: String?) {
            self.object = object
            self.secret = secret
            self.location = location
        }
    }
}

extension Stripe.TerminalConnectionToken.Object {
    public var description: String { rawValue }
}

extension Stripe.TerminalConnectionToken {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case terminalConnectionToken = "terminal.connection_token"
    }
}
