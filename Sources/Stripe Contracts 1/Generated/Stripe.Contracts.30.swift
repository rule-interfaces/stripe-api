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
public import Stripe_Types_4

extension StripeContracts1.V2.MoneyManagement {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RecipientVerifications: RecipientVerifications.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: StripeContracts1.V2.MoneyManagement.RecipientVerifications.Request.CreateHeaders,
                _ request: StripeContracts1.V2.MoneyManagement.RecipientVerifications.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.V2MoneyManagementRecipientVerification
            func get(id: String) async throws(Stripe.Failure) -> Stripe.V2MoneyManagementRecipientVerification
            func acknowledge(
                id: String,
                _ headers: StripeContracts1.V2.MoneyManagement.RecipientVerifications.Request.AcknowledgeHeaders
            ) async throws(Stripe.Failure) -> Stripe.V2MoneyManagementRecipientVerification
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.RecipientVerifications: HTTP.Interface {}

extension StripeContracts1.V2.MoneyManagement.RecipientVerifications.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/money_management/recipient_verifications"
        HTTP.Header.record(StripeContracts1.V2.MoneyManagement.RecipientVerifications.Request.CreateHeaders.self)
        HTTP.Body.json(StripeContracts1.V2.MoneyManagement.RecipientVerifications.Request.Create.self)
    }
}

extension StripeContracts1.V2.MoneyManagement.RecipientVerifications.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/money_management/recipient_verifications"
        \.id
    }
}

extension StripeContracts1.V2.MoneyManagement.RecipientVerifications.Acknowledge: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/money_management/recipient_verifications"
        \.id
        "acknowledge"
        HTTP.Header.record(StripeContracts1.V2.MoneyManagement.RecipientVerifications.Request.AcknowledgeHeaders.self)
    }
}

extension StripeContracts1.V2.MoneyManagement.RecipientVerifications {
    public enum Request {}
}

extension StripeContracts1.V2.MoneyManagement.RecipientVerifications.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.RecipientVerifications.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var payoutMethod: String
        public var recipient: String?

        public init(payoutMethod: String, recipient: String? = nil) {
            self.payoutMethod = payoutMethod
            self.recipient = recipient
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.RecipientVerifications.Request {
    public struct AcknowledgeHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.RecipientVerifications.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts1.V2.MoneyManagement.RecipientVerifications.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.RecipientVerifications.Request.AcknowledgeHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts1.V2.MoneyManagement.RecipientVerifications.Request.AcknowledgeHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
