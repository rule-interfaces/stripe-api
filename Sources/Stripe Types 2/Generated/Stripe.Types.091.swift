public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalConfigurationConfigurationResourceOfflineConfig: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalConfigurationConfigurationResourceReaderSecurityConfig: Hashable, Sendable, JSON.Coded {
        public var adminMenuPasscode: String

        public init(adminMenuPasscode: String) {
            self.adminMenuPasscode = adminMenuPasscode
        }
    }
}
