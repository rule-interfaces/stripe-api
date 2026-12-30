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
public import Stripe_Types_1

extension StripeContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AccountLinks: AccountLinks.Interface, Sendable {
        public protocol Interface {
            func create(_ headers: StripeContracts2.AccountLinks.Request.CreateHeaders, _ request: StripeContracts2.AccountLinks.Request.Create) async throws(Stripe.Failure) -> Stripe.AccountLink
        }
    }
}

extension StripeContracts2.AccountLinks: HTTP.Interface {}

extension StripeContracts2.AccountLinks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/account_links"
        HTTP.Header.record(StripeContracts2.AccountLinks.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts2.AccountLinks.Request.Create.self)
    }
}

extension StripeContracts2.AccountLinks {
    public enum Request {}
}

extension StripeContracts2.AccountLinks.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts2.AccountLinks.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var account: String
        public var type: StripeContracts2.AccountLinks.Request.Create.TypeValue
        public var collect: StripeContracts2.AccountLinks.Request.Create.Collect?
        public var collectionOptions: StripeContracts2.AccountLinks.Request.Create.CollectionOptions?
        public var expand: [String]?
        public var refreshUrl: String?
        public var returnUrl: String?

        public init(
            account: String,
            type: StripeContracts2.AccountLinks.Request.Create.TypeValue,
            collect: StripeContracts2.AccountLinks.Request.Create.Collect? = nil,
            collectionOptions: StripeContracts2.AccountLinks.Request.Create.CollectionOptions? = nil,
            expand: [String]? = nil,
            refreshUrl: String? = nil,
            returnUrl: String? = nil
        ) {
            self.account = account
            self.type = type
            self.collect = collect
            self.collectionOptions = collectionOptions
            self.expand = expand
            self.refreshUrl = refreshUrl
            self.returnUrl = returnUrl
        }
    }
}

extension StripeContracts2.AccountLinks.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts2.AccountLinks.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts2.AccountLinks.Request.Create.Collect {
    public var description: String { rawValue }
}

extension StripeContracts2.AccountLinks.Request.Create.CollectionOptions.FieldsValue {
    public var description: String { rawValue }
}

extension StripeContracts2.AccountLinks.Request.Create.CollectionOptions.FutureRequirements {
    public var description: String { rawValue }
}

extension StripeContracts2.AccountLinks.Request.Create.CollectionOptions {
    public enum FieldsValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case currentlyDue = "currently_due"
        case eventuallyDue = "eventually_due"
    }
}

extension StripeContracts2.AccountLinks.Request.Create.CollectionOptions {
    public enum FutureRequirements: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case include
        case omit
    }
}

extension StripeContracts2.AccountLinks.Request.Create.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts2.AccountLinks.Request.Create {
    public enum Collect: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case currentlyDue = "currently_due"
        case eventuallyDue = "eventually_due"
    }
}

extension StripeContracts2.AccountLinks.Request.Create {
    @Form(keys: .snake)
    public struct CollectionOptions: Hashable, Sendable, Form.Coded {
        public var fields: StripeContracts2.AccountLinks.Request.Create.CollectionOptions.FieldsValue?
        public var futureRequirements: StripeContracts2.AccountLinks.Request.Create.CollectionOptions.FutureRequirements?

        public init(
            fields: StripeContracts2.AccountLinks.Request.Create.CollectionOptions.FieldsValue? = nil,
            futureRequirements: StripeContracts2.AccountLinks.Request.Create.CollectionOptions.FutureRequirements? = nil
        ) {
            self.fields = fields
            self.futureRequirements = futureRequirements
        }
    }
}

extension StripeContracts2.AccountLinks.Request.Create {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case accountOnboarding = "account_onboarding"
        case accountUpdate = "account_update"
    }
}
