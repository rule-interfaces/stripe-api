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

extension StripeContracts5.Issuing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Disputes: Disputes.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts5.Issuing.Disputes.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts5.Issuing.Disputes.Reply.List
            func create(
                _ headers: StripeContracts5.Issuing.Disputes.Request.CreateHeaders,
                _ request: StripeContracts5.Issuing.Disputes.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.IssuingDispute
            func get(dispute: String, _ query: StripeContracts5.Issuing.Disputes.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.IssuingDispute
            func update(
                dispute: String,
                _ headers: StripeContracts5.Issuing.Disputes.Request.UpdateHeaders,
                _ request: StripeContracts5.Issuing.Disputes.Request.Update
            ) async throws(Stripe.Failure) -> Stripe.IssuingDispute
            func submit(
                dispute: String,
                _ headers: StripeContracts5.Issuing.Disputes.Request.SubmitHeaders,
                _ request: StripeContracts5.Issuing.Disputes.Request.Submit
            ) async throws(Stripe.Failure) -> Stripe.IssuingDispute
        }
    }
}

extension StripeContracts5.Issuing.Disputes: HTTP.Interface {}

extension StripeContracts5.Issuing.Disputes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/issuing/disputes"
        HTTP.Query.form(StripeContracts5.Issuing.Disputes.Request.ListQuery.self)
    }
}

extension StripeContracts5.Issuing.Disputes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/issuing/disputes"
        HTTP.Header.record(StripeContracts5.Issuing.Disputes.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts5.Issuing.Disputes.Request.Create.self)
    }
}

extension StripeContracts5.Issuing.Disputes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/issuing/disputes"
        \.dispute
        HTTP.Query.form(StripeContracts5.Issuing.Disputes.Request.GetQuery.self)
    }
}

extension StripeContracts5.Issuing.Disputes.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/issuing/disputes"
        \.dispute
        HTTP.Header.record(StripeContracts5.Issuing.Disputes.Request.UpdateHeaders.self)
        HTTP.Body.form(StripeContracts5.Issuing.Disputes.Request.Update.self)
    }
}

extension StripeContracts5.Issuing.Disputes.Submit: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/issuing/disputes"
        \.dispute
        "submit"
        HTTP.Header.record(StripeContracts5.Issuing.Disputes.Request.SubmitHeaders.self)
        HTTP.Body.form(StripeContracts5.Issuing.Disputes.Request.Submit.self)
    }
}

extension StripeContracts5.Issuing.Disputes {
    public enum Request {}
}

extension StripeContracts5.Issuing.Disputes.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var created: StripeContracts5.Issuing.Disputes.Request.ListQuery.Created?
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var startingAfter: String?
        public var status: StripeContracts5.Issuing.Disputes.Request.ListQuery.Status?
        public var transaction: String?

        public init(
            created: StripeContracts5.Issuing.Disputes.Request.ListQuery.Created? = nil,
            endingBefore: String? = nil,
            expand: [String]? = nil,
            limit: Int64? = nil,
            startingAfter: String? = nil,
            status: StripeContracts5.Issuing.Disputes.Request.ListQuery.Status? = nil,
            transaction: String? = nil
        ) {
            self.created = created
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.startingAfter = startingAfter
            self.status = status
            self.transaction = transaction
        }
    }
}

extension StripeContracts5.Issuing.Disputes.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts5.Issuing.Disputes.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var amount: Int64?
        public var evidence: StripeContracts5.Issuing.Disputes.Request.Create.Evidence?
        public var expand: [String]?
        public var metadata: [String: String]?
        public var transaction: String?
        public var treasury: StripeContracts5.Issuing.Disputes.Request.Create.Treasury?

        @inline(never)
        public init(
            amount: Int64? = nil,
            evidence: StripeContracts5.Issuing.Disputes.Request.Create.Evidence? = nil,
            expand: [String]? = nil,
            metadata: [String: String]? = nil,
            transaction: String? = nil,
            treasury: StripeContracts5.Issuing.Disputes.Request.Create.Treasury? = nil
        ) {
            self.amount = amount
            self.evidence = evidence
            self.expand = expand
            self.metadata = metadata
            self.transaction = transaction
            self.treasury = treasury
        }
    }
}

extension StripeContracts5.Issuing.Disputes.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts5.Issuing.Disputes.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts5.Issuing.Disputes.Request {
    @Form(keys: .snake)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var amount: Int64?
        public var evidence: StripeContracts5.Issuing.Disputes.Request.Update.Evidence?
        public var expand: [String]?
        public var metadata: Stripe.Change<[String: String]>?

