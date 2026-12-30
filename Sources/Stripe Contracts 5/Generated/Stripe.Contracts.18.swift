public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stripe_Types
public import Stripe_Types_7

extension StripeContracts5 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PaymentIntents: PaymentIntents.Interface, Sendable {
        public protocol Interface {
            var search: StripeContracts5.PaymentIntents.Search { get }
            var amountDetailsLineItems: StripeContracts5.PaymentIntents.AmountDetailsLineItems { get }
            func list(_ query: StripeContracts5.PaymentIntents.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts5.PaymentIntents.Reply.List
            func create(
                _ headers: StripeContracts5.PaymentIntents.Request.CreateHeaders,
                _ request: StripeContracts5.PaymentIntents.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.PaymentIntent
            func get(intent: String, _ query: StripeContracts5.PaymentIntents.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.PaymentIntent
            func update(
                intent: String,
                _ headers: StripeContracts5.PaymentIntents.Request.UpdateHeaders,
                _ request: StripeContracts5.PaymentIntents.Request.Update
            ) async throws(Stripe.Failure) -> Stripe.PaymentIntent
            func applyCustomerBalance(
                intent: String,
                _ headers: StripeContracts5.PaymentIntents.Request.ApplyCustomerBalanceHeaders,
                _ request: StripeContracts5.PaymentIntents.Request.ApplyCustomerBalance
            ) async throws(Stripe.Failure) -> Stripe.PaymentIntent
            func cancel(
                intent: String,
                _ headers: StripeContracts5.PaymentIntents.Request.CancelHeaders,
                _ request: StripeContracts5.PaymentIntents.Request.Cancel
            ) async throws(Stripe.Failure) -> Stripe.PaymentIntent
            func capture(
                intent: String,
                _ headers: StripeContracts5.PaymentIntents.Request.CaptureHeaders,
                _ request: StripeContracts5.PaymentIntents.Request.Capture
            ) async throws(Stripe.Failure) -> Stripe.PaymentIntent
            func confirm(
                intent: String,
                _ headers: StripeContracts5.PaymentIntents.Request.ConfirmHeaders,
                _ request: StripeContracts5.PaymentIntents.Request.Confirm
            ) async throws(Stripe.Failure) -> Stripe.PaymentIntent
            func incrementAuthorization(
                intent: String,
                _ headers: StripeContracts5.PaymentIntents.Request.IncrementAuthorizationHeaders,
                _ request: StripeContracts5.PaymentIntents.Request.IncrementAuthorization
            ) async throws(Stripe.Failure) -> Stripe.PaymentIntent
            func verifyMicrodeposits(
                intent: String,
                _ headers: StripeContracts5.PaymentIntents.Request.VerifyMicrodepositsHeaders,
                _ request: StripeContracts5.PaymentIntents.Request.VerifyMicrodeposits
            ) async throws(Stripe.Failure) -> Stripe.PaymentIntent
        }
    }
}

extension StripeContracts5.PaymentIntents: HTTP.Interface {}

extension StripeContracts5.PaymentIntents.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/payment_intents"
        HTTP.Query.form(StripeContracts5.PaymentIntents.Request.ListQuery.self)
    }
}

extension StripeContracts5.PaymentIntents.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/payment_intents"
        HTTP.Header.record(StripeContracts5.PaymentIntents.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts5.PaymentIntents.Request.Create.self)
    }
}

extension StripeContracts5.PaymentIntents.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v1/payment_intents/search")
        "v1/payment_intents"
        \.intent
        HTTP.Query.form(StripeContracts5.PaymentIntents.Request.GetQuery.self)
    }
}

extension StripeContracts5.PaymentIntents.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/payment_intents"
        \.intent
        HTTP.Header.record(StripeContracts5.PaymentIntents.Request.UpdateHeaders.self)
        HTTP.Body.form(StripeContracts5.PaymentIntents.Request.Update.self)
    }
}

extension StripeContracts5.PaymentIntents.ApplyCustomerBalance: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/payment_intents"
        \.intent
        "apply_customer_balance"
        HTTP.Header.record(StripeContracts5.PaymentIntents.Request.ApplyCustomerBalanceHeaders.self)
        HTTP.Body.form(StripeContracts5.PaymentIntents.Request.ApplyCustomerBalance.self)
    }
}

extension StripeContracts5.PaymentIntents.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/payment_intents"
        \.intent
        "cancel"
        HTTP.Header.record(StripeContracts5.PaymentIntents.Request.CancelHeaders.self)
        HTTP.Body.form(StripeContracts5.PaymentIntents.Request.Cancel.self)
    }
}

extension StripeContracts5.PaymentIntents.Capture: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/payment_intents"
        \.intent
        "capture"
        HTTP.Header.record(StripeContracts5.PaymentIntents.Request.CaptureHeaders.self)
        HTTP.Body.form(StripeContracts5.PaymentIntents.Request.Capture.self)
    }
}

extension StripeContracts5.PaymentIntents.Confirm: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/payment_intents"
        \.intent
        "confirm"
        HTTP.Header.record(StripeContracts5.PaymentIntents.Request.ConfirmHeaders.self)
        HTTP.Body.form(StripeContracts5.PaymentIntents.Request.Confirm.self)
    }
}

extension StripeContracts5.PaymentIntents.IncrementAuthorization: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/payment_intents"
        \.intent
        "increment_authorization"
        HTTP.Header.record(StripeContracts5.PaymentIntents.Request.IncrementAuthorizationHeaders.self)
        HTTP.Body.form(StripeContracts5.PaymentIntents.Request.IncrementAuthorization.self)
    }
}

extension StripeContracts5.PaymentIntents.VerifyMicrodeposits: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/payment_intents"
        \.intent
        "verify_microdeposits"
        HTTP.Header.record(StripeContracts5.PaymentIntents.Request.VerifyMicrodepositsHeaders.self)
        HTTP.Body.form(StripeContracts5.PaymentIntents.Request.VerifyMicrodeposits.self)
    }
}

extension StripeContracts5.PaymentIntents {
    public enum Reply {}
}

extension StripeContracts5.PaymentIntents.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.PaymentIntent]
        public var hasMore: Bool
        public let object: StripeContracts5.PaymentIntents.Reply.List.Object
        public var url: String

        public init(data: [Stripe.PaymentIntent], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.PaymentIntent], hasMore: Bool, object: StripeContracts5.PaymentIntents.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts5.PaymentIntents.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}
