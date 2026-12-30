import Coder_Macros
public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisputeEnhancedEligibility: Hashable, Sendable, JSON.Coded {
        public var mastercardCompliance: Stripe.DisputeEnhancedEligibilityMastercardCompliance?
        @Named("visa_compelling_evidence_3")
        public var visaCompellingEvidence3: Stripe.DisputeEnhancedEligibilityVisaCompellingEvidence3?
        public var visaCompliance: Stripe.DisputeEnhancedEligibilityVisaCompliance?

        public init(
            mastercardCompliance: Stripe.DisputeEnhancedEligibilityMastercardCompliance? = nil,
            visaCompellingEvidence3: Stripe.DisputeEnhancedEligibilityVisaCompellingEvidence3? = nil,
            visaCompliance: Stripe.DisputeEnhancedEligibilityVisaCompliance? = nil
        ) {
            self.mastercardCompliance = mastercardCompliance
            self.visaCompellingEvidence3 = visaCompellingEvidence3
            self.visaCompliance = visaCompliance
        }
    }
}