        @inline(never)
        public init(amount: Int64? = nil, evidence: StripeContracts5.Issuing.Disputes.Request.Update.Evidence? = nil, expand: [String]? = nil, metadata: Stripe.Change<[String: String]>? = nil) {
            self.amount = amount
            self.evidence = evidence
            self.expand = expand
            self.metadata = metadata
        }
    }
}

extension StripeContracts5.Issuing.Disputes.Request {
    public struct SubmitHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts5.Issuing.Disputes.Request {
    @Form(keys: .snake)
    public struct Submit: Hashable, Sendable, Form.Coded {
        public var expand: [String]?
        public var metadata: Stripe.Change<[String: String]>?

        public init(expand: [String]? = nil, metadata: Stripe.Change<[String: String]>? = nil) {
            self.expand = expand
            self.metadata = metadata
        }
    }
}

extension StripeContracts5.Issuing.Disputes {
    public enum Reply {}
}

extension StripeContracts5.Issuing.Disputes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.IssuingDispute]
        public var hasMore: Bool
        public let object: StripeContracts5.Issuing.Disputes.Reply.List.Object
        public var url: String

        public init(data: [Stripe.IssuingDispute], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.IssuingDispute], hasMore: Bool, object: StripeContracts5.Issuing.Disputes.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts5.Issuing.Disputes.Request.ListQuery.Created {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(StripeContracts5.Issuing.Disputes.Request.ListQuery.Created.RangeQuerySpecs.fields, node) { return .rangeQuerySpecs(value) }
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .rangeQuerySpecs(let value): try StripeContracts5.Issuing.Disputes.Request.ListQuery.Created.RangeQuerySpecs.fields.serialize(value, into: &node)
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension StripeContracts5.Issuing.Disputes.Request.ListQuery.Created {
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

extension StripeContracts5.Issuing.Disputes.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension StripeContracts5.Issuing.Disputes.Request.ListQuery {
    public indirect enum Created: Hashable, Sendable, Form.Coded {
        case rangeQuerySpecs(StripeContracts5.Issuing.Disputes.Request.ListQuery.Created.RangeQuerySpecs)
        case integer(Int64)
    }
}

extension StripeContracts5.Issuing.Disputes.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case expired
        case lost
        case submitted
        case unsubmitted
        case won
    }
}

extension StripeContracts5.Issuing.Disputes.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts5.Issuing.Disputes.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts5.Issuing.Disputes.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts5.Issuing.Disputes.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts5.Issuing.Disputes.Request.Create.Evidence.Canceled.ProductType {
    public var description: String { rawValue }
}

extension StripeContracts5.Issuing.Disputes.Request.Create.Evidence.Canceled.ReturnStatus {
    public var description: String { rawValue }
}

extension StripeContracts5.Issuing.Disputes.Request.Create.Evidence.Canceled {
    public enum ProductType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case merchandise
        case service
    }
}

extension StripeContracts5.Issuing.Disputes.Request.Create.Evidence.Canceled {
    public enum ReturnStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case merchantRejected = "merchant_rejected"
        case successful
    }
}

extension StripeContracts5.Issuing.Disputes.Request.Create.Evidence.MerchandiseNotAsDescribed.ReturnStatus {
    public var description: String { rawValue }
}

extension StripeContracts5.Issuing.Disputes.Request.Create.Evidence.MerchandiseNotAsDescribed {
    public enum ReturnStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case merchantRejected = "merchant_rejected"
        case successful
    }
}

extension StripeContracts5.Issuing.Disputes.Request.Create.Evidence.NotReceived.ProductType {
    public var description: String { rawValue }
}

extension StripeContracts5.Issuing.Disputes.Request.Create.Evidence.NotReceived {
    public enum ProductType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case merchandise
        case service
    }
}

extension StripeContracts5.Issuing.Disputes.Request.Create.Evidence.Other.ProductType {
    public var description: String { rawValue }
}

extension StripeContracts5.Issuing.Disputes.Request.Create.Evidence.Other {
    public enum ProductType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case merchandise
        case service
    }
}

extension StripeContracts5.Issuing.Disputes.Request.Create.Evidence.Reason {
    public var description: String { rawValue }
}

