public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuingPhysicalBundle: Hashable, Sendable, JSON.Coded {
        public var features: Stripe.IssuingPhysicalBundleFeatures
        public var id: String
        public var livemode: Bool
        public var name: String
        public let object: Stripe.IssuingPhysicalBundle.Object
        public var status: Stripe.IssuingPhysicalBundle.Status
        public var type: Stripe.IssuingPhysicalBundle.TypeValue

        public init(
            features: Stripe.IssuingPhysicalBundleFeatures,
            id: String,
            livemode: Bool,
            name: String,
            status: Stripe.IssuingPhysicalBundle.Status,
            type: Stripe.IssuingPhysicalBundle.TypeValue
        ) {
            self.features = features
            self.id = id
            self.livemode = livemode
            self.name = name
            self.status = status
            self.type = type
            self.object = .issuingPhysicalBundle
        }

        private init(
            features: Stripe.IssuingPhysicalBundleFeatures,
            id: String,
            livemode: Bool,
            name: String,
            object: Stripe.IssuingPhysicalBundle.Object,
            status: Stripe.IssuingPhysicalBundle.Status,
            type: Stripe.IssuingPhysicalBundle.TypeValue
        ) {
            self.features = features
            self.id = id
            self.livemode = livemode
            self.name = name
            self.object = object
            self.status = status
            self.type = type
        }
    }
}

extension Stripe.IssuingPhysicalBundle.Object {
    public var description: String { rawValue }
}

extension Stripe.IssuingPhysicalBundle.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "review": .review
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .review: "review"
        case .other(let value): value
        }
    }
}

extension Stripe.IssuingPhysicalBundle.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "custom": .custom
            case "standard": .standard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .custom: "custom"
        case .standard: "standard"
        case .other(let value): value
        }
    }
}

extension Stripe.IssuingPhysicalBundle {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case issuingPhysicalBundle = "issuing.physical_bundle"
    }
}

extension Stripe.IssuingPhysicalBundle {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case review
        case other(String)
    }
}

extension Stripe.IssuingPhysicalBundle {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case custom
        case standard
        case other(String)
    }
}
