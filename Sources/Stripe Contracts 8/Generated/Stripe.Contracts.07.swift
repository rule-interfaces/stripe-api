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
public import Stripe_Types_5

extension StripeContracts8.Tax {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            func get(_ query: StripeContracts8.Tax.Settings.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.TaxSettings
            func update(_ headers: StripeContracts8.Tax.Settings.Request.UpdateHeaders, _ request: StripeContracts8.Tax.Settings.Request.Update) async throws(Stripe.Failure) -> Stripe.TaxSettings
        }
    }
}

extension StripeContracts8.Tax.Settings: HTTP.Interface {}

extension StripeContracts8.Tax.Settings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/tax/settings"
        HTTP.Query.form(StripeContracts8.Tax.Settings.Request.GetQuery.self)
    }
}

extension StripeContracts8.Tax.Settings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/tax/settings"
        HTTP.Header.record(StripeContracts8.Tax.Settings.Request.UpdateHeaders.self)
        HTTP.Body.form(StripeContracts8.Tax.Settings.Request.Update.self)
    }
}

extension StripeContracts8.Tax.Settings {
    public enum Request {}
}

extension StripeContracts8.Tax.Settings.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts8.Tax.Settings.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts8.Tax.Settings.Request {
    @Form(keys: .snake)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var defaults: StripeContracts8.Tax.Settings.Request.Update.Defaults?
        public var expand: [String]?
        public var headOffice: StripeContracts8.Tax.Settings.Request.Update.HeadOffice?

        public init(defaults: StripeContracts8.Tax.Settings.Request.Update.Defaults? = nil, expand: [String]? = nil, headOffice: StripeContracts8.Tax.Settings.Request.Update.HeadOffice? = nil) {
            self.defaults = defaults
            self.expand = expand
            self.headOffice = headOffice
        }
    }
}

extension StripeContracts8.Tax.Settings.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts8.Tax.Settings.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts8.Tax.Settings.Request.Update.Defaults.TaxBehavior {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Settings.Request.Update.Defaults {
    public enum TaxBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case exclusive
        case inclusive
        case inferredByCurrency = "inferred_by_currency"
    }
}

extension StripeContracts8.Tax.Settings.Request.Update.HeadOffice {
    @Form(keys: .snake)
    public struct Address: Hashable, Sendable, Form.Coded {
        public var city: String?
        public var country: String?
        public var line1: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?

        public init(city: String? = nil, country: String? = nil, line1: String? = nil, line2: String? = nil, postalCode: String? = nil, state: String? = nil) {
            self.city = city
            self.country = country
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
        }
    }
}

extension StripeContracts8.Tax.Settings.Request.Update {
    @Form(keys: .snake)
    public struct Defaults: Hashable, Sendable, Form.Coded {
        public var taxBehavior: StripeContracts8.Tax.Settings.Request.Update.Defaults.TaxBehavior?
        public var taxCode: String?

        public init(taxBehavior: StripeContracts8.Tax.Settings.Request.Update.Defaults.TaxBehavior? = nil, taxCode: String? = nil) {
            self.taxBehavior = taxBehavior
            self.taxCode = taxCode
        }
    }
}

extension StripeContracts8.Tax.Settings.Request.Update {
    @Form(keys: .snake)
    public struct HeadOffice: Hashable, Sendable, Form.Coded {
        public var address: StripeContracts8.Tax.Settings.Request.Update.HeadOffice.Address

        public init(address: StripeContracts8.Tax.Settings.Request.Update.HeadOffice.Address) {
            self.address = address
        }
    }
}