extension StripeContracts5.Issuing.Disputes.Request.Create.Evidence {
    @Form(keys: .snake)
    public struct Canceled: Hashable, Sendable, Form.Coded {
        public var additionalDocumentation: Stripe.Change<String>?
        public var canceledAt: Stripe.Change<Int64>?
        public var cancellationPolicyProvided: Stripe.Change<Bool>?
        public var cancellationReason: Stripe.Change<String>?
        public var expectedAt: Stripe.Change<Int64>?
        public var explanation: Stripe.Change<String>?
        public var productDescription: Stripe.Change<String>?
        public var productType: Stripe.Change<StripeContracts5.Issuing.Disputes.Request.Create.Evidence.Canceled.ProductType>?
        public var returnStatus: Stripe.Change<StripeContracts5.Issuing.Disputes.Request.Create.Evidence.Canceled.ReturnStatus>?
        public var returnedAt: Stripe.Change<Int64>?

        public init(
            additionalDocumentation: Stripe.Change<String>? = nil,
            canceledAt: Stripe.Change<Int64>? = nil,
            cancellationPolicyProvided: Stripe.Change<Bool>? = nil,
            cancellationReason: Stripe.Change<String>? = nil,
            expectedAt: Stripe.Change<Int64>? = nil,
            explanation: Stripe.Change<String>? = nil,
            productDescription: Stripe.Change<String>? = nil,
            productType: Stripe.Change<StripeContracts5.Issuing.Disputes.Request.Create.Evidence.Canceled.ProductType>? = nil,
            returnStatus: Stripe.Change<StripeContracts5.Issuing.Disputes.Request.Create.Evidence.Canceled.ReturnStatus>? = nil,
            returnedAt: Stripe.Change<Int64>? = nil
        ) {
            self.additionalDocumentation = additionalDocumentation
            self.canceledAt = canceledAt
            self.cancellationPolicyProvided = cancellationPolicyProvided
            self.cancellationReason = cancellationReason
            self.expectedAt = expectedAt
            self.explanation = explanation
            self.productDescription = productDescription
            self.productType = productType
            self.returnStatus = returnStatus
            self.returnedAt = returnedAt
        }
    }
}

extension StripeContracts5.Issuing.Disputes.Request.Create.Evidence {
    @Form(keys: .snake)
    public struct Duplicate: Hashable, Sendable, Form.Coded {
        public var additionalDocumentation: Stripe.Change<String>?
        public var cardStatement: Stripe.Change<String>?
        public var cashReceipt: Stripe.Change<String>?
        public var checkImage: Stripe.Change<String>?
        public var explanation: Stripe.Change<String>?
        public var originalTransaction: String?

        public init(
            additionalDocumentation: Stripe.Change<String>? = nil,
            cardStatement: Stripe.Change<String>? = nil,
            cashReceipt: Stripe.Change<String>? = nil,
            checkImage: Stripe.Change<String>? = nil,
            explanation: Stripe.Change<String>? = nil,
            originalTransaction: String? = nil
        ) {
            self.additionalDocumentation = additionalDocumentation
            self.cardStatement = cardStatement
            self.cashReceipt = cashReceipt
            self.checkImage = checkImage
            self.explanation = explanation
            self.originalTransaction = originalTransaction
        }
    }
}

extension StripeContracts5.Issuing.Disputes.Request.Create.Evidence {
    @Form(keys: .snake)
    public struct Fraudulent: Hashable, Sendable, Form.Coded {
        public var additionalDocumentation: Stripe.Change<String>?
        public var explanation: Stripe.Change<String>?

        public init(additionalDocumentation: Stripe.Change<String>? = nil, explanation: Stripe.Change<String>? = nil) {
            self.additionalDocumentation = additionalDocumentation
            self.explanation = explanation
        }
    }
}

extension StripeContracts5.Issuing.Disputes.Request.Create.Evidence {
    @Form(keys: .snake)
    public struct MerchandiseNotAsDescribed: Hashable, Sendable, Form.Coded {
        public var additionalDocumentation: Stripe.Change<String>?
        public var explanation: Stripe.Change<String>?
        public var receivedAt: Stripe.Change<Int64>?
        public var returnDescription: Stripe.Change<String>?
        public var returnStatus: Stripe.Change<StripeContracts5.Issuing.Disputes.Request.Create.Evidence.MerchandiseNotAsDescribed.ReturnStatus>?
        public var returnedAt: Stripe.Change<Int64>?

