public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_4

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisputeEvidence: Hashable, Sendable, JSON.Coded {
        public var enhancedEvidence: Stripe.DisputeEnhancedEvidence
        public var accessActivityLog: String?
        public var appeal: Stripe.DisputeAppeal?
        public var billingAddress: String?
        public var cancellationPolicy: Stripe.Expandable<Stripe.File>?
        public var cancellationPolicyDisclosure: String?
        public var cancellationRebuttal: String?
        public var customerCommunication: Stripe.Expandable<Stripe.File>?
        public var customerEmailAddress: String?
        public var customerName: String?
        public var customerPurchaseIp: String?
        public var customerSignature: Stripe.Expandable<Stripe.File>?
        public var duplicateChargeDocumentation: Stripe.Expandable<Stripe.File>?
        public var duplicateChargeExplanation: String?
        public var duplicateChargeId: String?
        public var productDescription: String?
        public var receipt: Stripe.Expandable<Stripe.File>?
        public var refundPolicy: Stripe.Expandable<Stripe.File>?
        public var refundPolicyDisclosure: String?
        public var refundRefusalExplanation: String?
        public var serviceDate: String?
        public var serviceDocumentation: Stripe.Expandable<Stripe.File>?
        public var shippingAddress: String?
        public var shippingCarrier: String?
        public var shippingDate: String?
        public var shippingDocumentation: Stripe.Expandable<Stripe.File>?
        public var shippingTrackingNumber: String?
        public var uncategorizedFile: Stripe.Expandable<Stripe.File>?
        public var uncategorizedText: String?

        @inline(never)
        public init(
            enhancedEvidence: Stripe.DisputeEnhancedEvidence,
            accessActivityLog: String? = nil,
            appeal: Stripe.DisputeAppeal? = nil,
            billingAddress: String? = nil,
            cancellationPolicy: Stripe.Expandable<Stripe.File>? = nil,
            cancellationPolicyDisclosure: String? = nil,
            cancellationRebuttal: String? = nil,
            customerCommunication: Stripe.Expandable<Stripe.File>? = nil,
            customerEmailAddress: String? = nil,
            customerName: String? = nil,
            customerPurchaseIp: String? = nil,
            customerSignature: Stripe.Expandable<Stripe.File>? = nil,
            duplicateChargeDocumentation: Stripe.Expandable<Stripe.File>? = nil,
            duplicateChargeExplanation: String? = nil,
            duplicateChargeId: String? = nil,
            productDescription: String? = nil,
            receipt: Stripe.Expandable<Stripe.File>? = nil,
            refundPolicy: Stripe.Expandable<Stripe.File>? = nil,
            refundPolicyDisclosure: String? = nil,
            refundRefusalExplanation: String? = nil,
            serviceDate: String? = nil,
            serviceDocumentation: Stripe.Expandable<Stripe.File>? = nil,
            shippingAddress: String? = nil,
            shippingCarrier: String? = nil,
            shippingDate: String? = nil,
            shippingDocumentation: Stripe.Expandable<Stripe.File>? = nil,
            shippingTrackingNumber: String? = nil,
            uncategorizedFile: Stripe.Expandable<Stripe.File>? = nil,
            uncategorizedText: String? = nil
        ) {
            self.enhancedEvidence = enhancedEvidence
            self.accessActivityLog = accessActivityLog
            self.appeal = appeal
            self.billingAddress = billingAddress
            self.cancellationPolicy = cancellationPolicy
            self.cancellationPolicyDisclosure = cancellationPolicyDisclosure
            self.cancellationRebuttal = cancellationRebuttal
            self.customerCommunication = customerCommunication
            self.customerEmailAddress = customerEmailAddress
            self.customerName = customerName
            self.customerPurchaseIp = customerPurchaseIp
            self.customerSignature = customerSignature
            self.duplicateChargeDocumentation = duplicateChargeDocumentation
            self.duplicateChargeExplanation = duplicateChargeExplanation
            self.duplicateChargeId = duplicateChargeId
            self.productDescription = productDescription
            self.receipt = receipt
            self.refundPolicy = refundPolicy
            self.refundPolicyDisclosure = refundPolicyDisclosure
            self.refundRefusalExplanation = refundRefusalExplanation
            self.serviceDate = serviceDate
            self.serviceDocumentation = serviceDocumentation
            self.shippingAddress = shippingAddress
            self.shippingCarrier = shippingCarrier
            self.shippingDate = shippingDate
            self.shippingDocumentation = shippingDocumentation
            self.shippingTrackingNumber = shippingTrackingNumber
            self.uncategorizedFile = uncategorizedFile
            self.uncategorizedText = uncategorizedText
        }
    }
}
