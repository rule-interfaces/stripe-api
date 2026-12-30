public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalConfigurationConfigurationResourceWifiConfig: Hashable, Sendable, JSON.Coded {
        public var type: Stripe.TerminalConfigurationConfigurationResourceWifiConfig.TypeValue
        public var enterpriseEapPeap: Stripe.TerminalConfigurationConfigurationResourceEnterprisePeapWifi?
        public var enterpriseEapTls: Stripe.TerminalConfigurationConfigurationResourceEnterpriseTlsWifi?
        public var personalPsk: Stripe.TerminalConfigurationConfigurationResourcePersonalPskWifi?

        public init(
            type: Stripe.TerminalConfigurationConfigurationResourceWifiConfig.TypeValue,
            enterpriseEapPeap: Stripe.TerminalConfigurationConfigurationResourceEnterprisePeapWifi? = nil,
            enterpriseEapTls: Stripe.TerminalConfigurationConfigurationResourceEnterpriseTlsWifi? = nil,
            personalPsk: Stripe.TerminalConfigurationConfigurationResourcePersonalPskWifi? = nil
        ) {
            self.type = type
            self.enterpriseEapPeap = enterpriseEapPeap
            self.enterpriseEapTls = enterpriseEapTls
            self.personalPsk = personalPsk
        }
    }
}

extension Stripe.TerminalConfigurationConfigurationResourceWifiConfig.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enterprise_eap_peap": .enterpriseEapPeap
            case "enterprise_eap_tls": .enterpriseEapTls
            case "personal_psk": .personalPsk
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enterpriseEapPeap: "enterprise_eap_peap"
        case .enterpriseEapTls: "enterprise_eap_tls"
        case .personalPsk: "personal_psk"
        case .other(let value): value
        }
    }
}

extension Stripe.TerminalConfigurationConfigurationResourceWifiConfig {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enterpriseEapPeap
        case enterpriseEapTls
        case personalPsk
        case other(String)
    }
}