        public init(
            additionalDocumentation: Stripe.Change<String>? = nil,
            explanation: Stripe.Change<String>? = nil,
            receivedAt: Stripe.Change<Int64>? = nil,
            returnDescription: Stripe.Change<String>? = nil,
            returnStatus: Stripe.Change<StripeContracts5.Issuing.Disputes.Request.Create.Evidence.MerchandiseNotAsDescribed.ReturnStatus>? = nil,
            returnedAt: Stripe.Change<Int64>? = nil
        ) {
            self.additionalDocumentation = additionalDocumentation
            self.explanation = explanation
            self.receivedAt = receivedAt
            self.returnDescription = returnDescription
            self.returnStatus = returnStatus
            self.returnedAt = returnedAt
        }
    }
}

extension StripeContracts5.Issuing.Disputes.Request.Create.Evidence {
    @Form(keys: .snake)
    public struct NoValidAuthorization: Hashable, Sendable, Form.Coded {
        public var additionalDocumentation: Stripe.Change<String>?
        public var explanation: Stripe.Change<String>?

        public init(additionalDocumentation: Stripe.Change<String>? = nil, explanation: Stripe.Change<String>? = nil) {
            self.additionalDocumentation = additionalDocumentation
            self.explanation = explanation
        }
    }
}

extension StripeContracts5.Issuing.Disputes.Request.Create.Evidence {
    @Form(keys: .snake)
    public struct NotReceived: Hashable, Sendable, Form.Coded {
        public var additionalDocumentation: Stripe.Change<String>?
        public var expectedAt: Stripe.Change<Int64>?
        public var explanation: Stripe.Change<String>?
        public var productDescription: Stripe.Change<String>?
        public var productType: Stripe.Change<StripeContracts5.Issuing.Disputes.Request.Create.Evidence.NotReceived.ProductType>?

        public init(
            additionalDocumentation: Stripe.Change<String>? = nil,
            expectedAt: Stripe.Change<Int64>? = nil,
            explanation: Stripe.Change<String>? = nil,
            productDescription: Stripe.Change<String>? = nil,
            productType: Stripe.Change<StripeContracts5.Issuing.Disputes.Request.Create.Evidence.NotReceived.ProductType>? = nil
        ) {
            self.additionalDocumentation = additionalDocumentation
            self.expectedAt = expectedAt
            self.explanation = explanation
            self.productDescription = productDescription
            self.productType = productType
        }
    }
}

extension StripeContracts5.Issuing.Disputes.Request.Create.Evidence {
    @Form(keys: .snake)
    public struct Other: Hashable, Sendable, Form.Coded {
        public var additionalDocumentation: Stripe.Change<String>?
        public var explanation: Stripe.Change<String>?
        public var productDescription: Stripe.Change<String>?
        public var productType: Stripe.Change<StripeContracts5.Issuing.Disputes.Request.Create.Evidence.Other.ProductType>?

        public init(
            additionalDocumentation: Stripe.Change<String>? = nil,
            explanation: Stripe.Change<String>? = nil,
            productDescription: Stripe.Change<String>? = nil,
            productType: Stripe.Change<StripeContracts5.Issuing.Disputes.Request.Create.Evidence.Other.ProductType>? = nil
        ) {
            self.additionalDocumentation = additionalDocumentation
            self.explanation = explanation
            self.productDescription = productDescription
            self.productType = productType
        }
    }
}

extension StripeContracts5.Issuing.Disputes.Request.Create.Evidence {
    public enum Reason: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case canceled
        case duplicate
        case fraudulent
        case merchandiseNotAsDescribed = "merchandise_not_as_described"
        case noValidAuthorization = "no_valid_authorization"
        case notReceived = "not_received"
        case other
        case serviceNotAsDescribed = "service_not_as_described"
    }
}

extension StripeContracts5.Issuing.Disputes.Request.Create.Evidence {
    @Form(keys: .snake)
    public struct ServiceNotAsDescribed: Hashable, Sendable, Form.Coded {
        public var additionalDocumentation: Stripe.Change<String>?
        public var canceledAt: Stripe.Change<Int64>?
        public var cancellationReason: Stripe.Change<String>?
        public var explanation: Stripe.Change<String>?
        public var receivedAt: Stripe.Change<Int64>?

        public init(
            additionalDocumentation: Stripe.Change<String>? = nil,
            canceledAt: Stripe.Change<Int64>? = nil,
            cancellationReason: Stripe.Change<String>? = nil,
            explanation: Stripe.Change<String>? = nil,
            receivedAt: Stripe.Change<Int64>? = nil
        ) {
            self.additionalDocumentation = additionalDocumentation
            self.canceledAt = canceledAt
            self.cancellationReason = cancellationReason
            self.explanation = explanation
            self.receivedAt = receivedAt
        }
    }
}

