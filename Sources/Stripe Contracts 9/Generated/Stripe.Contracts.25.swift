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

extension StripeContracts9.TestHelpers.Treasury {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OutboundTransfers: OutboundTransfers.Interface, Sendable {
        public protocol Interface {
            func update(
                outboundTransfer: String,
                _ headers: StripeContracts9.TestHelpers.Treasury.OutboundTransfers.Request.UpdateHeaders,
                _ request: StripeContracts9.TestHelpers.Treasury.OutboundTransfers.Request.Update
            ) async throws(Stripe.Failure) -> Stripe.TreasuryOutboundTransfer
            func fail(
                outboundTransfer: String,
                _ headers: StripeContracts9.TestHelpers.Treasury.OutboundTransfers.Request.FailHeaders,
                _ request: StripeContracts9.TestHelpers.Treasury.OutboundTransfers.Request.Fail
            ) async throws(Stripe.Failure) -> Stripe.TreasuryOutboundTransfer
            func post(
                outboundTransfer: String,
                _ headers: StripeContracts9.TestHelpers.Treasury.OutboundTransfers.Request.PostHeaders,
                _ request: StripeContracts9.TestHelpers.Treasury.OutboundTransfers.Request.Post
            ) async throws(Stripe.Failure) -> Stripe.TreasuryOutboundTransfer
            func `return`(
                outboundTransfer: String,
                _ headers: StripeContracts9.TestHelpers.Treasury.OutboundTransfers.Request.ReturnHeaders,
                _ request: StripeContracts9.TestHelpers.Treasury.OutboundTransfers.Request.Return
            ) async throws(Stripe.Failure) -> Stripe.TreasuryOutboundTransfer
        }
    }
}

extension StripeContracts9.TestHelpers.Treasury.OutboundTransfers: HTTP.Interface {}

extension StripeContracts9.TestHelpers.Treasury.OutboundTransfers.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/test_helpers/treasury/outbound_transfers"
        \.outboundTransfer
        HTTP.Header.record(StripeContracts9.TestHelpers.Treasury.OutboundTransfers.Request.UpdateHeaders.self)
        HTTP.Body.form(StripeContracts9.TestHelpers.Treasury.OutboundTransfers.Request.Update.self)
    }
}

extension StripeContracts9.TestHelpers.Treasury.OutboundTransfers.Fail: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/test_helpers/treasury/outbound_transfers"
        \.outboundTransfer
        "fail"
        HTTP.Header.record(StripeContracts9.TestHelpers.Treasury.OutboundTransfers.Request.FailHeaders.self)
        HTTP.Body.form(StripeContracts9.TestHelpers.Treasury.OutboundTransfers.Request.Fail.self)
    }
}

extension StripeContracts9.TestHelpers.Treasury.OutboundTransfers.Post: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/test_helpers/treasury/outbound_transfers"
        \.outboundTransfer
        "post"
        HTTP.Header.record(StripeContracts9.TestHelpers.Treasury.OutboundTransfers.Request.PostHeaders.self)
        HTTP.Body.form(StripeContracts9.TestHelpers.Treasury.OutboundTransfers.Request.Post.self)
    }
}

extension StripeContracts9.TestHelpers.Treasury.OutboundTransfers.Return: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/test_helpers/treasury/outbound_transfers"
        \.outboundTransfer
        "return"
        HTTP.Header.record(StripeContracts9.TestHelpers.Treasury.OutboundTransfers.Request.ReturnHeaders.self)
        HTTP.Body.form(StripeContracts9.TestHelpers.Treasury.OutboundTransfers.Request.Return.self)
    }
}

extension StripeContracts9.TestHelpers.Treasury.OutboundTransfers {
    public enum Request {}
}

extension StripeContracts9.TestHelpers.Treasury.OutboundTransfers.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.TestHelpers.Treasury.OutboundTransfers.Request {
    @Form(keys: .snake)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var trackingDetails: StripeContracts9.TestHelpers.Treasury.OutboundTransfers.Request.Update.TrackingDetails
        public var expand: [String]?

        public init(trackingDetails: StripeContracts9.TestHelpers.Treasury.OutboundTransfers.Request.Update.TrackingDetails, expand: [String]? = nil) {
            self.trackingDetails = trackingDetails
            self.expand = expand
        }
    }
}

extension StripeContracts9.TestHelpers.Treasury.OutboundTransfers.Request {
    public struct FailHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.TestHelpers.Treasury.OutboundTransfers.Request {
    @Form(keys: .snake)
    public struct Fail: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts9.TestHelpers.Treasury.OutboundTransfers.Request {
    public struct PostHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.TestHelpers.Treasury.OutboundTransfers.Request {
    @Form(keys: .snake)
    public struct Post: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts9.TestHelpers.Treasury.OutboundTransfers.Request {
    public struct ReturnHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.TestHelpers.Treasury.OutboundTransfers.Request {
    @Form(keys: .snake)
    public struct Return: Hashable, Sendable, Form.Coded {
        public var expand: [String]?
        public var returnedDetails: StripeContracts9.TestHelpers.Treasury.OutboundTransfers.Request.Return.ReturnedDetails?

