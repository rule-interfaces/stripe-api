public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalConfigurationConfigurationResourcePersonalPskWifi: Hashable, Sendable, JSON.Coded {
        public var password: String
        public var ssid: String

        public init(password: String, ssid: String) {
            self.password = password
            self.ssid = ssid
        }
    }
}
