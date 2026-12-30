public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalDeployPlan: Hashable, Sendable, JSON.Coded {
        public var activatedRolloutStages: [Stripe.TerminalDeployPlanDeployPlanResourceRolloutStageInfo]
        public var created: Int64
        public var currentRolloutStage: Stripe.TerminalDeployPlanDeployPlanResourceRolloutStageInfo
        public var deviceAssetVersionsToInstall: [String]
        public var deviceAssetsToUninstall: [String]
        public var deviceDeployGroup: String
        public var id: String
        public var installDeployStatuses: [Stripe.TerminalDeployPlanDeployPlanResourceInstallationStatus]
        public var livemode: Bool
        public var mandatoryUpdateConfiguration: Stripe.TerminalDeployPlanDeployPlanResourceMandatoryUpdateConfigurationV2
        public var name: String
        public let object: Stripe.TerminalDeployPlan.Object
        public var preferredDeviceAssets: Stripe.TerminalPreferredDeviceAssetsV2
        public var rolloutPercentages: [Int64]
        public var status: Stripe.TerminalDeployPlan.Status
        public var totalDeviceCount: Int64
        public var uninstallDeployStatuses: [Stripe.TerminalDeployPlanDeployPlanResourceUninstallationStatus]
        public var description: String?

        public init(
            activatedRolloutStages: [Stripe.TerminalDeployPlanDeployPlanResourceRolloutStageInfo],
            created: Int64,
            currentRolloutStage: Stripe.TerminalDeployPlanDeployPlanResourceRolloutStageInfo,
            deviceAssetVersionsToInstall: [String],
            deviceAssetsToUninstall: [String],
            deviceDeployGroup: String,
            id: String,
            installDeployStatuses: [Stripe.TerminalDeployPlanDeployPlanResourceInstallationStatus],
            livemode: Bool,
            mandatoryUpdateConfiguration: Stripe.TerminalDeployPlanDeployPlanResourceMandatoryUpdateConfigurationV2,
            name: String,
            preferredDeviceAssets: Stripe.TerminalPreferredDeviceAssetsV2,
            rolloutPercentages: [Int64],
            status: Stripe.TerminalDeployPlan.Status,
            totalDeviceCount: Int64,
            uninstallDeployStatuses: [Stripe.TerminalDeployPlanDeployPlanResourceUninstallationStatus],
            description: String? = nil
        ) {
            self.activatedRolloutStages = activatedRolloutStages
            self.created = created
            self.currentRolloutStage = currentRolloutStage
            self.deviceAssetVersionsToInstall = deviceAssetVersionsToInstall
            self.deviceAssetsToUninstall = deviceAssetsToUninstall
            self.deviceDeployGroup = deviceDeployGroup
            self.id = id
            self.installDeployStatuses = installDeployStatuses
            self.livemode = livemode
            self.mandatoryUpdateConfiguration = mandatoryUpdateConfiguration
            self.name = name
            self.preferredDeviceAssets = preferredDeviceAssets
            self.rolloutPercentages = rolloutPercentages
            self.status = status
            self.totalDeviceCount = totalDeviceCount
            self.uninstallDeployStatuses = uninstallDeployStatuses
            self.description = description
            self.object = .terminalDeployPlan
        }

        private init(
            activatedRolloutStages: [Stripe.TerminalDeployPlanDeployPlanResourceRolloutStageInfo],
            created: Int64,
            currentRolloutStage: Stripe.TerminalDeployPlanDeployPlanResourceRolloutStageInfo,
            deviceAssetVersionsToInstall: [String],
            deviceAssetsToUninstall: [String],
            deviceDeployGroup: String,
            id: String,
            installDeployStatuses: [Stripe.TerminalDeployPlanDeployPlanResourceInstallationStatus],
            livemode: Bool,
            mandatoryUpdateConfiguration: Stripe.TerminalDeployPlanDeployPlanResourceMandatoryUpdateConfigurationV2,
            name: String,
            object: Stripe.TerminalDeployPlan.Object,
            preferredDeviceAssets: Stripe.TerminalPreferredDeviceAssetsV2,
            rolloutPercentages: [Int64],
            status: Stripe.TerminalDeployPlan.Status,
            totalDeviceCount: Int64,
            uninstallDeployStatuses: [Stripe.TerminalDeployPlanDeployPlanResourceUninstallationStatus],
            description: String?
        ) {
            self.activatedRolloutStages = activatedRolloutStages
            self.created = created
            self.currentRolloutStage = currentRolloutStage
            self.deviceAssetVersionsToInstall = deviceAssetVersionsToInstall
            self.deviceAssetsToUninstall = deviceAssetsToUninstall
            self.deviceDeployGroup = deviceDeployGroup
            self.id = id
            self.installDeployStatuses = installDeployStatuses
            self.livemode = livemode
            self.mandatoryUpdateConfiguration = mandatoryUpdateConfiguration
            self.name = name
            self.object = object
            self.preferredDeviceAssets = preferredDeviceAssets
            self.rolloutPercentages = rolloutPercentages
            self.status = status
            self.totalDeviceCount = totalDeviceCount
            self.uninstallDeployStatuses = uninstallDeployStatuses
            self.description = description
        }
    }
}

extension Stripe.TerminalDeployPlan.Object {
    public var description: String { rawValue }
}

extension Stripe.TerminalDeployPlan.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "canceled": .canceled
            case "completed": .completed
            case "paused": .paused
            case "submitted": .submitted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .canceled: "canceled"
        case .completed: "completed"
        case .paused: "paused"
        case .submitted: "submitted"
        case .other(let value): value
        }
    }
}

extension Stripe.TerminalDeployPlan {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case terminalDeployPlan = "terminal.deploy_plan"
    }
}

extension Stripe.TerminalDeployPlan {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case canceled
        case completed
        case paused
        case submitted
        case other(String)
    }
}
