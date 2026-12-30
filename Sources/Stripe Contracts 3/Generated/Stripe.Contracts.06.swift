import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Stripe_Types
public import Stripe_Types_7

extension StripeContracts3.Charges {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Dispute: Dispute.Interface, Sendable {
        public protocol Interface {
            var close: StripeContracts3.Charges.Dispute.Close { get }
            func get(charge: String, _ query: StripeContracts3.Charges.Dispute.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.Dispute
            func update(
                charge: String,
                _ headers: StripeContracts3.Charges.Dispute.Request.UpdateHeaders,
                _ request: StripeContracts3.Charges.Dispute.Request.Update
            ) async throws(Stripe.Failure) -> Stripe.Dispute
        }
    }
}

extension StripeContracts3.Charges.Dispute: HTTP.Interface {}

extension StripeContracts3.Charges.Dispute.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/charges"
        \.charge
        "dispute"
        HTTP.Query.form(StripeContracts3.Charges.Dispute.Request.GetQuery.self)
    }
}

extension StripeContracts3.Charges.Dispute.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/charges"
        \.charge
        "dispute"
        HTTP.Header.record(StripeContracts3.Charges.Dispute.Request.UpdateHeaders.self)
        HTTP.Body.form(StripeContracts3.Charges.Dispute.Request.Update.self)
    }
}

extension StripeContracts3.Charges.Dispute {
    public enum Request {}
}

extension StripeContracts3.Charges.Dispute.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts3.Charges.Dispute.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts3.Charges.Dispute.Request {
    @Form(keys: .snake)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var evidence: StripeContracts3.Charges.Dispute.Request.Update.Evidence?
        public var expand: [String]?
        public var intendedSubmissionMethod: StripeContracts3.Charges.Dispute.Request.Update.IntendedSubmissionMethod?
        public var metadata: Stripe.Change<[String: String]>?
        public var submit: Bool?

        @inline(never)
        public init(
            evidence: StripeContracts3.Charges.Dispute.Request.Update.Evidence? = nil,
            expand: [String]? = nil,
            intendedSubmissionMethod: StripeContracts3.Charges.Dispute.Request.Update.IntendedSubmissionMethod? = nil,
            metadata: Stripe.Change<[String: String]>? = nil,
            submit: Bool? = nil
        ) {
            self.evidence = evidence
            self.expand = expand
            self.intendedSubmissionMethod = intendedSubmissionMethod
            self.metadata = metadata
            self.submit = submit
        }
    }
}

extension StripeContracts3.Charges.Dispute.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts3.Charges.Dispute.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts3.Charges.Dispute.Request.Update.Evidence.Appeal {
    @Form(keys: .snake)
    public struct Card: Hashable, Sendable, Form.Coded {
        public var reasonForFiling: Stripe.Change<String>?
        public var supportingFiles: Stripe.Change<[String]>?

        public init(reasonForFiling: Stripe.Change<String>? = nil, supportingFiles: Stripe.Change<[String]>? = nil) {
            self.reasonForFiling = reasonForFiling
            self.supportingFiles = supportingFiles
        }
    }
}

extension StripeContracts3.Charges.Dispute.Request.Update.Evidence.EnhancedEvidence.VisaCompellingEvidence3.DisputedTransaction.MerchandiseOrServices {
    public var description: String { rawValue }
}

extension StripeContracts3.Charges.Dispute.Request.Update.Evidence.EnhancedEvidence.VisaCompellingEvidence3.DisputedTransaction {
    public enum MerchandiseOrServices: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case merchandise
        case services
    }
}

extension StripeContracts3.Charges.Dispute.Request.Update.Evidence.EnhancedEvidence.VisaCompellingEvidence3.DisputedTransaction {
    @Form(keys: .snake)
    public struct ShippingAddress: Hashable, Sendable, Form.Coded {
        public var city: Stripe.Change<String>?
        public var country: Stripe.Change<String>?
        public var line1: Stripe.Change<String>?
        public var line2: Stripe.Change<String>?
        public var postalCode: Stripe.Change<String>?
        public var state: Stripe.Change<String>?

