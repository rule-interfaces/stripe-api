public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxProductRegistrationsResourceCountryOptionsUnitedStates: Hashable, Sendable, JSON.Coded {
        public var state: String
        public var type: Stripe.TaxProductRegistrationsResourceCountryOptionsUnitedStates.TypeValue
        public var admissionsTax: Stripe.TaxProductRegistrationsResourceCountryOptionsUsAdmissionsTax?
        public var attendanceTax: Stripe.TaxProductRegistrationsResourceCountryOptionsUsAttendanceTax?
        public var entertainmentTax: Stripe.TaxProductRegistrationsResourceCountryOptionsUsEntertainmentTax?
        public var grossReceiptsTax: Stripe.TaxProductRegistrationsResourceCountryOptionsUsGrossReceiptsTax?
        public var hospitalityTax: Stripe.TaxProductRegistrationsResourceCountryOptionsUsHospitalityTax?
        public var localAmusementTax: Stripe.TaxProductRegistrationsResourceCountryOptionsUsLocalAmusementTax?
        public var localLeaseTax: Stripe.TaxProductRegistrationsResourceCountryOptionsUsLocalLeaseTax?
        public var luxuryTax: Stripe.TaxProductRegistrationsResourceCountryOptionsUsLuxuryTax?
        public var massTransitParkingTax: Stripe.TaxProductRegistrationsResourceCountryOptionsUsMassTransitParkingTax?
        public var parkingTax: Stripe.TaxProductRegistrationsResourceCountryOptionsUsParkingTax?
        public var resortTax: Stripe.TaxProductRegistrationsResourceCountryOptionsUsResortTax?
        public var stateSalesTax: Stripe.TaxProductRegistrationsResourceCountryOptionsUsStateSalesTax?
        public var tourismTax: Stripe.TaxProductRegistrationsResourceCountryOptionsUsTourismTax?
        public var utilityUsersTax: Stripe.TaxProductRegistrationsResourceCountryOptionsUsUtilityUsersTax?

        public init(
            state: String,
            type: Stripe.TaxProductRegistrationsResourceCountryOptionsUnitedStates.TypeValue,
            admissionsTax: Stripe.TaxProductRegistrationsResourceCountryOptionsUsAdmissionsTax? = nil,
            attendanceTax: Stripe.TaxProductRegistrationsResourceCountryOptionsUsAttendanceTax? = nil,
            entertainmentTax: Stripe.TaxProductRegistrationsResourceCountryOptionsUsEntertainmentTax? = nil,
            grossReceiptsTax: Stripe.TaxProductRegistrationsResourceCountryOptionsUsGrossReceiptsTax? = nil,
            hospitalityTax: Stripe.TaxProductRegistrationsResourceCountryOptionsUsHospitalityTax? = nil,
            localAmusementTax: Stripe.TaxProductRegistrationsResourceCountryOptionsUsLocalAmusementTax? = nil,
            localLeaseTax: Stripe.TaxProductRegistrationsResourceCountryOptionsUsLocalLeaseTax? = nil,
            luxuryTax: Stripe.TaxProductRegistrationsResourceCountryOptionsUsLuxuryTax? = nil,
            massTransitParkingTax: Stripe.TaxProductRegistrationsResourceCountryOptionsUsMassTransitParkingTax? = nil,
            parkingTax: Stripe.TaxProductRegistrationsResourceCountryOptionsUsParkingTax? = nil,
            resortTax: Stripe.TaxProductRegistrationsResourceCountryOptionsUsResortTax? = nil,
            stateSalesTax: Stripe.TaxProductRegistrationsResourceCountryOptionsUsStateSalesTax? = nil,
            tourismTax: Stripe.TaxProductRegistrationsResourceCountryOptionsUsTourismTax? = nil,
            utilityUsersTax: Stripe.TaxProductRegistrationsResourceCountryOptionsUsUtilityUsersTax? = nil
        ) {
            self.state = state
            self.type = type
            self.admissionsTax = admissionsTax
            self.attendanceTax = attendanceTax
            self.entertainmentTax = entertainmentTax
            self.grossReceiptsTax = grossReceiptsTax
            self.hospitalityTax = hospitalityTax
            self.localAmusementTax = localAmusementTax
            self.localLeaseTax = localLeaseTax
            self.luxuryTax = luxuryTax
            self.massTransitParkingTax = massTransitParkingTax
            self.parkingTax = parkingTax
            self.resortTax = resortTax
            self.stateSalesTax = stateSalesTax
            self.tourismTax = tourismTax
            self.utilityUsersTax = utilityUsersTax
        }
    }
}

extension Stripe.TaxProductRegistrationsResourceCountryOptionsUnitedStates.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "admissions_tax": .admissionsTax
            case "attendance_tax": .attendanceTax
            case "digital_excise_tax": .digitalExciseTax
            case "entertainment_tax": .entertainmentTax
            case "gross_receipts_tax": .grossReceiptsTax
            case "hospitality_tax": .hospitalityTax
            case "local_amusement_tax": .localAmusementTax
            case "local_lease_tax": .localLeaseTax
            case "luxury_tax": .luxuryTax
            case "mass_transit_parking_tax": .massTransitParkingTax
            case "parking_tax": .parkingTax
            case "resort_tax": .resortTax
            case "state_communications_tax": .stateCommunicationsTax
            case "state_retail_delivery_fee": .stateRetailDeliveryFee
            case "state_sales_tax": .stateSalesTax
            case "tourism_tax": .tourismTax
            case "utility_users_tax": .utilityUsersTax
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .admissionsTax: "admissions_tax"
        case .attendanceTax: "attendance_tax"
        case .digitalExciseTax: "digital_excise_tax"
        case .entertainmentTax: "entertainment_tax"
        case .grossReceiptsTax: "gross_receipts_tax"
        case .hospitalityTax: "hospitality_tax"
        case .localAmusementTax: "local_amusement_tax"
        case .localLeaseTax: "local_lease_tax"
        case .luxuryTax: "luxury_tax"
        case .massTransitParkingTax: "mass_transit_parking_tax"
        case .parkingTax: "parking_tax"
        case .resortTax: "resort_tax"
        case .stateCommunicationsTax: "state_communications_tax"
        case .stateRetailDeliveryFee: "state_retail_delivery_fee"
        case .stateSalesTax: "state_sales_tax"
        case .tourismTax: "tourism_tax"
        case .utilityUsersTax: "utility_users_tax"
        case .other(let value): value
        }
    }
}

extension Stripe.TaxProductRegistrationsResourceCountryOptionsUnitedStates {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admissionsTax
        case attendanceTax
        case digitalExciseTax
        case entertainmentTax
        case grossReceiptsTax
        case hospitalityTax
        case localAmusementTax
        case localLeaseTax
        case luxuryTax
        case massTransitParkingTax
        case parkingTax
        case resortTax
        case stateCommunicationsTax
        case stateRetailDeliveryFee
        case stateSalesTax
        case tourismTax
        case utilityUsersTax
        case other(String)
    }
}
