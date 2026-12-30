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
public import JSON
public import JSON_Macros
public import Stripe_Types
public import Stripe_Types_7

extension StripeContracts4 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Disputes: Disputes.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts4.Disputes.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts4.Disputes.Reply.List
            func get(dispute: String, _ query: StripeContracts4.Disputes.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.Dispute
            func update(dispute: String, _ headers: StripeContracts4.Disputes.Request.UpdateHeaders, _ request: StripeContracts4.Disputes.Request.Update) async throws(Stripe.Failure) -> Stripe.Dispute
            func close(dispute: String, _ headers: StripeContracts4.Disputes.Request.CloseHeaders, _ request: StripeContracts4.Disputes.Request.Close) async throws(Stripe.Failure) -> Stripe.Dispute
        }
    }
}

extension StripeContracts4.Disputes: HTTP.Interface {}

extension StripeContracts4.Disputes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/disputes"
        HTTP.Query.form(StripeContracts4.Disputes.Request.ListQuery.self)
    }
}

extension StripeContracts4.Disputes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/disputes"
        \.dispute
        HTTP.Query.form(StripeContracts4.Disputes.Request.GetQuery.self)
    }
}

extension StripeContracts4.Disputes.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/disputes"
        \.dispute
        HTTP.Header.record(StripeContracts4.Disputes.Request.UpdateHeaders.self)
        HTTP.Body.form(StripeContracts4.Disputes.Request.Update.self)
    }
}

extension StripeContracts4.Disputes.Close: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/disputes"
        \.dispute
        "close"
        HTTP.Header.record(StripeContracts4.Disputes.Request.CloseHeaders.self)
        HTTP.Body.form(StripeContracts4.Disputes.Request.Close.self)
    }
}

extension StripeContracts4.Disputes {
    public enum Request {}
}

extension StripeContracts4.Disputes.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var charge: String?
        public var created: StripeContracts4.Disputes.Request.ListQuery.Created?
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var paymentIntent: String?
        public var startingAfter: String?

        public init(
            charge: String? = nil,
            created: StripeContracts4.Disputes.Request.ListQuery.Created? = nil,
            endingBefore: String? = nil,
            expand: [String]? = nil,
            limit: Int64? = nil,
            paymentIntent: String? = nil,
            startingAfter: String? = nil
        ) {
            self.charge = charge
            self.created = created
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.paymentIntent = paymentIntent
            self.startingAfter = startingAfter
        }
    }
}

extension StripeContracts4.Disputes.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts4.Disputes.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts4.Disputes.Request {
    @Form(keys: .snake)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var evidence: StripeContracts4.Disputes.Request.Update.Evidence?
        public var expand: [String]?
        public var intendedSubmissionMethod: StripeContracts4.Disputes.Request.Update.IntendedSubmissionMethod?
        public var metadata: Stripe.Change<[String: String]>?
        public var submit: Bool?

