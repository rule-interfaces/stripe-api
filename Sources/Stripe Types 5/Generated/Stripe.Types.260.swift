public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentFlowsIndustryMetadataCarRentalDataResourceCarRentalSupplementaryDriver: Hashable, Sendable, JSON.Coded {
        public var dateOfBirth: Stripe.PaymentFlowsIndustryMetadataCarRentalDataResourceCarRentalSupplementaryDateOfBirth?
        public var driverIdentificationNumber: String?
        public var driverTaxNumber: String?
        public var name: String?

        public init(
            dateOfBirth: Stripe.PaymentFlowsIndustryMetadataCarRentalDataResourceCarRentalSupplementaryDateOfBirth? = nil,
            driverIdentificationNumber: String? = nil,
            driverTaxNumber: String? = nil,
            name: String? = nil
        ) {
            self.dateOfBirth = dateOfBirth
            self.driverIdentificationNumber = driverIdentificationNumber
            self.driverTaxNumber = driverTaxNumber
            self.name = name
        }
    }
}