        public init(
            city: Stripe.Change<String>? = nil,
            country: Stripe.Change<String>? = nil,
            line1: Stripe.Change<String>? = nil,
            line2: Stripe.Change<String>? = nil,
            postalCode: Stripe.Change<String>? = nil,
            state: Stripe.Change<String>? = nil
        ) {
            self.city = city
            self.country = country
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
        }
    }
}

extension StripeContracts3.Charges.Dispute.Request.Update.Evidence.EnhancedEvidence.VisaCompellingEvidence3.PriorUndisputedTransactions {
    @Form(keys: .snake)
    public struct ShippingAddress: Hashable, Sendable, Form.Coded {
        public var city: Stripe.Change<String>?
        public var country: Stripe.Change<String>?
        public var line1: Stripe.Change<String>?
        public var line2: Stripe.Change<String>?
        public var postalCode: Stripe.Change<String>?
        public var state: Stripe.Change<String>?

        public init(
            city: Stripe.Change<String>? = nil,
            country: Stripe.Change<String>? = nil,
            line1: Stripe.Change<String>? = nil,
            line2: Stripe.Change<String>? = nil,
            postalCode: Stripe.Change<String>? = nil,
            state: Stripe.Change<String>? = nil
        ) {
            self.city = city
            self.country = country
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
        }
    }
}

extension StripeContracts3.Charges.Dispute.Request.Update.Evidence.EnhancedEvidence.VisaCompellingEvidence3 {
    @Form(keys: .snake)
    public struct DisputedTransaction: Hashable, Sendable, Form.Coded {
        public var customerAccountId: Stripe.Change<String>?
        public var customerDeviceFingerprint: Stripe.Change<String>?
        public var customerDeviceId: Stripe.Change<String>?
        public var customerEmailAddress: Stripe.Change<String>?
        public var customerPurchaseIp: Stripe.Change<String>?
        public var merchandiseOrServices: StripeContracts3.Charges.Dispute.Request.Update.Evidence.EnhancedEvidence.VisaCompellingEvidence3.DisputedTransaction.MerchandiseOrServices?
        public var productDescription: Stripe.Change<String>?
        public var shippingAddress: StripeContracts3.Charges.Dispute.Request.Update.Evidence.EnhancedEvidence.VisaCompellingEvidence3.DisputedTransaction.ShippingAddress?

        public init(
            customerAccountId: Stripe.Change<String>? = nil,
            customerDeviceFingerprint: Stripe.Change<String>? = nil,
            customerDeviceId: Stripe.Change<String>? = nil,
            customerEmailAddress: Stripe.Change<String>? = nil,
            customerPurchaseIp: Stripe.Change<String>? = nil,
            merchandiseOrServices: StripeContracts3.Charges.Dispute.Request.Update.Evidence.EnhancedEvidence.VisaCompellingEvidence3.DisputedTransaction.MerchandiseOrServices? = nil,
            productDescription: Stripe.Change<String>? = nil,
            shippingAddress: StripeContracts3.Charges.Dispute.Request.Update.Evidence.EnhancedEvidence.VisaCompellingEvidence3.DisputedTransaction.ShippingAddress? = nil
        ) {
            self.customerAccountId = customerAccountId
            self.customerDeviceFingerprint = customerDeviceFingerprint
            self.customerDeviceId = customerDeviceId
            self.customerEmailAddress = customerEmailAddress
            self.customerPurchaseIp = customerPurchaseIp
            self.merchandiseOrServices = merchandiseOrServices
            self.productDescription = productDescription
            self.shippingAddress = shippingAddress
        }
    }
}

extension StripeContracts3.Charges.Dispute.Request.Update.Evidence.EnhancedEvidence.VisaCompellingEvidence3 {
    @Form(keys: .snake)
    public struct PriorUndisputedTransactions: Hashable, Sendable, Form.Coded {
        public var charge: String
        public var customerAccountId: Stripe.Change<String>?
        public var customerDeviceFingerprint: Stripe.Change<String>?
        public var customerDeviceId: Stripe.Change<String>?
        public var customerEmailAddress: Stripe.Change<String>?
        public var customerPurchaseIp: Stripe.Change<String>?
        public var productDescription: Stripe.Change<String>?
        public var shippingAddress: StripeContracts3.Charges.Dispute.Request.Update.Evidence.EnhancedEvidence.VisaCompellingEvidence3.PriorUndisputedTransactions.ShippingAddress?