extension StripeContracts5.Issuing.Disputes.Request.Create {
    @Form(keys: .snake)
    public struct Evidence: Hashable, Sendable, Form.Coded {
        public var canceled: Stripe.Change<StripeContracts5.Issuing.Disputes.Request.Create.Evidence.Canceled>?
        public var duplicate: Stripe.Change<StripeContracts5.Issuing.Disputes.Request.Create.Evidence.Duplicate>?
        public var fraudulent: Stripe.Change<StripeContracts5.Issuing.Disputes.Request.Create.Evidence.Fraudulent>?
        public var merchandiseNotAsDescribed: Stripe.Change<StripeContracts5.Issuing.Disputes.Request.Create.Evidence.MerchandiseNotAsDescribed>?
        public var noValidAuthorization: Stripe.Change<StripeContracts5.Issuing.Disputes.Request.Create.Evidence.NoValidAuthorization>?
        public var notReceived: Stripe.Change<StripeContracts5.Issuing.Disputes.Request.Create.Evidence.NotReceived>?
        public var other: Stripe.Change<StripeContracts5.Issuing.Disputes.Request.Create.Evidence.Other>?
        public var reason: StripeContracts5.Issuing.Disputes.Request.Create.Evidence.Reason?
        public var serviceNotAsDescribed: Stripe.Change<StripeContracts5.Issuing.Disputes.Request.Create.Evidence.ServiceNotAsDescribed>?

        @inline(never)
        public init(
            canceled: Stripe.Change<StripeContracts5.Issuing.Disputes.Request.Create.Evidence.Canceled>? = nil,
            duplicate: Stripe.Change<StripeContracts5.Issuing.Disputes.Request.Create.Evidence.Duplicate>? = nil,
            fraudulent: Stripe.Change<StripeContracts5.Issuing.Disputes.Request.Create.Evidence.Fraudulent>? = nil,
            merchandiseNotAsDescribed: Stripe.Change<StripeContracts5.Issuing.Disputes.Request.Create.Evidence.MerchandiseNotAsDescribed>? = nil,
            noValidAuthorization: Stripe.Change<StripeContracts5.Issuing.Disputes.Request.Create.Evidence.NoValidAuthorization>? = nil,
            notReceived: Stripe.Change<StripeContracts5.Issuing.Disputes.Request.Create.Evidence.NotReceived>? = nil,
            other: Stripe.Change<StripeContracts5.Issuing.Disputes.Request.Create.Evidence.Other>? = nil,
            reason: StripeContracts5.Issuing.Disputes.Request.Create.Evidence.Reason? = nil,
            serviceNotAsDescribed: Stripe.Change<StripeContracts5.Issuing.Disputes.Request.Create.Evidence.ServiceNotAsDescribed>? = nil
        ) {
            self.canceled = canceled
            self.duplicate = duplicate
            self.fraudulent = fraudulent
            self.merchandiseNotAsDescribed = merchandiseNotAsDescribed
            self.noValidAuthorization = noValidAuthorization
            self.notReceived = notReceived
            self.other = other
            self.reason = reason
            self.serviceNotAsDescribed = serviceNotAsDescribed
        }
    }
}

extension StripeContracts5.Issuing.Disputes.Request.Create {
    @Form(keys: .snake)
    public struct Treasury: Hashable, Sendable, Form.Coded {
        public var receivedDebit: String

        public init(receivedDebit: String) {
            self.receivedDebit = receivedDebit
        }
    }
}

extension StripeContracts5.Issuing.Disputes.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts5.Issuing.Disputes.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts5.Issuing.Disputes.Request.Update.Evidence.Canceled.ProductType {
    public var description: String { rawValue }
}

extension StripeContracts5.Issuing.Disputes.Request.Update.Evidence.Canceled.ReturnStatus {
    public var description: String { rawValue }
}

extension StripeContracts5.Issuing.Disputes.Request.Update.Evidence.Canceled {
    public enum ProductType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case merchandise
        case service
    }
}

extension StripeContracts5.Issuing.Disputes.Request.Update.Evidence.Canceled {
    public enum ReturnStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case merchantRejected = "merchant_rejected"
        case successful
    }
}

extension StripeContracts5.Issuing.Disputes.Request.Update.Evidence.MerchandiseNotAsDescribed.ReturnStatus {
    public var description: String { rawValue }
}

