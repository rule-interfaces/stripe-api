public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxRate: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var created: Int64
        public var displayName: String
        public var id: String
        public var inclusive: Bool
        public var livemode: Bool
        public let object: Stripe.TaxRate.Object
        public var percentage: Double
        public var country: String?
        public var description: String?
        public var effectivePercentage: Double?
        public var flatAmount: Stripe.TaxRateFlatAmount?
        public var jurisdiction: String?
        public var jurisdictionLevel: Stripe.TaxRate.JurisdictionLevel?
        public var metadata: [String: String]?
        public var rateType: Stripe.TaxRate.RateType?
        public var state: String?
        public var taxType: Stripe.TaxRate.TaxType?

        public init(
            active: Bool,
            created: Int64,
            displayName: String,
            id: String,
            inclusive: Bool,
            livemode: Bool,
            percentage: Double,
            country: String? = nil,
            description: String? = nil,
            effectivePercentage: Double? = nil,
            flatAmount: Stripe.TaxRateFlatAmount? = nil,
            jurisdiction: String? = nil,
            jurisdictionLevel: Stripe.TaxRate.JurisdictionLevel? = nil,
            metadata: [String: String]? = nil,
            rateType: Stripe.TaxRate.RateType? = nil,
            state: String? = nil,
            taxType: Stripe.TaxRate.TaxType? = nil
        ) {
            self.active = active
            self.created = created
            self.displayName = displayName
            self.id = id
            self.inclusive = inclusive
            self.livemode = livemode
            self.percentage = percentage
            self.country = country
            self.description = description
            self.effectivePercentage = effectivePercentage
            self.flatAmount = flatAmount
            self.jurisdiction = jurisdiction
            self.jurisdictionLevel = jurisdictionLevel
            self.metadata = metadata
            self.rateType = rateType
            self.state = state
            self.taxType = taxType
            self.object = .taxRate
        }

        private init(
            active: Bool,
            created: Int64,
            displayName: String,
            id: String,
            inclusive: Bool,
            livemode: Bool,
            object: Stripe.TaxRate.Object,
            percentage: Double,
            country: String?,
            description: String?,
            effectivePercentage: Double?,
            flatAmount: Stripe.TaxRateFlatAmount?,
            jurisdiction: String?,
            jurisdictionLevel: Stripe.TaxRate.JurisdictionLevel?,
            metadata: [String: String]?,
            rateType: Stripe.TaxRate.RateType?,
            state: String?,
            taxType: Stripe.TaxRate.TaxType?
        ) {
            self.active = active
            self.created = created
            self.displayName = displayName
            self.id = id
            self.inclusive = inclusive
            self.livemode = livemode
            self.object = object
            self.percentage = percentage
            self.country = country
            self.description = description
            self.effectivePercentage = effectivePercentage
            self.flatAmount = flatAmount
            self.jurisdiction = jurisdiction
            self.jurisdictionLevel = jurisdictionLevel
            self.metadata = metadata
            self.rateType = rateType
            self.state = state
            self.taxType = taxType
        }
    }
}

extension Stripe.TaxRate.JurisdictionLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "city": .city
            case "country": .country
            case "county": .county
            case "district": .district
            case "multiple": .multiple
            case "state": .state
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .city: "city"
        case .country: "country"
        case .county: "county"
        case .district: "district"
        case .multiple: "multiple"
        case .state: "state"
        case .other(let value): value
        }
    }
}

extension Stripe.TaxRate.Object {
    public var description: String { rawValue }
}

extension Stripe.TaxRate.RateType {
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

extension Stripe.TaxRate.TaxType {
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

extension Stripe.TaxRate {
    public enum JurisdictionLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case city
        case country
        case county
        case district
        case multiple
        case state
        case other(String)
    }
}

extension Stripe.TaxRate {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case taxRate = "tax_rate"
    }
}

extension Stripe.TaxRate {
    public enum RateType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case flatAmount
        case percentage
        case other(String)
    }
}

extension Stripe.TaxRate {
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
