public import Coder
public import ISO_4217
public import JSON
import JSON_ISO_4217
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentFlowsIndustryMetadataCarRentalDataResourceCarRentalSupplementaryInsurance: Hashable, Sendable, JSON.Coded {
        public var amount: Int64?
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>?
        public var insuranceCompanyName: String?
        public var insuranceType: Stripe.PaymentFlowsIndustryMetadataCarRentalDataResourceCarRentalSupplementaryInsurance.InsuranceType?

        public init(
            amount: Int64? = nil,
            currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            insuranceCompanyName: String? = nil,
            insuranceType: Stripe.PaymentFlowsIndustryMetadataCarRentalDataResourceCarRentalSupplementaryInsurance.InsuranceType? = nil
        ) {
            self.amount = amount
            self.currency = currency
            self.insuranceCompanyName = insuranceCompanyName
            self.insuranceType = insuranceType
        }
    }
}

extension Stripe.PaymentFlowsIndustryMetadataCarRentalDataResourceCarRentalSupplementaryInsurance.InsuranceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "liability_supplement": .liabilitySupplement
            case "loss_damage_waiver": .lossDamageWaiver
            case "other": .other
            case "partial_damage_waiver": .partialDamageWaiver
            case "personal_accident": .personalAccident
            case "personal_effects": .personalEffects
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .liabilitySupplement: "liability_supplement"
        case .lossDamageWaiver: "loss_damage_waiver"
        case .other: "other"
        case .partialDamageWaiver: "partial_damage_waiver"
        case .personalAccident: "personal_accident"
        case .personalEffects: "personal_effects"
        case .otherValue(let value): value
        }
    }
}

extension Stripe.PaymentFlowsIndustryMetadataCarRentalDataResourceCarRentalSupplementaryInsurance {
    public enum InsuranceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case liabilitySupplement
        case lossDamageWaiver
        case other
        case partialDamageWaiver
        case personalAccident
        case personalEffects
        case otherValue(String)
    }
}
