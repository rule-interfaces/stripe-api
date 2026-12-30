public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxProductResourceTaxRateDetails: Hashable, Sendable, JSON.Coded {
        public var percentageDecimal: String
        public var country: String?
        public var flatAmount: Stripe.TaxRateFlatAmount?
        public var rateType: Stripe.TaxProductResourceTaxRateDetails.RateType?
        public var state: String?
        public var taxType: Stripe.TaxProductResourceTaxRateDetails.TaxType?

        public init(
            percentageDecimal: String,
            country: String? = nil,
            flatAmount: Stripe.TaxRateFlatAmount? = nil,
            rateType: Stripe.TaxProductResourceTaxRateDetails.RateType? = nil,
            state: String? = nil,
            taxType: Stripe.TaxProductResourceTaxRateDetails.TaxType? = nil
        ) {
            self.percentageDecimal = percentageDecimal
            self.country = country
            self.flatAmount = flatAmount
            self.rateType = rateType
            self.state = state
            self.taxType = taxType
        }
    }
}

extension Stripe.TaxProductResourceTaxRateDetails.RateType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "flat_amount": .flatAmount
            case "percentage": .percentage
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .flatAmount: "flat_amount"
        case .percentage: "percentage"
        case .other(let value): value
        }
    }
}

extension Stripe.TaxProductResourceTaxRateDetails.TaxType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "admissions_tax": .admissionsTax
            case "amusement_tax": .amusementTax
            case "attendance_tax": .attendanceTax
            case "communications_tax": .communicationsTax
            case "digital_excise_tax": .digitalExciseTax
            case "entertainment_tax": .entertainmentTax
            case "get_fund": .getFund
            case "gross_receipts_tax": .grossReceiptsTax
            case "gst": .gst
            case "hospitality_tax": .hospitalityTax
            case "hst": .hst
            case "igst": .igst
            case "jct": .jct
            case "lease_tax": .leaseTax
            case "luxury_tax": .luxuryTax
            case "mass_transit_parking_tax": .massTransitParkingTax
            case "nhil": .nhil
            case "parking_tax": .parkingTax
            case "pst": .pst
            case "qst": .qst
            case "recycling_fee": .recyclingFee
            case "resort_tax": .resortTax
            case "retail_delivery_fee": .retailDeliveryFee
            case "rst": .rst
            case "sales_tax": .salesTax
            case "service_tax": .serviceTax
            case "tourism_tax": .tourismTax
            case "utility_users_tax": .utilityUsersTax
            case "vat": .vat
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .admissionsTax: "admissions_tax"
        case .amusementTax: "amusement_tax"
        case .attendanceTax: "attendance_tax"
        case .communicationsTax: "communications_tax"
        case .digitalExciseTax: "digital_excise_tax"
        case .entertainmentTax: "entertainment_tax"
        case .getFund: "get_fund"
        case .grossReceiptsTax: "gross_receipts_tax"
        case .gst: "gst"
        case .hospitalityTax: "hospitality_tax"
        case .hst: "hst"
        case .igst: "igst"
        case .jct: "jct"
        case .leaseTax: "lease_tax"
        case .luxuryTax: "luxury_tax"
        case .massTransitParkingTax: "mass_transit_parking_tax"
        case .nhil: "nhil"
        case .parkingTax: "parking_tax"
        case .pst: "pst"
        case .qst: "qst"
        case .recyclingFee: "recycling_fee"
        case .resortTax: "resort_tax"
        case .retailDeliveryFee: "retail_delivery_fee"
        case .rst: "rst"
        case .salesTax: "sales_tax"
        case .serviceTax: "service_tax"
        case .tourismTax: "tourism_tax"
        case .utilityUsersTax: "utility_users_tax"
        case .vat: "vat"
        case .other(let value): value
        }
    }
}

extension Stripe.TaxProductResourceTaxRateDetails {
    public enum RateType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case flatAmount
        case percentage
        case other(String)
    }
}

extension Stripe.TaxProductResourceTaxRateDetails {
    public enum TaxType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admissionsTax
        case amusementTax
        case attendanceTax
        case communicationsTax
        case digitalExciseTax
        case entertainmentTax
        case getFund
        case grossReceiptsTax
        case gst
        case hospitalityTax
        case hst
        case igst
        case jct
        case leaseTax
        case luxuryTax
        case massTransitParkingTax
        case nhil
        case parkingTax
        case pst
        case qst
        case recyclingFee
        case resortTax
        case retailDeliveryFee
        case rst
        case salesTax
        case serviceTax
        case tourismTax
        case utilityUsersTax
        case vat
        case other(String)
    }
}