        public init(
            charge: String,
            customerAccountId: Stripe.Change<String>? = nil,
            customerDeviceFingerprint: Stripe.Change<String>? = nil,
            customerDeviceId: Stripe.Change<String>? = nil,
            customerEmailAddress: Stripe.Change<String>? = nil,
            customerPurchaseIp: Stripe.Change<String>? = nil,
            productDescription: Stripe.Change<String>? = nil,
            shippingAddress: StripeContracts3.Charges.Dispute.Request.Update.Evidence.EnhancedEvidence.VisaCompellingEvidence3.PriorUndisputedTransactions.ShippingAddress? = nil
        ) {
            self.charge = charge
            self.customerAccountId = customerAccountId
            self.customerDeviceFingerprint = customerDeviceFingerprint
            self.customerDeviceId = customerDeviceId
            self.customerEmailAddress = customerEmailAddress
            self.customerPurchaseIp = customerPurchaseIp
            self.productDescription = productDescription
            self.shippingAddress = shippingAddress
        }
    }
}

extension StripeContracts3.Charges.Dispute.Request.Update.Evidence.EnhancedEvidence {
    @Form(keys: .snake)
    public struct MastercardCompliance: Hashable, Sendable, Form.Coded {
        public var feeAcknowledged: Bool?

        public init(feeAcknowledged: Bool? = nil) {
            self.feeAcknowledged = feeAcknowledged
        }
    }
}

extension StripeContracts3.Charges.Dispute.Request.Update.Evidence.EnhancedEvidence {
    @Form(keys: .snake)
    public struct VisaCompellingEvidence3: Hashable, Sendable, Form.Coded {
        public var disputedTransaction: StripeContracts3.Charges.Dispute.Request.Update.Evidence.EnhancedEvidence.VisaCompellingEvidence3.DisputedTransaction?
        public var priorUndisputedTransactions: [StripeContracts3.Charges.Dispute.Request.Update.Evidence.EnhancedEvidence.VisaCompellingEvidence3.PriorUndisputedTransactions]?

        public init(
            disputedTransaction: StripeContracts3.Charges.Dispute.Request.Update.Evidence.EnhancedEvidence.VisaCompellingEvidence3.DisputedTransaction? = nil,
            priorUndisputedTransactions: [StripeContracts3.Charges.Dispute.Request.Update.Evidence.EnhancedEvidence.VisaCompellingEvidence3.PriorUndisputedTransactions]? = nil
        ) {
            self.disputedTransaction = disputedTransaction
            self.priorUndisputedTransactions = priorUndisputedTransactions
        }
    }
}

extension StripeContracts3.Charges.Dispute.Request.Update.Evidence.EnhancedEvidence {
    @Form(keys: .snake)
    public struct VisaCompliance: Hashable, Sendable, Form.Coded {
        public var feeAcknowledged: Bool?

        public init(feeAcknowledged: Bool? = nil) {
            self.feeAcknowledged = feeAcknowledged
        }
    }
}

extension StripeContracts3.Charges.Dispute.Request.Update.Evidence {
    @Form(keys: .snake)
    public struct Appeal: Hashable, Sendable, Form.Coded {
        public var card: Stripe.Change<StripeContracts3.Charges.Dispute.Request.Update.Evidence.Appeal.Card>?

        public init(card: Stripe.Change<StripeContracts3.Charges.Dispute.Request.Update.Evidence.Appeal.Card>? = nil) {
            self.card = card
        }
    }
}

extension StripeContracts3.Charges.Dispute.Request.Update.Evidence {
    @Form(keys: .snake)
    public struct EnhancedEvidence: Hashable, Sendable, Form.Coded {
        public var mastercardCompliance: StripeContracts3.Charges.Dispute.Request.Update.Evidence.EnhancedEvidence.MastercardCompliance?
        @Named("visa_compelling_evidence_3")
        public var visaCompellingEvidence3: StripeContracts3.Charges.Dispute.Request.Update.Evidence.EnhancedEvidence.VisaCompellingEvidence3?
        public var visaCompliance: StripeContracts3.Charges.Dispute.Request.Update.Evidence.EnhancedEvidence.VisaCompliance?

