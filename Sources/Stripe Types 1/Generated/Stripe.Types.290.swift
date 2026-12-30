public import Coder
public import ISO_4217
public import JSON
import JSON_ISO_4217
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentFlowsIndustryMetadataLodgingDataResourceLodgingSupplementaryInsurance: Hashable, Sendable, JSON.Coded {
        public var amount: Int64?
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>?
        public var insuranceCompanyName: String?
        public var insuranceType: Stripe.PaymentFlowsIndustryMetadataLodgingDataResourceLodgingSupplementaryInsurance.InsuranceType?

        public init(
            amount: Int64? = nil,
            currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            insuranceCompanyName: String? = nil,
            insuranceType: Stripe.PaymentFlowsIndustryMetadataLodgingDataResourceLodgingSupplementaryInsurance.InsuranceType? = nil
        ) {
            self.amount = amount
            self.currency = currency
            self.insuranceCompanyName = insuranceCompanyName
            self.insuranceType = insuranceType
        }
    }
}

extension Stripe.PaymentFlowsIndustryMetadataLodgingDataResourceLodgingSupplementaryInsurance.InsuranceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bankruptcy": .bankruptcy
            case "cancelation": .cancelation
            case "emergency": .emergency
            case "medical": .medical
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bankruptcy: "bankruptcy"
        case .cancelation: "cancelation"
        case .emergency: "emergency"
        case .medical: "medical"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentFlowsIndustryMetadataLodgingDataResourceLodgingSupplementaryInsurance {
    public enum InsuranceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bankruptcy
        case cancelation
        case emergency
        case medical
        case other(String)
    }
}
