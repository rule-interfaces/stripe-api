public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentFlowsIndustryMetadataLodgingDataResourceLodging: Hashable, Sendable, JSON.Coded {
        public var accommodation: Stripe.PaymentFlowsIndustryMetadataLodgingDataResourceLodgingSupplementaryAccommodation?
        public var affiliate: Stripe.PaymentFlowsIndustryMetadataLodgingDataResourceLodgingSupplementaryAffiliate?
        public var bookingNumber: String?
        public var checkinAt: Int64?
        public var checkoutAt: Int64?
        public var customerServicePhoneNumber: String?
        public var fireSafetyActComplianceIndicator: Bool?
        public var guests: [Stripe.PaymentFlowsIndustryMetadataLodgingDataResourceLodgingSupplementaryGuest]?
        public var host: Stripe.PaymentFlowsIndustryMetadataLodgingDataResourceLodgingSupplementaryHost?
        public var insurances: [Stripe.PaymentFlowsIndustryMetadataLodgingDataResourceLodgingSupplementaryInsurance]?
        public var noShowIndicator: Bool?
        public var renterIdNumber: String?
        public var renterName: String?
        public var total: Stripe.PaymentFlowsIndustryMetadataLodgingDataResourceLodgingSupplementaryTotal?

        public init(
            accommodation: Stripe.PaymentFlowsIndustryMetadataLodgingDataResourceLodgingSupplementaryAccommodation? = nil,
            affiliate: Stripe.PaymentFlowsIndustryMetadataLodgingDataResourceLodgingSupplementaryAffiliate? = nil,
            bookingNumber: String? = nil,
            checkinAt: Int64? = nil,
            checkoutAt: Int64? = nil,
            customerServicePhoneNumber: String? = nil,
            fireSafetyActComplianceIndicator: Bool? = nil,
            guests: [Stripe.PaymentFlowsIndustryMetadataLodgingDataResourceLodgingSupplementaryGuest]? = nil,
            host: Stripe.PaymentFlowsIndustryMetadataLodgingDataResourceLodgingSupplementaryHost? = nil,
            insurances: [Stripe.PaymentFlowsIndustryMetadataLodgingDataResourceLodgingSupplementaryInsurance]? = nil,
            noShowIndicator: Bool? = nil,
            renterIdNumber: String? = nil,
            renterName: String? = nil,
            total: Stripe.PaymentFlowsIndustryMetadataLodgingDataResourceLodgingSupplementaryTotal? = nil
        ) {
            self.accommodation = accommodation
            self.affiliate = affiliate
            self.bookingNumber = bookingNumber
            self.checkinAt = checkinAt
            self.checkoutAt = checkoutAt
            self.customerServicePhoneNumber = customerServicePhoneNumber
            self.fireSafetyActComplianceIndicator = fireSafetyActComplianceIndicator
            self.guests = guests
            self.host = host
            self.insurances = insurances
            self.noShowIndicator = noShowIndicator
            self.renterIdNumber = renterIdNumber
            self.renterName = renterName
            self.total = total
        }
    }
}