        public init(
            mastercardCompliance: StripeContracts3.Charges.Dispute.Request.Update.Evidence.EnhancedEvidence.MastercardCompliance? = nil,
            visaCompellingEvidence3: StripeContracts3.Charges.Dispute.Request.Update.Evidence.EnhancedEvidence.VisaCompellingEvidence3? = nil,
            visaCompliance: StripeContracts3.Charges.Dispute.Request.Update.Evidence.EnhancedEvidence.VisaCompliance? = nil
        ) {
            self.mastercardCompliance = mastercardCompliance
            self.visaCompellingEvidence3 = visaCompellingEvidence3
            self.visaCompliance = visaCompliance
        }
    }
}

extension StripeContracts3.Charges.Dispute.Request.Update.IntendedSubmissionMethod {
    public var description: String { rawValue }
}

extension StripeContracts3.Charges.Dispute.Request.Update {
    @Form(keys: .snake)
    public struct Evidence: Hashable, Sendable, Form.Coded {
        public var accessActivityLog: String?
        public var appeal: Stripe.Change<StripeContracts3.Charges.Dispute.Request.Update.Evidence.Appeal>?
        public var billingAddress: String?
        public var cancellationPolicy: String?
        public var cancellationPolicyDisclosure: String?
        public var cancellationRebuttal: String?
        public var customerCommunication: String?
        public var customerEmailAddress: String?
        public var customerName: String?
        public var customerPurchaseIp: String?
        public var customerSignature: String?
        public var duplicateChargeDocumentation: String?
        public var duplicateChargeExplanation: String?
        public var duplicateChargeId: String?
        public var enhancedEvidence: Stripe.Change<StripeContracts3.Charges.Dispute.Request.Update.Evidence.EnhancedEvidence>?
        public var productDescription: String?
        public var receipt: String?
        public var refundPolicy: String?
        public var refundPolicyDisclosure: String?
        public var refundRefusalExplanation: String?
        public var serviceDate: String?
        public var serviceDocumentation: String?
        public var shippingAddress: String?
        public var shippingCarrier: String?
        public var shippingDate: String?
        public var shippingDocumentation: String?
        public var shippingTrackingNumber: String?
        public var uncategorizedFile: String?
        public var uncategorizedText: String?

        @inline(never)
        public init(
            accessActivityLog: String? = nil,
            appeal: Stripe.Change<StripeContracts3.Charges.Dispute.Request.Update.Evidence.Appeal>? = nil,
            billingAddress: String? = nil,
            cancellationPolicy: String? = nil,
            cancellationPolicyDisclosure: String? = nil,
            cancellationRebuttal: String? = nil,
            customerCommunication: String? = nil,
            customerEmailAddress: String? = nil,
            customerName: String? = nil,
            customerPurchaseIp: String? = nil,
            customerSignature: String? = nil,
            duplicateChargeDocumentation: String? = nil,
            duplicateChargeExplanation: String? = nil,
            duplicateChargeId: String? = nil,
            enhancedEvidence: Stripe.Change<StripeContracts3.Charges.Dispute.Request.Update.Evidence.EnhancedEvidence>? = nil,
            productDescription: String? = nil,
            receipt: String? = nil,
            refundPolicy: String? = nil,
            refundPolicyDisclosure: String? = nil,
            refundRefusalExplanation: String? = nil,
            serviceDate: String? = nil,
            serviceDocumentation: String? = nil,
            shippingAddress: String? = nil,
            shippingCarrier: String? = nil,
            shippingDate: String? = nil,
            shippingDocumentation: String? = nil,
            shippingTrackingNumber: String? = nil,
            uncategorizedFile: String? = nil,
            uncategorizedText: String? = nil
        ) {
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
            self.enhancedEvidence = enhancedEvidence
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

extension StripeContracts3.Charges.Dispute.Request.Update {
    public enum IntendedSubmissionMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case manual
        case preferManual = "prefer_manual"
        case preferSmartDisputes = "prefer_smart_disputes"
        case smartDisputes = "smart_disputes"
    }
}
