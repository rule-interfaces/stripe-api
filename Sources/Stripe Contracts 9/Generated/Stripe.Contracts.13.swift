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

extension StripeContracts9.TestHelpers.Issuing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PersonalizationDesigns: PersonalizationDesigns.Interface, Sendable {
        public protocol Interface {
            func activate(
                personalizationDesign: String,
                _ headers: StripeContracts9.TestHelpers.Issuing.PersonalizationDesigns.Request.ActivateHeaders,
                _ request: StripeContracts9.TestHelpers.Issuing.PersonalizationDesigns.Request.Activate
            ) async throws(Stripe.Failure) -> Stripe.IssuingPersonalizationDesign
            func deactivate(
                personalizationDesign: String,
                _ headers: StripeContracts9.TestHelpers.Issuing.PersonalizationDesigns.Request.DeactivateHeaders,
                _ request: StripeContracts9.TestHelpers.Issuing.PersonalizationDesigns.Request.Deactivate
            ) async throws(Stripe.Failure) -> Stripe.IssuingPersonalizationDesign
            func reject(
                personalizationDesign: String,
                _ headers: StripeContracts9.TestHelpers.Issuing.PersonalizationDesigns.Request.RejectHeaders,
                _ request: StripeContracts9.TestHelpers.Issuing.PersonalizationDesigns.Request.Reject
            ) async throws(Stripe.Failure) -> Stripe.IssuingPersonalizationDesign
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.PersonalizationDesigns: HTTP.Interface {}

extension StripeContracts9.TestHelpers.Issuing.PersonalizationDesigns.Activate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/test_helpers/issuing/personalization_designs"
        \.personalizationDesign
        "activate"
        HTTP.Header.record(StripeContracts9.TestHelpers.Issuing.PersonalizationDesigns.Request.ActivateHeaders.self)
        HTTP.Body.form(StripeContracts9.TestHelpers.Issuing.PersonalizationDesigns.Request.Activate.self)
    }
}

extension StripeContracts9.TestHelpers.Issuing.PersonalizationDesigns.Deactivate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/test_helpers/issuing/personalization_designs"
        \.personalizationDesign
        "deactivate"
        HTTP.Header.record(StripeContracts9.TestHelpers.Issuing.PersonalizationDesigns.Request.DeactivateHeaders.self)
        HTTP.Body.form(StripeContracts9.TestHelpers.Issuing.PersonalizationDesigns.Request.Deactivate.self)
    }
}

extension StripeContracts9.TestHelpers.Issuing.PersonalizationDesigns.Reject: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/test_helpers/issuing/personalization_designs"
        \.personalizationDesign
        "reject"
        HTTP.Header.record(StripeContracts9.TestHelpers.Issuing.PersonalizationDesigns.Request.RejectHeaders.self)
        HTTP.Body.form(StripeContracts9.TestHelpers.Issuing.PersonalizationDesigns.Request.Reject.self)
    }
}

extension StripeContracts9.TestHelpers.Issuing.PersonalizationDesigns {
    public enum Request {}
}

extension StripeContracts9.TestHelpers.Issuing.PersonalizationDesigns.Request {
    public struct ActivateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.PersonalizationDesigns.Request {
    @Form(keys: .snake)
    public struct Activate: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.PersonalizationDesigns.Request {
    public struct DeactivateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.PersonalizationDesigns.Request {
    @Form(keys: .snake)
    public struct Deactivate: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.PersonalizationDesigns.Request {
    public struct RejectHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.PersonalizationDesigns.Request {
    @Form(keys: .snake)
    public struct Reject: Hashable, Sendable, Form.Coded {
        public var rejectionReasons: StripeContracts9.TestHelpers.Issuing.PersonalizationDesigns.Request.Reject.RejectionReasons
        public var expand: [String]?

        public init(rejectionReasons: StripeContracts9.TestHelpers.Issuing.PersonalizationDesigns.Request.Reject.RejectionReasons, expand: [String]? = nil) {
            self.rejectionReasons = rejectionReasons
            self.expand = expand
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.PersonalizationDesigns.Request.ActivateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts9.TestHelpers.Issuing.PersonalizationDesigns.Request.ActivateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.PersonalizationDesigns.Request.DeactivateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts9.TestHelpers.Issuing.PersonalizationDesigns.Request.DeactivateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.PersonalizationDesigns.Request.RejectHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts9.TestHelpers.Issuing.PersonalizationDesigns.Request.RejectHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.PersonalizationDesigns.Request.Reject.RejectionReasons.CardLogo {
    public var description: String { rawValue }
}

extension StripeContracts9.TestHelpers.Issuing.PersonalizationDesigns.Request.Reject.RejectionReasons.CarrierText {
    public var description: String { rawValue }
}

extension StripeContracts9.TestHelpers.Issuing.PersonalizationDesigns.Request.Reject.RejectionReasons {
    public enum CardLogo: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case geographicLocation = "geographic_location"
        case inappropriate
        case networkName = "network_name"
        case nonBinaryImage = "non_binary_image"
        case nonFiatCurrency = "non_fiat_currency"
        case other
        case otherEntity = "other_entity"
        case promotionalMaterial = "promotional_material"
    }
}

extension StripeContracts9.TestHelpers.Issuing.PersonalizationDesigns.Request.Reject.RejectionReasons {
    public enum CarrierText: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case geographicLocation = "geographic_location"
        case inappropriate
        case networkName = "network_name"
        case nonFiatCurrency = "non_fiat_currency"
        case other
        case otherEntity = "other_entity"
        case promotionalMaterial = "promotional_material"
    }
}

extension StripeContracts9.TestHelpers.Issuing.PersonalizationDesigns.Request.Reject {
    @Form(keys: .snake)
    public struct RejectionReasons: Hashable, Sendable, Form.Coded {
        public var cardLogo: [StripeContracts9.TestHelpers.Issuing.PersonalizationDesigns.Request.Reject.RejectionReasons.CardLogo]?
        public var carrierText: [StripeContracts9.TestHelpers.Issuing.PersonalizationDesigns.Request.Reject.RejectionReasons.CarrierText]?

        public init(
            cardLogo: [StripeContracts9.TestHelpers.Issuing.PersonalizationDesigns.Request.Reject.RejectionReasons.CardLogo]? = nil,
            carrierText: [StripeContracts9.TestHelpers.Issuing.PersonalizationDesigns.Request.Reject.RejectionReasons.CarrierText]? = nil
        ) {
            self.cardLogo = cardLogo
            self.carrierText = carrierText
        }
    }
}
