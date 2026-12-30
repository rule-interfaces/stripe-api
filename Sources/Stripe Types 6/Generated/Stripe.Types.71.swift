public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentFlowsIndustryMetadataCarRentalDataResourceCarRental: Hashable, Sendable, JSON.Coded {
        public var affiliate: Stripe.PaymentFlowsIndustryMetadataCarRentalDataResourceCarRentalSupplementaryAffiliate?
        public var bookingNumber: String?
        public var carrierName: String?
        public var customerServicePhoneNumber: String?
        public var daysRented: Int64?
        public var distance: Stripe.PaymentFlowsIndustryMetadataCarRentalDataResourceCarRentalSupplementaryDistance?
        public var drivers: [Stripe.PaymentFlowsIndustryMetadataCarRentalDataResourceCarRentalSupplementaryDriver]?
        public var dropOff: Stripe.PaymentFlowsIndustryMetadataCarRentalDataResourceCarRentalSupplementaryLocation?
        public var insurances: [Stripe.PaymentFlowsIndustryMetadataCarRentalDataResourceCarRentalSupplementaryInsurance]?
        public var noShowIndicator: Bool?
        public var pickup: Stripe.PaymentFlowsIndustryMetadataCarRentalDataResourceCarRentalSupplementaryLocation?
        public var renterName: String?
        public var total: Stripe.PaymentFlowsIndustryMetadataCarRentalDataResourceCarRentalSupplementaryTotal?
        public var vehicle: Stripe.PaymentFlowsIndustryMetadataCarRentalDataResourceCarRentalSupplementaryVehicle?

        @inline(never)
        public init(
            affiliate: Stripe.PaymentFlowsIndustryMetadataCarRentalDataResourceCarRentalSupplementaryAffiliate? = nil,
            bookingNumber: String? = nil,
            carrierName: String? = nil,
            customerServicePhoneNumber: String? = nil,
            daysRented: Int64? = nil,
            distance: Stripe.PaymentFlowsIndustryMetadataCarRentalDataResourceCarRentalSupplementaryDistance? = nil,
            drivers: [Stripe.PaymentFlowsIndustryMetadataCarRentalDataResourceCarRentalSupplementaryDriver]? = nil,
            dropOff: Stripe.PaymentFlowsIndustryMetadataCarRentalDataResourceCarRentalSupplementaryLocation? = nil,
            insurances: [Stripe.PaymentFlowsIndustryMetadataCarRentalDataResourceCarRentalSupplementaryInsurance]? = nil,
            noShowIndicator: Bool? = nil,
            pickup: Stripe.PaymentFlowsIndustryMetadataCarRentalDataResourceCarRentalSupplementaryLocation? = nil,
            renterName: String? = nil,
            total: Stripe.PaymentFlowsIndustryMetadataCarRentalDataResourceCarRentalSupplementaryTotal? = nil,
            vehicle: Stripe.PaymentFlowsIndustryMetadataCarRentalDataResourceCarRentalSupplementaryVehicle? = nil
        ) {
            self.affiliate = affiliate
            self.bookingNumber = bookingNumber
            self.carrierName = carrierName
            self.customerServicePhoneNumber = customerServicePhoneNumber
            self.daysRented = daysRented
            self.distance = distance
            self.drivers = drivers
            self.dropOff = dropOff
            self.insurances = insurances
            self.noShowIndicator = noShowIndicator
            self.pickup = pickup
            self.renterName = renterName
            self.total = total
            self.vehicle = vehicle
        }
    }
}
