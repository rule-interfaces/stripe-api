public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalConfigurationConfigurationResourceEnterprisePeapWifi: Hashable, Sendable, JSON.Coded {
        public var password: String
        public var ssid: String
        public var username: String
        public var caCertificateFile: String?

        public init(password: String, ssid: String, username: String, caCertificateFile: String? = nil) {
            self.password = password
            self.ssid = ssid
            self.username = username
            self.caCertificateFile = caCertificateFile
        }
    }
}