extension StripeContracts5.Issuing.Disputes.Request.Update.Evidence.MerchandiseNotAsDescribed {
    public enum ReturnStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case merchantRejected = "merchant_rejected"
        case successful
    }
}

extension StripeContracts5.Issuing.Disputes.Request.Update.Evidence.NotReceived.ProductType {
    public var description: String { rawValue }
}

extension StripeContracts5.Issuing.Disputes.Request.Update.Evidence.NotReceived {
    public enum ProductType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case merchandise
        case service
    }
}

extension StripeContracts5.Issuing.Disputes.Request.Update.Evidence.Other.ProductType {
    public var description: String { rawValue }
}

extension StripeContracts5.Issuing.Disputes.Request.Update.Evidence.Other {
    public enum ProductType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case merchandise
        case service
    }
}

extension StripeContracts5.Issuing.Disputes.Request.Update.Evidence.Reason {
    public var description: String { rawValue }
}

extension StripeContracts5.Issuing.Disputes.Request.Update.Evidence {
    @Form(keys: .snake)
    public struct Canceled: Hashable, Sendable, Form.Coded {
        public var additionalDocumentation: Stripe.Change<String>?
        public var canceledAt: Stripe.Change<Int64>?
        public var cancellationPolicyProvided: Stripe.Change<Bool>?
        public var cancellationReason: Stripe.Change<String>?
        public var expectedAt: Stripe.Change<Int64>?
        public var explanation: Stripe.Change<String>?
        public var productDescription: Stripe.Change<String>?
        public var productType: Stripe.Change<StripeContracts5.Issuing.Disputes.Request.Update.Evidence.Canceled.ProductType>?
        public var returnStatus: Stripe.Change<StripeContracts5.Issuing.Disputes.Request.Update.Evidence.Canceled.ReturnStatus>?
        public var returnedAt: Stripe.Change<Int64>?

        public init(
            additionalDocumentation: Stripe.Change<String>? = nil,
            canceledAt: Stripe.Change<Int64>? = nil,
            cancellationPolicyProvided: Stripe.Change<Bool>? = nil,
            cancellationReason: Stripe.Change<String>? = nil,
            expectedAt: Stripe.Change<Int64>? = nil,
            explanation: Stripe.Change<String>? = nil,
            productDescription: Stripe.Change<String>? = nil,
            productType: Stripe.Change<StripeContracts5.Issuing.Disputes.Request.Update.Evidence.Canceled.ProductType>? = nil,
            returnStatus: Stripe.Change<StripeContracts5.Issuing.Disputes.Request.Update.Evidence.Canceled.ReturnStatus>? = nil,
            returnedAt: Stripe.Change<Int64>? = nil
        ) {
            self.additionalDocumentation = additionalDocumentation
            self.canceledAt = canceledAt
            self.cancellationPolicyProvided = cancellationPolicyProvided
            self.cancellationReason = cancellationReason
            self.expectedAt = expectedAt
            self.explanation = explanation
            self.productDescription = productDescription
            self.productType = productType
            self.returnStatus = returnStatus
            self.returnedAt = returnedAt
        }
    }
}

extension StripeContracts5.Issuing.Disputes.Request.Update.Evidence {
    @Form(keys: .snake)
    public struct Duplicate: Hashable, Sendable, Form.Coded {
        public var additionalDocumentation: Stripe.Change<String>?
        public var cardStatement: Stripe.Change<String>?
        public var cashReceipt: Stripe.Change<String>?
        public var checkImage: Stripe.Change<String>?
        public var explanation: Stripe.Change<String>?
        public var originalTransaction: String?

        public init(
            additionalDocumentation: Stripe.Change<String>? = nil,
            cardStatement: Stripe.Change<String>? = nil,
            cashReceipt: Stripe.Change<String>? = nil,
            checkImage: Stripe.Change<String>? = nil,
            explanation: Stripe.Change<String>? = nil,
            originalTransaction: String? = nil
        ) {
            self.additionalDocumentation = additionalDocumentation
            self.cardStatement = cardStatement
            self.cashReceipt = cashReceipt
            self.checkImage = checkImage
            self.explanation = explanation
            self.originalTransaction = originalTransaction
        }
    }
}

extension StripeContracts5.Issuing.Disputes.Request.Update.Evidence {
    @Form(keys: .snake)
    public struct Fraudulent: Hashable, Sendable, Form.Coded {
        public var additionalDocumentation: Stripe.Change<String>?
        public var explanation: Stripe.Change<String>?

