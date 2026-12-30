import Coder_Macros
public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisputeEnhancedEvidence: Hashable, Sendable, JSON.Coded {
        public var mastercardCompliance: Stripe.DisputeEnhancedEvidenceMastercardCompliance?
        @Named("visa_compelling_evidence_3")
        public var visaCompellingEvidence3: Stripe.DisputeEnhancedEvidenceVisaCompellingEvidence3?
        public var visaCompliance: Stripe.DisputeEnhancedEvidenceVisaCompliance?

        public init(
            mastercardCompliance: Stripe.DisputeEnhancedEvidenceMastercardCompliance? = nil,
            visaCompellingEvidence3: Stripe.DisputeEnhancedEvidenceVisaCompellingEvidence3? = nil,
            visaCompliance: Stripe.DisputeEnhancedEvidenceVisaCompliance? = nil
        ) {
            self.mastercardCompliance = mastercardCompliance
            self.visaCompellingEvidence3 = visaCompellingEvidence3
            self.visaCompliance = visaCompliance
        }
    }
}
