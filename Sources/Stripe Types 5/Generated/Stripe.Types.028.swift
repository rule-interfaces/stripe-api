public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalDeviceAsset: Hashable, Sendable, JSON.Coded {
        public var created: Int64
        public var id: String
        public var livemode: Bool
        public var name: String
        public let object: Stripe.TerminalDeviceAsset.Object
        public var status: Stripe.TerminalDeviceAsset.Status
        public let type: Stripe.TerminalDeviceAsset.TypeValue
        public var androidApk: Stripe.TerminalDeviceAssetDeviceAssetResourceAndroidApk?

        public init(created: Int64, id: String, livemode: Bool, name: String, status: Stripe.TerminalDeviceAsset.Status, androidApk: Stripe.TerminalDeviceAssetDeviceAssetResourceAndroidApk? = nil) {
            self.created = created
            self.id = id
            self.livemode = livemode
            self.name = name
            self.status = status
            self.androidApk = androidApk
            self.object = .terminalDeviceAsset
            self.type = .androidApk
        }

        private init(
            created: Int64,
            id: String,
            livemode: Bool,
            name: String,
            object: Stripe.TerminalDeviceAsset.Object,
            status: Stripe.TerminalDeviceAsset.Status,
            type: Stripe.TerminalDeviceAsset.TypeValue,
            androidApk: Stripe.TerminalDeviceAssetDeviceAssetResourceAndroidApk?
        ) {
            self.created = created
            self.id = id
            self.livemode = livemode
            self.name = name
            self.object = object
            self.status = status
            self.type = type
            self.androidApk = androidApk
        }
    }
}

extension Stripe.TerminalDeviceAsset.Object {
    public var description: String { rawValue }
}

extension Stripe.TerminalDeviceAsset.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "archived": .archived
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .archived: "archived"
        case .other(let value): value
        }
    }
}

extension Stripe.TerminalDeviceAsset.TypeValue {
    public var description: String { rawValue }
}

extension Stripe.TerminalDeviceAsset {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case terminalDeviceAsset = "terminal.device_asset"
    }
}

extension Stripe.TerminalDeviceAsset {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case archived
        case other(String)
    }
}

extension Stripe.TerminalDeviceAsset {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case androidApk = "android_apk"
    }
}
