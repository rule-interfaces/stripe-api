public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentFlowsIndustryMetadataCarRentalDataResourceCarRentalSupplementaryVehicle: Hashable, Sendable, JSON.Coded {
        public var make: String?
        public var model: String?
        public var odometer: Int64?
        public var type: Stripe.PaymentFlowsIndustryMetadataCarRentalDataResourceCarRentalSupplementaryVehicle.TypeValue?
        public var vehicleClass: Stripe.PaymentFlowsIndustryMetadataCarRentalDataResourceCarRentalSupplementaryVehicle.VehicleClass?
        public var vehicleIdentificationNumber: String?

        public init(
            make: String? = nil,
            model: String? = nil,
            odometer: Int64? = nil,
            type: Stripe.PaymentFlowsIndustryMetadataCarRentalDataResourceCarRentalSupplementaryVehicle.TypeValue? = nil,
            vehicleClass: Stripe.PaymentFlowsIndustryMetadataCarRentalDataResourceCarRentalSupplementaryVehicle.VehicleClass? = nil,
            vehicleIdentificationNumber: String? = nil
        ) {
            self.make = make
            self.model = model
            self.odometer = odometer
            self.type = type
            self.vehicleClass = vehicleClass
            self.vehicleIdentificationNumber = vehicleIdentificationNumber
        }
    }
}

extension Stripe.PaymentFlowsIndustryMetadataCarRentalDataResourceCarRentalSupplementaryVehicle.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cargo_van": .cargoVan
            case "compact": .compact
            case "economy": .economy
            case "exotic": .exotic
            case "exotic_suv": .exoticSuv
            case "fifteen_passenger_van": .fifteenPassengerVan
            case "four_wheel_drive": .fourWheelDrive
            case "full_size": .fullSize
            case "intermediate": .intermediate
            case "large_suv": .largeSuv
            case "large_truck": .largeTruck
            case "luxury": .luxury
            case "medium_suv": .mediumSuv
            case "midsize": .midsize
            case "mini": .mini
            case "minivan": .minivan
            case "miscellaneous": .miscellaneous
            case "moped": .moped
            case "moving_van": .movingVan
            case "premium": .premium
            case "regular": .regular
            case "small_medium_truck": .smallMediumTruck
            case "small_suv": .smallSuv
            case "special": .special
            case "standard": .standard
            case "stretch": .stretch
            case "subcompact": .subcompact
            case "taxi": .taxi
            case "twelve_foot_truck": .twelveFootTruck
            case "twelve_passenger_van": .twelvePassengerVan
            case "twenty_foot_truck": .twentyFootTruck
            case "twenty_four_foot_truck": .twentyFourFootTruck
            case "twenty_six_foot_truck": .twentySixFootTruck
            case "unique": .unique
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cargoVan: "cargo_van"
        case .compact: "compact"
        case .economy: "economy"
        case .exotic: "exotic"
        case .exoticSuv: "exotic_suv"
        case .fifteenPassengerVan: "fifteen_passenger_van"
        case .fourWheelDrive: "four_wheel_drive"
        case .fullSize: "full_size"
        case .intermediate: "intermediate"
        case .largeSuv: "large_suv"
        case .largeTruck: "large_truck"
        case .luxury: "luxury"
        case .mediumSuv: "medium_suv"
        case .midsize: "midsize"
        case .mini: "mini"
        case .minivan: "minivan"
        case .miscellaneous: "miscellaneous"
        case .moped: "moped"
        case .movingVan: "moving_van"
        case .premium: "premium"
        case .regular: "regular"
        case .smallMediumTruck: "small_medium_truck"
        case .smallSuv: "small_suv"
        case .special: "special"
        case .standard: "standard"
        case .stretch: "stretch"
        case .subcompact: "subcompact"
        case .taxi: "taxi"
        case .twelveFootTruck: "twelve_foot_truck"
        case .twelvePassengerVan: "twelve_passenger_van"
        case .twentyFootTruck: "twenty_foot_truck"
        case .twentyFourFootTruck: "twenty_four_foot_truck"
        case .twentySixFootTruck: "twenty_six_foot_truck"
        case .unique: "unique"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentFlowsIndustryMetadataCarRentalDataResourceCarRentalSupplementaryVehicle.VehicleClass {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "business": .business
            case "economy": .economy
            case "first_class": .firstClass
            case "premium_economy": .premiumEconomy
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .business: "business"
        case .economy: "economy"
        case .firstClass: "first_class"
        case .premiumEconomy: "premium_economy"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentFlowsIndustryMetadataCarRentalDataResourceCarRentalSupplementaryVehicle {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cargoVan
        case compact
        case economy
        case exotic
        case exoticSuv
        case fifteenPassengerVan
        case fourWheelDrive
        case fullSize
        case intermediate
        case largeSuv
        case largeTruck
        case luxury
        case mediumSuv
        case midsize
        case mini
        case minivan
        case miscellaneous
        case moped
        case movingVan
        case premium
        case regular
        case smallMediumTruck
        case smallSuv
        case special
        case standard
        case stretch
        case subcompact
        case taxi
        case twelveFootTruck
        case twelvePassengerVan
        case twentyFootTruck
        case twentyFourFootTruck
        case twentySixFootTruck
        case unique
        case other(String)
    }
}

extension Stripe.PaymentFlowsIndustryMetadataCarRentalDataResourceCarRentalSupplementaryVehicle {
    public enum VehicleClass: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case business
        case economy
        case firstClass
        case premiumEconomy
        case other(String)
    }
}
