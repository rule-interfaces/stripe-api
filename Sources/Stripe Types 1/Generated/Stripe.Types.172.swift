public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuingNetworkTokenDevice: Hashable, Sendable, JSON.Coded {
        public var deviceFingerprint: String?
        public var ipAddress: String?
        public var location: String?
        public var name: String?
        public var phoneNumber: String?
        public var type: Stripe.IssuingNetworkTokenDevice.TypeValue?

        public init(
            deviceFingerprint: String? = nil,
            ipAddress: String? = nil,
            location: String? = nil,
            name: String? = nil,
            phoneNumber: String? = nil,
            type: Stripe.IssuingNetworkTokenDevice.TypeValue? = nil
        ) {
            self.deviceFingerprint = deviceFingerprint
            self.ipAddress = ipAddress
            self.location = location
            self.name = name
            self.phoneNumber = phoneNumber
            self.type = type
        }
    }
}

extension Stripe.IssuingNetworkTokenDevice.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "other": .other
            case "phone": .phone
            case "watch": .watch
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .other: "other"
        case .phone: "phone"
        case .watch: "watch"
        case .otherValue(let value): value
        }
    }
}

extension Stripe.IssuingNetworkTokenDevice {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case other
        case phone
        case watch
        case otherValue(String)
    }
}