        public init(additionalDocumentation: Stripe.Change<String>? = nil, explanation: Stripe.Change<String>? = nil) {
            self.additionalDocumentation = additionalDocumentation
            self.explanation = explanation
        }
    }
}

extension StripeContracts5.Issuing.Disputes.Request.Update.Evidence {
    @Form(keys: .snake)
    public struct MerchandiseNotAsDescribed: Hashable, Sendable, Form.Coded {
        public var additionalDocumentation: Stripe.Change<String>?
        public var explanation: Stripe.Change<String>?
        public var receivedAt: Stripe.Change<Int64>?
        public var returnDescription: Stripe.Change<String>?
        public var returnStatus: Stripe.Change<StripeContracts5.Issuing.Disputes.Request.Update.Evidence.MerchandiseNotAsDescribed.ReturnStatus>?
        public var returnedAt: Stripe.Change<Int64>?

        public init(
            additionalDocumentation: Stripe.Change<String>? = nil,
            explanation: Stripe.Change<String>? = nil,
            receivedAt: Stripe.Change<Int64>? = nil,
            returnDescription: Stripe.Change<String>? = nil,
            returnStatus: Stripe.Change<StripeContracts5.Issuing.Disputes.Request.Update.Evidence.MerchandiseNotAsDescribed.ReturnStatus>? = nil,
            returnedAt: Stripe.Change<Int64>? = nil
        ) {
            self.additionalDocumentation = additionalDocumentation
            self.explanation = explanation
            self.receivedAt = receivedAt
            self.returnDescription = returnDescription
            self.returnStatus = returnStatus
            self.returnedAt = returnedAt
        }
    }
}

extension StripeContracts5.Issuing.Disputes.Request.Update.Evidence {
    @Form(keys: .snake)
    public struct NoValidAuthorization: Hashable, Sendable, Form.Coded {
        public var additionalDocumentation: Stripe.Change<String>?
        public var explanation: Stripe.Change<String>?

        public init(additionalDocumentation: Stripe.Change<String>? = nil, explanation: Stripe.Change<String>? = nil) {
            self.additionalDocumentation = additionalDocumentation
            self.explanation = explanation
        }
    }
}

extension StripeContracts5.Issuing.Disputes.Request.Update.Evidence {
    @Form(keys: .snake)
    public struct NotReceived: Hashable, Sendable, Form.Coded {
        public var additionalDocumentation: Stripe.Change<String>?
        public var expectedAt: Stripe.Change<Int64>?
        public var explanation: Stripe.Change<String>?
        public var productDescription: Stripe.Change<String>?
        public var productType: Stripe.Change<StripeContracts5.Issuing.Disputes.Request.Update.Evidence.NotReceived.ProductType>?

        public init(
            additionalDocumentation: Stripe.Change<String>? = nil,
            expectedAt: Stripe.Change<Int64>? = nil,
            explanation: Stripe.Change<String>? = nil,
            productDescription: Stripe.Change<String>? = nil,
            productType: Stripe.Change<StripeContracts5.Issuing.Disputes.Request.Update.Evidence.NotReceived.ProductType>? = nil
        ) {
            self.additionalDocumentation = additionalDocumentation
            self.expectedAt = expectedAt
            self.explanation = explanation
            self.productDescription = productDescription
            self.productType = productType
        }
    }
}

extension StripeContracts5.Issuing.Disputes.Request.Update.Evidence {
    @Form(keys: .snake)
    public struct Other: Hashable, Sendable, Form.Coded {
        public var additionalDocumentation: Stripe.Change<String>?
        public var explanation: Stripe.Change<String>?
        public var productDescription: Stripe.Change<String>?
        public var productType: Stripe.Change<StripeContracts5.Issuing.Disputes.Request.Update.Evidence.Other.ProductType>?

        public init(
            additionalDocumentation: Stripe.Change<String>? = nil,
            explanation: Stripe.Change<String>? = nil,
            productDescription: Stripe.Change<String>? = nil,
            productType: Stripe.Change<StripeContracts5.Issuing.Disputes.Request.Update.Evidence.Other.ProductType>? = nil
        ) {
            self.additionalDocumentation = additionalDocumentation
            self.explanation = explanation
            self.productDescription = productDescription
            self.productType = productType
        }
    }
}

extension StripeContracts5.Issuing.Disputes.Request.Update.Evidence {
    public enum Reason: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case canceled
        case duplicate
        case fraudulent
        case merchandiseNotAsDescribed = "merchandise_not_as_described"
        case noValidAuthorization = "no_valid_authorization"
        case notReceived = "not_received"
        case other
        case serviceNotAsDescribed = "service_not_as_described"
    }
}

