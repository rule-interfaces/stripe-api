public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GelatoSessionDocumentOptions: Hashable, Sendable, JSON.Coded {
        public var allowedTypes: [Stripe.GelatoSessionDocumentOptions.AllowedTypes]?
        public var requireIdNumber: Bool?
        public var requireLiveCapture: Bool?
        public var requireMatchingSelfie: Bool?

        public init(allowedTypes: [Stripe.GelatoSessionDocumentOptions.AllowedTypes]? = nil, requireIdNumber: Bool? = nil, requireLiveCapture: Bool? = nil, requireMatchingSelfie: Bool? = nil) {
            self.allowedTypes = allowedTypes
            self.requireIdNumber = requireIdNumber
            self.requireLiveCapture = requireLiveCapture
            self.requireMatchingSelfie = requireMatchingSelfie
        }
    }
}

extension Stripe.GelatoSessionDocumentOptions.AllowedTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "driving_license": .drivingLicense
            case "id_card": .idCard
            case "passport": .passport
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .drivingLicense: "driving_license"
        case .idCard: "id_card"
        case .passport: "passport"
        case .other(let value): value
        }
    }
}

extension Stripe.GelatoSessionDocumentOptions {
    public enum AllowedTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case drivingLicense
        case idCard
        case passport
        case other(String)
    }
}
