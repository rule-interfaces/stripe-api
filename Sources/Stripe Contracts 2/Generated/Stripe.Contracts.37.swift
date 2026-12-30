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

extension StripeContracts2.V2.TestHelpers.MoneyManagement {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RecipientVerifications: RecipientVerifications.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: StripeContracts2.V2.TestHelpers.MoneyManagement.RecipientVerifications.Request.CreateHeaders,
                _ request: StripeContracts2.V2.TestHelpers.MoneyManagement.RecipientVerifications.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.V2MoneyManagementRecipientVerification
        }
    }
}

extension StripeContracts2.V2.TestHelpers.MoneyManagement.RecipientVerifications: HTTP.Interface {}

extension StripeContracts2.V2.TestHelpers.MoneyManagement.RecipientVerifications.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/test_helpers/money_management/recipient_verifications"
        HTTP.Header.record(StripeContracts2.V2.TestHelpers.MoneyManagement.RecipientVerifications.Request.CreateHeaders.self)
        HTTP.Body.json(StripeContracts2.V2.TestHelpers.MoneyManagement.RecipientVerifications.Request.Create.self)
    }
}

extension StripeContracts2.V2.TestHelpers.MoneyManagement.RecipientVerifications {
    public enum Request {}
}

extension StripeContracts2.V2.TestHelpers.MoneyManagement.RecipientVerifications.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts2.V2.TestHelpers.MoneyManagement.RecipientVerifications.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var matchResult: StripeContracts2.V2.TestHelpers.MoneyManagement.RecipientVerifications.Request.Create.MatchResult
        public var payoutMethod: String
        public var recipient: String?

        public init(matchResult: StripeContracts2.V2.TestHelpers.MoneyManagement.RecipientVerifications.Request.Create.MatchResult, payoutMethod: String, recipient: String? = nil) {
            self.matchResult = matchResult
            self.payoutMethod = payoutMethod
            self.recipient = recipient
        }
    }
}

extension StripeContracts2.V2.TestHelpers.MoneyManagement.RecipientVerifications.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts2.V2.TestHelpers.MoneyManagement.RecipientVerifications.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts2.V2.TestHelpers.MoneyManagement.RecipientVerifications.Request.Create.MatchResult {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "close_match": .closeMatch
            case "match": .match
            case "no_match": .noMatch
            case "unavailable": .unavailable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .closeMatch: "close_match"
        case .match: "match"
        case .noMatch: "no_match"
        case .unavailable: "unavailable"
        case .other(let value): value
        }
    }
}

extension StripeContracts2.V2.TestHelpers.MoneyManagement.RecipientVerifications.Request.Create {
    public enum MatchResult: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case closeMatch
        case match
        case noMatch
        case unavailable
        case other(String)
    }
}