        public init(expand: [String]? = nil, returnedDetails: StripeContracts9.TestHelpers.Treasury.OutboundTransfers.Request.Return.ReturnedDetails? = nil) {
            self.expand = expand
            self.returnedDetails = returnedDetails
        }
    }
}

extension StripeContracts9.TestHelpers.Treasury.OutboundTransfers.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts9.TestHelpers.Treasury.OutboundTransfers.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.TestHelpers.Treasury.OutboundTransfers.Request.Update.TrackingDetails.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts9.TestHelpers.Treasury.OutboundTransfers.Request.Update.TrackingDetails {
    @Form(keys: .snake)
    public struct Ach: Hashable, Sendable, Form.Coded {
        public var traceId: String

        public init(traceId: String) {
            self.traceId = traceId
        }
    }
}

extension StripeContracts9.TestHelpers.Treasury.OutboundTransfers.Request.Update.TrackingDetails {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ach
        case usDomesticWire = "us_domestic_wire"
    }
}

extension StripeContracts9.TestHelpers.Treasury.OutboundTransfers.Request.Update.TrackingDetails {
    @Form(keys: .snake)
    public struct UsDomesticWire: Hashable, Sendable, Form.Coded {
        public var chips: String?
        public var imad: String?
        public var omad: String?

        public init(chips: String? = nil, imad: String? = nil, omad: String? = nil) {
            self.chips = chips
            self.imad = imad
            self.omad = omad
        }
    }
}

extension StripeContracts9.TestHelpers.Treasury.OutboundTransfers.Request.Update {
    @Form(keys: .snake)
    public struct TrackingDetails: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts9.TestHelpers.Treasury.OutboundTransfers.Request.Update.TrackingDetails.TypeValue
        public var ach: StripeContracts9.TestHelpers.Treasury.OutboundTransfers.Request.Update.TrackingDetails.Ach?
        public var usDomesticWire: StripeContracts9.TestHelpers.Treasury.OutboundTransfers.Request.Update.TrackingDetails.UsDomesticWire?

        public init(
            type: StripeContracts9.TestHelpers.Treasury.OutboundTransfers.Request.Update.TrackingDetails.TypeValue,
            ach: StripeContracts9.TestHelpers.Treasury.OutboundTransfers.Request.Update.TrackingDetails.Ach? = nil,
            usDomesticWire: StripeContracts9.TestHelpers.Treasury.OutboundTransfers.Request.Update.TrackingDetails.UsDomesticWire? = nil
        ) {
            self.type = type
            self.ach = ach
            self.usDomesticWire = usDomesticWire
        }
    }
}

extension StripeContracts9.TestHelpers.Treasury.OutboundTransfers.Request.FailHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts9.TestHelpers.Treasury.OutboundTransfers.Request.FailHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.TestHelpers.Treasury.OutboundTransfers.Request.PostHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts9.TestHelpers.Treasury.OutboundTransfers.Request.PostHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.TestHelpers.Treasury.OutboundTransfers.Request.ReturnHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts9.TestHelpers.Treasury.OutboundTransfers.Request.ReturnHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.TestHelpers.Treasury.OutboundTransfers.Request.Return.ReturnedDetails.Code {
    public var description: String { rawValue }
}

extension StripeContracts9.TestHelpers.Treasury.OutboundTransfers.Request.Return.ReturnedDetails {
    public enum Code: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case accountClosed = "account_closed"
        case accountFrozen = "account_frozen"
        case bankAccountRestricted = "bank_account_restricted"
        case bankOwnershipChanged = "bank_ownership_changed"
        case declined
        case incorrectAccountHolderName = "incorrect_account_holder_name"
        case invalidAccountNumber = "invalid_account_number"
        case invalidCurrency = "invalid_currency"
        case noAccount = "no_account"
        case other
    }
}

extension StripeContracts9.TestHelpers.Treasury.OutboundTransfers.Request.Return {
    @Form(keys: .snake)
    public struct ReturnedDetails: Hashable, Sendable, Form.Coded {
        public var code: StripeContracts9.TestHelpers.Treasury.OutboundTransfers.Request.Return.ReturnedDetails.Code?

        public init(code: StripeContracts9.TestHelpers.Treasury.OutboundTransfers.Request.Return.ReturnedDetails.Code? = nil) {
            self.code = code
        }
    }
}
