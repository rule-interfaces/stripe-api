public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentFlowsIndustryMetadataLodgingDataResourceLodgingSupplementaryHost: Hashable, Sendable, JSON.Coded {
        public var address: Stripe.Address?
        public var countryOfDomicile: String?
        public var hostReference: String?
        public var hostType: Stripe.PaymentFlowsIndustryMetadataLodgingDataResourceLodgingSupplementaryHost.HostType?
        public var name: String?
        public var numberOfReservations: Int64?
        public var propertyPhoneNumber: String?
        public var registeredAt: Int64?

        public init(
            address: Stripe.Address? = nil,
            countryOfDomicile: String? = nil,
            hostReference: String? = nil,
            hostType: Stripe.PaymentFlowsIndustryMetadataLodgingDataResourceLodgingSupplementaryHost.HostType? = nil,
            name: String? = nil,
            numberOfReservations: Int64? = nil,
            propertyPhoneNumber: String? = nil,
            registeredAt: Int64? = nil
        ) {
            self.address = address
            self.countryOfDomicile = countryOfDomicile
            self.hostReference = hostReference
            self.hostType = hostType
            self.name = name
            self.numberOfReservations = numberOfReservations
            self.propertyPhoneNumber = propertyPhoneNumber
            self.registeredAt = registeredAt
        }
    }
}

extension Stripe.PaymentFlowsIndustryMetadataLodgingDataResourceLodgingSupplementaryHost.HostType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "hostel": .hostel
            case "hotel": .hotel
            case "owner": .owner
            case "rental_agency": .rentalAgency
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .hostel: "hostel"
        case .hotel: "hotel"
        case .owner: "owner"
        case .rentalAgency: "rental_agency"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentFlowsIndustryMetadataLodgingDataResourceLodgingSupplementaryHost {
    public enum HostType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hostel
        case hotel
        case owner
        case rentalAgency
        case other(String)
    }
}
