public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentFlowsIndustryMetadataLodgingDataResourceLodgingSupplementaryAccommodation: Hashable, Sendable, JSON.Coded {
        public var accommodationType: Stripe.PaymentFlowsIndustryMetadataLodgingDataResourceLodgingSupplementaryAccommodation.AccommodationType?
        public var bedType: String?
        public var dailyRateAmount: Int64?
        public var nights: Int64?
        public var numberOfRooms: Int64?
        public var rateType: String?
        public var smokingIndicator: Bool?

        public init(
            accommodationType: Stripe.PaymentFlowsIndustryMetadataLodgingDataResourceLodgingSupplementaryAccommodation.AccommodationType? = nil,
            bedType: String? = nil,
            dailyRateAmount: Int64? = nil,
            nights: Int64? = nil,
            numberOfRooms: Int64? = nil,
            rateType: String? = nil,
            smokingIndicator: Bool? = nil
        ) {
            self.accommodationType = accommodationType
            self.bedType = bedType
            self.dailyRateAmount = dailyRateAmount
            self.nights = nights
            self.numberOfRooms = numberOfRooms
            self.rateType = rateType
            self.smokingIndicator = smokingIndicator
        }
    }
}

extension Stripe.PaymentFlowsIndustryMetadataLodgingDataResourceLodgingSupplementaryAccommodation.AccommodationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "apartment": .apartment
            case "cabana": .cabana
            case "house": .house
            case "penthouse": .penthouse
            case "room": .room
            case "standard": .standard
            case "suite": .suite
            case "villa": .villa
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .apartment: "apartment"
        case .cabana: "cabana"
        case .house: "house"
        case .penthouse: "penthouse"
        case .room: "room"
        case .standard: "standard"
        case .suite: "suite"
        case .villa: "villa"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentFlowsIndustryMetadataLodgingDataResourceLodgingSupplementaryAccommodation {
    public enum AccommodationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case apartment
        case cabana
        case house
        case penthouse
        case room
        case standard
        case suite
        case villa
        case other(String)
    }
}
