public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuingPersonalizationDesign: Hashable, Sendable, JSON.Coded {
        public var created: Int64
        public var id: String
        public var livemode: Bool
        public var metadata: [String: String]
        public let object: Stripe.IssuingPersonalizationDesign.Object
        public var physicalBundle: Stripe.Expandable<Stripe.IssuingPhysicalBundle>
        public var preferences: Stripe.IssuingPersonalizationDesignPreferences
        public var rejectionReasons: Stripe.IssuingPersonalizationDesignRejectionReasons
        public var status: Stripe.IssuingPersonalizationDesign.Status
        public var cardLogo: Stripe.Expandable<Stripe.File>?
        public var carrierText: Stripe.IssuingPersonalizationDesignCarrierText?
        public var lookupKey: String?
        public var name: String?

        public init(
            created: Int64,
            id: String,
            livemode: Bool,
            metadata: [String: String],
            physicalBundle: Stripe.Expandable<Stripe.IssuingPhysicalBundle>,
            preferences: Stripe.IssuingPersonalizationDesignPreferences,
            rejectionReasons: Stripe.IssuingPersonalizationDesignRejectionReasons,
            status: Stripe.IssuingPersonalizationDesign.Status,
            cardLogo: Stripe.Expandable<Stripe.File>? = nil,
            carrierText: Stripe.IssuingPersonalizationDesignCarrierText? = nil,
            lookupKey: String? = nil,
            name: String? = nil
        ) {
            self.created = created
            self.id = id
            self.livemode = livemode
            self.metadata = metadata
            self.physicalBundle = physicalBundle
            self.preferences = preferences
            self.rejectionReasons = rejectionReasons
            self.status = status
            self.cardLogo = cardLogo
            self.carrierText = carrierText
            self.lookupKey = lookupKey
            self.name = name
            self.object = .issuingPersonalizationDesign
        }

        private init(
            created: Int64,
            id: String,
            livemode: Bool,
            metadata: [String: String],
            object: Stripe.IssuingPersonalizationDesign.Object,
            physicalBundle: Stripe.Expandable<Stripe.IssuingPhysicalBundle>,
            preferences: Stripe.IssuingPersonalizationDesignPreferences,
            rejectionReasons: Stripe.IssuingPersonalizationDesignRejectionReasons,
            status: Stripe.IssuingPersonalizationDesign.Status,
            cardLogo: Stripe.Expandable<Stripe.File>?,
            carrierText: Stripe.IssuingPersonalizationDesignCarrierText?,
            lookupKey: String?,
            name: String?
        ) {
            self.created = created
            self.id = id
            self.livemode = livemode
            self.metadata = metadata
            self.object = object
            self.physicalBundle = physicalBundle
            self.preferences = preferences
            self.rejectionReasons = rejectionReasons
            self.status = status
            self.cardLogo = cardLogo
            self.carrierText = carrierText
            self.lookupKey = lookupKey
            self.name = name
        }
    }
}

extension Stripe.IssuingPersonalizationDesign.Object {
    public var description: String { rawValue }
}

extension Stripe.IssuingPersonalizationDesign.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "rejected": .rejected
            case "review": .review
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .rejected: "rejected"
        case .review: "review"
        case .other(let value): value
        }
    }
}

extension Stripe.IssuingPersonalizationDesign {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case issuingPersonalizationDesign = "issuing.personalization_design"
    }
}

extension Stripe.IssuingPersonalizationDesign {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case rejected
        case review
        case other(String)
    }
}