        @inline(never)
        public init(
            evidence: StripeContracts4.Disputes.Request.Update.Evidence? = nil,
            expand: [String]? = nil,
            intendedSubmissionMethod: StripeContracts4.Disputes.Request.Update.IntendedSubmissionMethod? = nil,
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

extension StripeContracts4.Disputes.Request {
    public struct CloseHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts4.Disputes.Request {
    @Form(keys: .snake)
    public struct Close: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts4.Disputes {
    public enum Reply {}
}

extension StripeContracts4.Disputes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.Dispute]
        public var hasMore: Bool
        public let object: StripeContracts4.Disputes.Reply.List.Object
        public var url: String

        public init(data: [Stripe.Dispute], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.Dispute], hasMore: Bool, object: StripeContracts4.Disputes.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts4.Disputes.Request.ListQuery.Created {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(StripeContracts4.Disputes.Request.ListQuery.Created.RangeQuerySpecs.fields, node) { return .rangeQuerySpecs(value) }
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .rangeQuerySpecs(let value): try StripeContracts4.Disputes.Request.ListQuery.Created.RangeQuerySpecs.fields.serialize(value, into: &node)
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension StripeContracts4.Disputes.Request.ListQuery.Created {
    @Form(keys: .snake)
    public struct RangeQuerySpecs: Hashable, Sendable, Form.Coded {
        public var gt: Int64?
        public var gte: Int64?
        public var lt: Int64?
        public var lte: Int64?

        public init(gt: Int64? = nil, gte: Int64? = nil, lt: Int64? = nil, lte: Int64? = nil) {
            self.gt = gt
            self.gte = gte
            self.lt = lt
            self.lte = lte
        }
    }
}

extension StripeContracts4.Disputes.Request.ListQuery {
    public indirect enum Created: Hashable, Sendable, Form.Coded {
        case rangeQuerySpecs(StripeContracts4.Disputes.Request.ListQuery.Created.RangeQuerySpecs)
        case integer(Int64)
    }
}

extension StripeContracts4.Disputes.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts4.Disputes.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts4.Disputes.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts4.Disputes.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts4.Disputes.Request.Update.Evidence.Appeal {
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

extension StripeContracts4.Disputes.Request.Update.Evidence.EnhancedEvidence.VisaCompellingEvidence3.DisputedTransaction.MerchandiseOrServices {
    public var description: String { rawValue }
}

extension StripeContracts4.Disputes.Request.Update.Evidence.EnhancedEvidence.VisaCompellingEvidence3.DisputedTransaction {
    public enum MerchandiseOrServices: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case merchandise
        case services
    }
}

extension StripeContracts4.Disputes.Request.Update.Evidence.EnhancedEvidence.VisaCompellingEvidence3.DisputedTransaction {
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

extension StripeContracts4.Disputes.Request.Update.Evidence.EnhancedEvidence.VisaCompellingEvidence3.PriorUndisputedTransactions {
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

extension StripeContracts4.Disputes.Request.Update.Evidence.EnhancedEvidence.VisaCompellingEvidence3 {
    @Form(keys: .snake)
    public struct DisputedTransaction: Hashable, Sendable, Form.Coded {
        public var customerAccountId: Stripe.Change<String>?
        public var customerDeviceFingerprint: Stripe.Change<String>?
        public var customerDeviceId: Stripe.Change<String>?
        public var customerEmailAddress: Stripe.Change<String>?
        public var customerPurchaseIp: Stripe.Change<String>?
        public var merchandiseOrServices: StripeContracts4.Disputes.Request.Update.Evidence.EnhancedEvidence.VisaCompellingEvidence3.DisputedTransaction.MerchandiseOrServices?
        public var productDescription: Stripe.Change<String>?
        public var shippingAddress: StripeContracts4.Disputes.Request.Update.Evidence.EnhancedEvidence.VisaCompellingEvidence3.DisputedTransaction.ShippingAddress?

        public init(
            customerAccountId: Stripe.Change<String>? = nil,
            customerDeviceFingerprint: Stripe.Change<String>? = nil,
            customerDeviceId: Stripe.Change<String>? = nil,
            customerEmailAddress: Stripe.Change<String>? = nil,
            customerPurchaseIp: Stripe.Change<String>? = nil,
            merchandiseOrServices: StripeContracts4.Disputes.Request.Update.Evidence.EnhancedEvidence.VisaCompellingEvidence3.DisputedTransaction.MerchandiseOrServices? = nil,
            productDescription: Stripe.Change<String>? = nil,
            shippingAddress: StripeContracts4.Disputes.Request.Update.Evidence.EnhancedEvidence.VisaCompellingEvidence3.DisputedTransaction.ShippingAddress? = nil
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

extension StripeContracts4.Disputes.Request.Update.Evidence.EnhancedEvidence.VisaCompellingEvidence3 {
    @Form(keys: .snake)
    public struct PriorUndisputedTransactions: Hashable, Sendable, Form.Coded {
        public var charge: String
        public var customerAccountId: Stripe.Change<String>?
        public var customerDeviceFingerprint: Stripe.Change<String>?
        public var customerDeviceId: Stripe.Change<String>?
        public var customerEmailAddress: Stripe.Change<String>?
        public var customerPurchaseIp: Stripe.Change<String>?
        public var productDescription: Stripe.Change<String>?
        public var shippingAddress: StripeContracts4.Disputes.Request.Update.Evidence.EnhancedEvidence.VisaCompellingEvidence3.PriorUndisputedTransactions.ShippingAddress?

        public init(
            charge: String,
            customerAccountId: Stripe.Change<String>? = nil,
            customerDeviceFingerprint: Stripe.Change<String>? = nil,
            customerDeviceId: Stripe.Change<String>? = nil,
            customerEmailAddress: Stripe.Change<String>? = nil,
            customerPurchaseIp: Stripe.Change<String>? = nil,
            productDescription: Stripe.Change<String>? = nil,
            shippingAddress: StripeContracts4.Disputes.Request.Update.Evidence.EnhancedEvidence.VisaCompellingEvidence3.PriorUndisputedTransactions.ShippingAddress? = nil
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

extension StripeContracts4.Disputes.Request.Update.Evidence.EnhancedEvidence {
    @Form(keys: .snake)
    public struct MastercardCompliance: Hashable, Sendable, Form.Coded {
        public var feeAcknowledged: Bool?

        public init(feeAcknowledged: Bool? = nil) {
            self.feeAcknowledged = feeAcknowledged
        }
    }
}

extension StripeContracts4.Disputes.Request.Update.Evidence.EnhancedEvidence {
    @Form(keys: .snake)
    public struct VisaCompellingEvidence3: Hashable, Sendable, Form.Coded {
        public var disputedTransaction: StripeContracts4.Disputes.Request.Update.Evidence.EnhancedEvidence.VisaCompellingEvidence3.DisputedTransaction?
        public var priorUndisputedTransactions: [StripeContracts4.Disputes.Request.Update.Evidence.EnhancedEvidence.VisaCompellingEvidence3.PriorUndisputedTransactions]?

        public init(
            disputedTransaction: StripeContracts4.Disputes.Request.Update.Evidence.EnhancedEvidence.VisaCompellingEvidence3.DisputedTransaction? = nil,
            priorUndisputedTransactions: [StripeContracts4.Disputes.Request.Update.Evidence.EnhancedEvidence.VisaCompellingEvidence3.PriorUndisputedTransactions]? = nil
        ) {
            self.disputedTransaction = disputedTransaction
            self.priorUndisputedTransactions = priorUndisputedTransactions
        }
    }
}

extension StripeContracts4.Disputes.Request.Update.Evidence.EnhancedEvidence {
    @Form(keys: .snake)
    public struct VisaCompliance: Hashable, Sendable, Form.Coded {
        public var feeAcknowledged: Bool?

        public init(feeAcknowledged: Bool? = nil) {
            self.feeAcknowledged = feeAcknowledged
        }
    }
}

extension StripeContracts4.Disputes.Request.Update.Evidence {
    @Form(keys: .snake)
    public struct Appeal: Hashable, Sendable, Form.Coded {
        public var card: Stripe.Change<StripeContracts4.Disputes.Request.Update.Evidence.Appeal.Card>?

        public init(card: Stripe.Change<StripeContracts4.Disputes.Request.Update.Evidence.Appeal.Card>? = nil) {
            self.card = card
        }
    }
}

extension StripeContracts4.Disputes.Request.Update.Evidence {
    @Form(keys: .snake)
    public struct EnhancedEvidence: Hashable, Sendable, Form.Coded {
        public var mastercardCompliance: StripeContracts4.Disputes.Request.Update.Evidence.EnhancedEvidence.MastercardCompliance?
        @Named("visa_compelling_evidence_3")
        public var visaCompellingEvidence3: StripeContracts4.Disputes.Request.Update.Evidence.EnhancedEvidence.VisaCompellingEvidence3?
        public var visaCompliance: StripeContracts4.Disputes.Request.Update.Evidence.EnhancedEvidence.VisaCompliance?

        public init(
            mastercardCompliance: StripeContracts4.Disputes.Request.Update.Evidence.EnhancedEvidence.MastercardCompliance? = nil,
            visaCompellingEvidence3: StripeContracts4.Disputes.Request.Update.Evidence.EnhancedEvidence.VisaCompellingEvidence3? = nil,
            visaCompliance: StripeContracts4.Disputes.Request.Update.Evidence.EnhancedEvidence.VisaCompliance? = nil
        ) {
            self.mastercardCompliance = mastercardCompliance
            self.visaCompellingEvidence3 = visaCompellingEvidence3
            self.visaCompliance = visaCompliance
        }
    }
}

extension StripeContracts4.Disputes.Request.Update.IntendedSubmissionMethod {
    public var description: String { rawValue }
}

extension StripeContracts4.Disputes.Request.Update {
    @Form(keys: .snake)
    public struct Evidence: Hashable, Sendable, Form.Coded {
        public var accessActivityLog: String?
        public var appeal: Stripe.Change<StripeContracts4.Disputes.Request.Update.Evidence.Appeal>?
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
        public var enhancedEvidence: Stripe.Change<StripeContracts4.Disputes.Request.Update.Evidence.EnhancedEvidence>?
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
            appeal: Stripe.Change<StripeContracts4.Disputes.Request.Update.Evidence.Appeal>? = nil,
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
            enhancedEvidence: Stripe.Change<StripeContracts4.Disputes.Request.Update.Evidence.EnhancedEvidence>? = nil,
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

extension StripeContracts4.Disputes.Request.Update {
    public enum IntendedSubmissionMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case manual
        case preferManual = "prefer_manual"
        case preferSmartDisputes = "prefer_smart_disputes"
        case smartDisputes = "smart_disputes"
    }
}

extension StripeContracts4.Disputes.Request.CloseHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts4.Disputes.Request.CloseHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
