public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentFlowsPaymentDetails: Hashable, Sendable, JSON.Coded {
        public var carRentalData: [Stripe.PaymentFlowsIndustryMetadataCarRentalDataResourceCarRental]?
        public var customerReference: String?
        public var lodgingData: [Stripe.PaymentFlowsIndustryMetadataLodgingDataResourceLodging]?
        public var orderReference: String?

        public init(
            carRentalData: [Stripe.PaymentFlowsIndustryMetadataCarRentalDataResourceCarRental]? = nil,
            customerReference: String? = nil,
            lodgingData: [Stripe.PaymentFlowsIndustryMetadataLodgingDataResourceLodging]? = nil,
            orderReference: String? = nil
        ) {
            self.carRentalData = carRentalData
            self.customerReference = customerReference
            self.lodgingData = lodgingData
            self.orderReference = orderReference
        }
    }
}
