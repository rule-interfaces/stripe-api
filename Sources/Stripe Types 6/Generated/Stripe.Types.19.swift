public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalDeviceAssetVersion: Hashable, Sendable, JSON.Coded {
        public var compatibleDeviceTypes: [Stripe.TerminalDeviceAssetVersion.CompatibleDeviceTypes]
        public var created: Int64
        public var deviceAsset: String
        public var file: String
        public var id: String
        public var livemode: Bool
        public let object: Stripe.TerminalDeviceAssetVersion.Object
        public var status: Stripe.TerminalDeviceAssetVersion.Status
        public let type: Stripe.TerminalDeviceAssetVersion.TypeValue
        public var androidApk: Stripe.TerminalDeviceAssetVersionDeviceAssetVersionResourceAndroidApk?

        public init(
            compatibleDeviceTypes: [Stripe.TerminalDeviceAssetVersion.CompatibleDeviceTypes],
            created: Int64,
            deviceAsset: String,
            file: String,
            id: String,
            livemode: Bool,
            status: Stripe.TerminalDeviceAssetVersion.Status,
            androidApk: Stripe.TerminalDeviceAssetVersionDeviceAssetVersionResourceAndroidApk? = nil
        ) {
            self.compatibleDeviceTypes = compatibleDeviceTypes
            self.created = created
            self.deviceAsset = deviceAsset
            self.file = file
            self.id = id
            self.livemode = livemode
            self.status = status
            self.androidApk = androidApk
            self.object = .terminalDeviceAssetVersion
            self.type = .androidApk
        }

        private init(
            compatibleDeviceTypes: [Stripe.TerminalDeviceAssetVersion.CompatibleDeviceTypes],
            created: Int64,
            deviceAsset: String,
            file: String,
            id: String,
            livemode: Bool,
            object: Stripe.TerminalDeviceAssetVersion.Object,
            status: Stripe.TerminalDeviceAssetVersion.Status,
            type: Stripe.TerminalDeviceAssetVersion.TypeValue,
            androidApk: Stripe.TerminalDeviceAssetVersionDeviceAssetVersionResourceAndroidApk?
        ) {
            self.compatibleDeviceTypes = compatibleDeviceTypes
            self.created = created
            self.deviceAsset = deviceAsset
            self.file = file
            self.id = id
            self.livemode = livemode
            self.object = object
            self.status = status
            self.type = type
            self.androidApk = androidApk
        }
    }
}

extension Stripe.TerminalDeviceAssetVersion.CompatibleDeviceTypes {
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

extension Stripe.TerminalDeviceAssetVersion.Object {
    public var description: String { rawValue }
}

extension Stripe.TerminalDeviceAssetVersion.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "approved": .approved
            case "archived": .archived
            case "awaiting_review": .awaitingReview
            case "rejected": .rejected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approved: "approved"
        case .archived: "archived"
        case .awaitingReview: "awaiting_review"
        case .rejected: "rejected"
        case .other(let value): value
        }
    }
}

extension Stripe.TerminalDeviceAssetVersion.TypeValue {
    public var description: String { rawValue }
}

extension Stripe.TerminalDeviceAssetVersion {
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

extension Stripe.TerminalDeviceAssetVersion {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case terminalDeviceAssetVersion = "terminal.device_asset_version"
    }
}

extension Stripe.TerminalDeviceAssetVersion {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case archived
        case awaitingReview
        case rejected
        case other(String)
    }
}

extension Stripe.TerminalDeviceAssetVersion {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case androidApk = "android_apk"
    }
}
