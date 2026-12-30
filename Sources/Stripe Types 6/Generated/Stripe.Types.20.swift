import Coder_Macros
public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalDeviceDeployGroup: Hashable, Sendable, JSON.Coded {
        public var compatibleDeviceTypes: [Stripe.TerminalDeviceDeployGroup.CompatibleDeviceTypes]
        @Named("connected_devices_last_24_hours_count")
        public var connectedDevicesLast24HoursCount: Int64
        public var created: Int64
        public var currentDeviceAssetVersions: [Stripe.Expandable<Stripe.TerminalDeviceAssetVersion>]
        public var id: String
        public var isDefault: Bool
        public var livemode: Bool
        public var name: String
        public let object: Stripe.TerminalDeviceDeployGroup.Object
        public var preferredDeviceAssets: Stripe.TerminalPreferredDeviceAssetsV2
        public var totalDeviceCount: Int64

        public init(
            compatibleDeviceTypes: [Stripe.TerminalDeviceDeployGroup.CompatibleDeviceTypes],
            connectedDevicesLast24HoursCount: Int64,
            created: Int64,
            currentDeviceAssetVersions: [Stripe.Expandable<Stripe.TerminalDeviceAssetVersion>],
            id: String,
            isDefault: Bool,
            livemode: Bool,
            name: String,
            preferredDeviceAssets: Stripe.TerminalPreferredDeviceAssetsV2,
            totalDeviceCount: Int64
        ) {
            self.compatibleDeviceTypes = compatibleDeviceTypes
            self.connectedDevicesLast24HoursCount = connectedDevicesLast24HoursCount
            self.created = created
            self.currentDeviceAssetVersions = currentDeviceAssetVersions
            self.id = id
            self.isDefault = isDefault
            self.livemode = livemode
            self.name = name
            self.preferredDeviceAssets = preferredDeviceAssets
            self.totalDeviceCount = totalDeviceCount
            self.object = .terminalDeviceDeployGroup
        }

        private init(
            compatibleDeviceTypes: [Stripe.TerminalDeviceDeployGroup.CompatibleDeviceTypes],
            connectedDevicesLast24HoursCount: Int64,
            created: Int64,
            currentDeviceAssetVersions: [Stripe.Expandable<Stripe.TerminalDeviceAssetVersion>],
            id: String,
            isDefault: Bool,
            livemode: Bool,
            name: String,
            object: Stripe.TerminalDeviceDeployGroup.Object,
            preferredDeviceAssets: Stripe.TerminalPreferredDeviceAssetsV2,
            totalDeviceCount: Int64
        ) {
            self.compatibleDeviceTypes = compatibleDeviceTypes
            self.connectedDevicesLast24HoursCount = connectedDevicesLast24HoursCount
            self.created = created
            self.currentDeviceAssetVersions = currentDeviceAssetVersions
            self.id = id
            self.isDefault = isDefault
            self.livemode = livemode
            self.name = name
            self.object = object
            self.preferredDeviceAssets = preferredDeviceAssets
            self.totalDeviceCount = totalDeviceCount
        }
    }
}

extension Stripe.TerminalDeviceDeployGroup.CompatibleDeviceTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "stripe_s700": .stripeS700
            case "stripe_s700_devkit": .stripeS700Devkit
            case "stripe_s710": .stripeS710
            case "stripe_s710_devkit": .stripeS710Devkit
            case "stripe_t600": .stripeT600
            case "stripe_t600_devkit": .stripeT600Devkit
            case "verifone_ux700": .verifoneUx700
            case "verifone_ux700_devkit": .verifoneUx700Devkit
            case "verifone_v660p": .verifoneV660p
            case "verifone_v660p_devkit": .verifoneV660pDevkit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stripeS700: "stripe_s700"
        case .stripeS700Devkit: "stripe_s700_devkit"
        case .stripeS710: "stripe_s710"
        case .stripeS710Devkit: "stripe_s710_devkit"
        case .stripeT600: "stripe_t600"
        case .stripeT600Devkit: "stripe_t600_devkit"
        case .verifoneUx700: "verifone_ux700"
        case .verifoneUx700Devkit: "verifone_ux700_devkit"
        case .verifoneV660p: "verifone_v660p"
        case .verifoneV660pDevkit: "verifone_v660p_devkit"
        case .other(let value): value
        }
    }
}

extension Stripe.TerminalDeviceDeployGroup.Object {
    public var description: String { rawValue }
}

extension Stripe.TerminalDeviceDeployGroup {
    public enum CompatibleDeviceTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stripeS700
        case stripeS700Devkit
        case stripeS710
        case stripeS710Devkit
        case stripeT600
        case stripeT600Devkit
        case verifoneUx700
        case verifoneUx700Devkit
        case verifoneV660p
        case verifoneV660pDevkit
        case other(String)
    }
}

extension Stripe.TerminalDeviceDeployGroup {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case terminalDeviceDeployGroup = "terminal.device_deploy_group"
    }
}
