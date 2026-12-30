public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalConfigurationConfigurationResourceEnterpriseTlsWifi: Hashable, Sendable, JSON.Coded {
        public var clientCertificateFile: String
        public var privateKeyFile: String
        public var ssid: String
        public var caCertificateFile: String?
        public var privateKeyFilePassword: String?

        public init(clientCertificateFile: String, privateKeyFile: String, ssid: String, caCertificateFile: String? = nil, privateKeyFilePassword: String? = nil) {
            self.clientCertificateFile = clientCertificateFile
            self.privateKeyFile = privateKeyFile
            self.ssid = ssid
            self.caCertificateFile = caCertificateFile
            self.privateKeyFilePassword = privateKeyFilePassword
        }
    }
}
