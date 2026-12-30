public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuingToken: Hashable, Sendable, JSON.Coded {
        public var card: Stripe.Expandable<Stripe.IssuingCard>
        public var created: Int64
        public var id: String
        public var livemode: Bool
        public var network: Stripe.IssuingToken.Network
        public var networkUpdatedAt: Int64
        public let object: Stripe.IssuingToken.Object
        public var status: Stripe.IssuingToken.Status
        public var deviceFingerprint: String?
        public var last4: String?
        public var networkData: Stripe.IssuingNetworkTokenNetworkData?
        public var walletProvider: Stripe.IssuingToken.WalletProvider?

        @inline(never)
        public init(
            card: Stripe.Expandable<Stripe.IssuingCard>,
            created: Int64,
            id: String,
            livemode: Bool,
            network: Stripe.IssuingToken.Network,
            networkUpdatedAt: Int64,
            status: Stripe.IssuingToken.Status,
            deviceFingerprint: String? = nil,
            last4: String? = nil,
            networkData: Stripe.IssuingNetworkTokenNetworkData? = nil,
            walletProvider: Stripe.IssuingToken.WalletProvider? = nil
        ) {
            self.card = card
            self.created = created
            self.id = id
            self.livemode = livemode
            self.network = network
            self.networkUpdatedAt = networkUpdatedAt
            self.status = status
            self.deviceFingerprint = deviceFingerprint
            self.last4 = last4
            self.networkData = networkData
            self.walletProvider = walletProvider
            self.object = .issuingToken
        }

        private init(
            card: Stripe.Expandable<Stripe.IssuingCard>,
            created: Int64,
            id: String,
            livemode: Bool,
            network: Stripe.IssuingToken.Network,
            networkUpdatedAt: Int64,
            object: Stripe.IssuingToken.Object,
            status: Stripe.IssuingToken.Status,
            deviceFingerprint: String?,
            last4: String?,
            networkData: Stripe.IssuingNetworkTokenNetworkData?,
            walletProvider: Stripe.IssuingToken.WalletProvider?
        ) {
            self.card = card
            self.created = created
            self.id = id
            self.livemode = livemode
            self.network = network
            self.networkUpdatedAt = networkUpdatedAt
            self.object = object
            self.status = status
            self.deviceFingerprint = deviceFingerprint
            self.last4 = last4
            self.networkData = networkData
            self.walletProvider = walletProvider
        }
    }
}

extension Stripe.IssuingToken.Network {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "mastercard": .mastercard
            case "visa": .visa
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mastercard: "mastercard"
        case .visa: "visa"
        case .other(let value): value
        }
    }
}

extension Stripe.IssuingToken.Object {
    public var description: String { rawValue }
}

extension Stripe.IssuingToken.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "deleted": .deleted
            case "requested": .requested
            case "suspended": .suspended
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .deleted: "deleted"
        case .requested: "requested"
        case .suspended: "suspended"
        case .other(let value): value
        }
    }
}

extension Stripe.IssuingToken.WalletProvider {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "apple_pay": .applePay
            case "google_pay": .googlePay
            case "samsung_pay": .samsungPay
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .applePay: "apple_pay"
        case .googlePay: "google_pay"
        case .samsungPay: "samsung_pay"
        case .other(let value): value
        }
    }
}

extension Stripe.IssuingToken {
    public enum Network: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mastercard
        case visa
        case other(String)
    }
}

extension Stripe.IssuingToken {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case issuingToken = "issuing.token"
    }
}

extension Stripe.IssuingToken {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case deleted
        case requested
        case suspended
        case other(String)
    }
}

extension Stripe.IssuingToken {
    public enum WalletProvider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case applePay
        case googlePay
        case samsungPay
        case other(String)
    }
}