extension StripeContracts5.Issuing.Disputes.Request.Update.Evidence {
    @Form(keys: .snake)
    public struct ServiceNotAsDescribed: Hashable, Sendable, Form.Coded {
        public var additionalDocumentation: Stripe.Change<String>?
        public var canceledAt: Stripe.Change<Int64>?
        public var cancellationReason: Stripe.Change<String>?
        public var explanation: Stripe.Change<String>?
        public var receivedAt: Stripe.Change<Int64>?

        public init(
            additionalDocumentation: Stripe.Change<String>? = nil,
            canceledAt: Stripe.Change<Int64>? = nil,
            cancellationReason: Stripe.Change<String>? = nil,
            explanation: Stripe.Change<String>? = nil,
            receivedAt: Stripe.Change<Int64>? = nil
        ) {
            self.additionalDocumentation = additionalDocumentation
            self.canceledAt = canceledAt
            self.cancellationReason = cancellationReason
            self.explanation = explanation
            self.receivedAt = receivedAt
        }
    }
}

extension StripeContracts5.Issuing.Disputes.Request.Update {
    @Form(keys: .snake)
    public struct Evidence: Hashable, Sendable, Form.Coded {
        public var canceled: Stripe.Change<StripeContracts5.Issuing.Disputes.Request.Update.Evidence.Canceled>?
        public var duplicate: Stripe.Change<StripeContracts5.Issuing.Disputes.Request.Update.Evidence.Duplicate>?
        public var fraudulent: Stripe.Change<StripeContracts5.Issuing.Disputes.Request.Update.Evidence.Fraudulent>?
        public var merchandiseNotAsDescribed: Stripe.Change<StripeContracts5.Issuing.Disputes.Request.Update.Evidence.MerchandiseNotAsDescribed>?
        public var noValidAuthorization: Stripe.Change<StripeContracts5.Issuing.Disputes.Request.Update.Evidence.NoValidAuthorization>?
        public var notReceived: Stripe.Change<StripeContracts5.Issuing.Disputes.Request.Update.Evidence.NotReceived>?
        public var other: Stripe.Change<StripeContracts5.Issuing.Disputes.Request.Update.Evidence.Other>?
        public var reason: StripeContracts5.Issuing.Disputes.Request.Update.Evidence.Reason?
        public var serviceNotAsDescribed: Stripe.Change<StripeContracts5.Issuing.Disputes.Request.Update.Evidence.ServiceNotAsDescribed>?

        @inline(never)
        public init(
            canceled: Stripe.Change<StripeContracts5.Issuing.Disputes.Request.Update.Evidence.Canceled>? = nil,
            duplicate: Stripe.Change<StripeContracts5.Issuing.Disputes.Request.Update.Evidence.Duplicate>? = nil,
            fraudulent: Stripe.Change<StripeContracts5.Issuing.Disputes.Request.Update.Evidence.Fraudulent>? = nil,
            merchandiseNotAsDescribed: Stripe.Change<StripeContracts5.Issuing.Disputes.Request.Update.Evidence.MerchandiseNotAsDescribed>? = nil,
            noValidAuthorization: Stripe.Change<StripeContracts5.Issuing.Disputes.Request.Update.Evidence.NoValidAuthorization>? = nil,
            notReceived: Stripe.Change<StripeContracts5.Issuing.Disputes.Request.Update.Evidence.NotReceived>? = nil,
            other: Stripe.Change<StripeContracts5.Issuing.Disputes.Request.Update.Evidence.Other>? = nil,
            reason: StripeContracts5.Issuing.Disputes.Request.Update.Evidence.Reason? = nil,
            serviceNotAsDescribed: Stripe.Change<StripeContracts5.Issuing.Disputes.Request.Update.Evidence.ServiceNotAsDescribed>? = nil
        ) {
            self.canceled = canceled
            self.duplicate = duplicate
            self.fraudulent = fraudulent
            self.merchandiseNotAsDescribed = merchandiseNotAsDescribed
            self.noValidAuthorization = noValidAuthorization
            self.notReceived = notReceived
            self.other = other
            self.reason = reason
            self.serviceNotAsDescribed = serviceNotAsDescribed
        }
    }
}

extension StripeContracts5.Issuing.Disputes.Request.SubmitHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts5.Issuing.Disputes.Request.SubmitHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
