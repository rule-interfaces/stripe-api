public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalDeviceAssetVersionDeviceAssetVersionResourceAppReview: Hashable, Sendable, JSON.Coded {
        public var p2peComplianceStatus: Stripe.TerminalDeviceAssetVersionDeviceAssetVersionResourceAppReview.P2peComplianceStatus
        public var instructions: String?

        public init(p2peComplianceStatus: Stripe.TerminalDeviceAssetVersionDeviceAssetVersionResourceAppReview.P2peComplianceStatus, instructions: String? = nil) {
            self.p2peComplianceStatus = p2peComplianceStatus
            self.instructions = instructions
        }
    }
}

extension Stripe.TerminalDeviceAssetVersionDeviceAssetVersionResourceAppReview.P2peComplianceStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "compliant": .compliant
            case "non_compliant": .nonCompliant
            case "unverified": .unverified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .compliant: "compliant"
        case .nonCompliant: "non_compliant"
        case .unverified: "unverified"
        case .other(let value): value
        }
    }
}

extension Stripe.TerminalDeviceAssetVersionDeviceAssetVersionResourceAppReview {
    public enum P2peComplianceStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case compliant
        case nonCompliant
        case unverified
        case other(String)
    }
}
