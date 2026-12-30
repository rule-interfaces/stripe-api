public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClimateSupplier: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var infoUrl: String
        public var livemode: Bool
        public var locations: [Stripe.ClimateRemovalsLocation]
        public var name: String
        public let object: Stripe.ClimateSupplier.Object
        public var removalPathway: Stripe.ClimateSupplier.RemovalPathway

        public init(id: String, infoUrl: String, livemode: Bool, locations: [Stripe.ClimateRemovalsLocation], name: String, removalPathway: Stripe.ClimateSupplier.RemovalPathway) {
            self.id = id
            self.infoUrl = infoUrl
            self.livemode = livemode
            self.locations = locations
            self.name = name
            self.removalPathway = removalPathway
            self.object = .climateSupplier
        }

        private init(
            id: String,
            infoUrl: String,
            livemode: Bool,
            locations: [Stripe.ClimateRemovalsLocation],
            name: String,
            object: Stripe.ClimateSupplier.Object,
            removalPathway: Stripe.ClimateSupplier.RemovalPathway
        ) {
            self.id = id
            self.infoUrl = infoUrl
            self.livemode = livemode
            self.locations = locations
            self.name = name
            self.object = object
            self.removalPathway = removalPathway
        }
    }
}

extension Stripe.ClimateSupplier.Object {
    public var description: String { rawValue }
}

extension Stripe.ClimateSupplier.RemovalPathway {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "biomass_carbon_removal_and_storage": .biomassCarbonRemovalAndStorage
            case "direct_air_capture": .directAirCapture
            case "enhanced_weathering": .enhancedWeathering
            case "marine_carbon_removal": .marineCarbonRemoval
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .biomassCarbonRemovalAndStorage: "biomass_carbon_removal_and_storage"
        case .directAirCapture: "direct_air_capture"
        case .enhancedWeathering: "enhanced_weathering"
        case .marineCarbonRemoval: "marine_carbon_removal"
        case .other(let value): value
        }
    }
}

extension Stripe.ClimateSupplier {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case climateSupplier = "climate.supplier"
    }
}

extension Stripe.ClimateSupplier {
    public enum RemovalPathway: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case biomassCarbonRemovalAndStorage
        case directAirCapture
        case enhancedWeathering
        case marineCarbonRemoval
        case other(String)
    }
}
