public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentFlowsIndustryMetadataCarRentalDataResourceCarRentalSupplementaryTotal: Hashable, Sendable, JSON.Coded {
        public var amount: Int64?
        public var currency: String?
        public var discounts: Stripe.PaymentFlowsIndustryMetadataCarRentalDataResourceCarRentalSupplementaryDiscounts?
        public var extraCharges: [Stripe.PaymentFlowsIndustryMetadataCarRentalDataResourceCarRentalSupplementaryExtraCharge]?
        public var ratePerUnit: Int64?
        public var rateUnit: Stripe.PaymentFlowsIndustryMetadataCarRentalDataResourceCarRentalSupplementaryTotal.RateUnit?
        public var tax: Stripe.PaymentFlowsIndustryMetadataCarRentalDataResourceCarRentalSupplementaryTax?

        public init(
            amount: Int64? = nil,
            currency: String? = nil,
            discounts: Stripe.PaymentFlowsIndustryMetadataCarRentalDataResourceCarRentalSupplementaryDiscounts? = nil,
            extraCharges: [Stripe.PaymentFlowsIndustryMetadataCarRentalDataResourceCarRentalSupplementaryExtraCharge]? = nil,
            ratePerUnit: Int64? = nil,
            rateUnit: Stripe.PaymentFlowsIndustryMetadataCarRentalDataResourceCarRentalSupplementaryTotal.RateUnit? = nil,
            tax: Stripe.PaymentFlowsIndustryMetadataCarRentalDataResourceCarRentalSupplementaryTax? = nil
        ) {
            self.amount = amount
            self.currency = currency
            self.discounts = discounts
            self.extraCharges = extraCharges
            self.ratePerUnit = ratePerUnit
            self.rateUnit = rateUnit
            self.tax = tax
        }
    }
}

extension Stripe.PaymentFlowsIndustryMetadataCarRentalDataResourceCarRentalSupplementaryTotal.RateUnit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "kilometers": .kilometers
            case "miles": .miles
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .kilometers: "kilometers"
        case .miles: "miles"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentFlowsIndustryMetadataCarRentalDataResourceCarRentalSupplementaryTotal {
    public enum RateUnit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case kilometers
        case miles
        case other(String)
    }
}
