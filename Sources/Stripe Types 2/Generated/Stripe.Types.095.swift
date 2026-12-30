public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalReaderReaderResourceDeploymentDetails: Hashable, Sendable, JSON.Coded {
        public var completionStatus: Stripe.TerminalReaderReaderResourceDeploymentDetails.CompletionStatus
        public var latestDeployPlan: String

        public init(completionStatus: Stripe.TerminalReaderReaderResourceDeploymentDetails.CompletionStatus, latestDeployPlan: String) {
            self.completionStatus = completionStatus
            self.latestDeployPlan = latestDeployPlan
        }
    }
}

extension Stripe.TerminalReaderReaderResourceDeploymentDetails.CompletionStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "deferred_battery_insufficient": .deferredBatteryInsufficient
            case "deferred_user": .deferredUser
            case "failed_download": .failedDownload
            case "failed_install": .failedInstall
            case "failed_unknown": .failedUnknown
            case "pending": .pending
            case "served": .served
            case "success": .success
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .deferredBatteryInsufficient: "deferred_battery_insufficient"
        case .deferredUser: "deferred_user"
        case .failedDownload: "failed_download"
        case .failedInstall: "failed_install"
        case .failedUnknown: "failed_unknown"
        case .pending: "pending"
        case .served: "served"
        case .success: "success"
        case .other(let value): value
        }
    }
}

extension Stripe.TerminalReaderReaderResourceDeploymentDetails {
    public enum CompletionStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deferredBatteryInsufficient
        case deferredUser
        case failedDownload
        case failedInstall
        case failedUnknown
        case pending
        case served
        case success
        case other(String)
    }
}
