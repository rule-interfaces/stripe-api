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
    public struct InboundTransfers: InboundTransfers.Interface, Sendable {
        public protocol Interface {
            func fail(
                id: String,
                _ headers: StripeContracts9.TestHelpers.Treasury.InboundTransfers.Request.FailHeaders,
                _ request: StripeContracts9.TestHelpers.Treasury.InboundTransfers.Request.Fail
            ) async throws(Stripe.Failure) -> Stripe.TreasuryInboundTransfer
            func `return`(
                id: String,
                _ headers: StripeContracts9.TestHelpers.Treasury.InboundTransfers.Request.ReturnHeaders,
                _ request: StripeContracts9.TestHelpers.Treasury.InboundTransfers.Request.Return
            ) async throws(Stripe.Failure) -> Stripe.TreasuryInboundTransfer
            func succeed(
                id: String,
                _ headers: StripeContracts9.TestHelpers.Treasury.InboundTransfers.Request.SucceedHeaders,
                _ request: StripeContracts9.TestHelpers.Treasury.InboundTransfers.Request.Succeed
            ) async throws(Stripe.Failure) -> Stripe.TreasuryInboundTransfer
        }
    }
}

extension StripeContracts9.TestHelpers.Treasury.InboundTransfers: HTTP.Interface {}

extension StripeContracts9.TestHelpers.Treasury.InboundTransfers.Fail: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/test_helpers/treasury/inbound_transfers"
        \.id
        "fail"
        HTTP.Header.record(StripeContracts9.TestHelpers.Treasury.InboundTransfers.Request.FailHeaders.self)
        HTTP.Body.form(StripeContracts9.TestHelpers.Treasury.InboundTransfers.Request.Fail.self)
    }
}

extension StripeContracts9.TestHelpers.Treasury.InboundTransfers.Return: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/test_helpers/treasury/inbound_transfers"
        \.id
        "return"
        HTTP.Header.record(StripeContracts9.TestHelpers.Treasury.InboundTransfers.Request.ReturnHeaders.self)
        HTTP.Body.form(StripeContracts9.TestHelpers.Treasury.InboundTransfers.Request.Return.self)
    }
}

extension StripeContracts9.TestHelpers.Treasury.InboundTransfers.Succeed: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/test_helpers/treasury/inbound_transfers"
        \.id
        "succeed"
        HTTP.Header.record(StripeContracts9.TestHelpers.Treasury.InboundTransfers.Request.SucceedHeaders.self)
        HTTP.Body.form(StripeContracts9.TestHelpers.Treasury.InboundTransfers.Request.Succeed.self)
    }
}

extension StripeContracts9.TestHelpers.Treasury.InboundTransfers {
    public enum Request {}
}

extension StripeContracts9.TestHelpers.Treasury.InboundTransfers.Request {
    public struct FailHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.TestHelpers.Treasury.InboundTransfers.Request {
    @Form(keys: .snake)
    public struct Fail: Hashable, Sendable, Form.Coded {
        public var expand: [String]?
        public var failureDetails: StripeContracts9.TestHelpers.Treasury.InboundTransfers.Request.Fail.FailureDetails?

        public init(expand: [String]? = nil, failureDetails: StripeContracts9.TestHelpers.Treasury.InboundTransfers.Request.Fail.FailureDetails? = nil) {
            self.expand = expand
            self.failureDetails = failureDetails
        }
    }
}

extension StripeContracts9.TestHelpers.Treasury.InboundTransfers.Request {
    public struct ReturnHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.TestHelpers.Treasury.InboundTransfers.Request {
    @Form(keys: .snake)
    public struct Return: Hashable, Sendable, Form.Coded {
        public var expand: [String]?
        public var failureDetails: StripeContracts9.TestHelpers.Treasury.InboundTransfers.Request.Return.FailureDetails?

        public init(expand: [String]? = nil, failureDetails: StripeContracts9.TestHelpers.Treasury.InboundTransfers.Request.Return.FailureDetails? = nil) {
            self.expand = expand
            self.failureDetails = failureDetails
        }
    }
}

extension StripeContracts9.TestHelpers.Treasury.InboundTransfers.Request {
    public struct SucceedHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.TestHelpers.Treasury.InboundTransfers.Request {
    @Form(keys: .snake)
    public struct Succeed: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts9.TestHelpers.Treasury.InboundTransfers.Request.FailHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts9.TestHelpers.Treasury.InboundTransfers.Request.FailHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.TestHelpers.Treasury.InboundTransfers.Request.Fail.FailureDetails.Code {
    public var description: String { rawValue }
}

extension StripeContracts9.TestHelpers.Treasury.InboundTransfers.Request.Fail.FailureDetails.NetworkDetails.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts9.TestHelpers.Treasury.InboundTransfers.Request.Fail.FailureDetails.NetworkDetails {
    @Form(keys: .snake)
    public struct Ach: Hashable, Sendable, Form.Coded {
        public var returnCode: String

        public init(returnCode: String) {
            self.returnCode = returnCode
        }
    }
}

extension StripeContracts9.TestHelpers.Treasury.InboundTransfers.Request.Fail.FailureDetails.NetworkDetails {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ach
    }
}

extension StripeContracts9.TestHelpers.Treasury.InboundTransfers.Request.Fail.FailureDetails {
    public enum Code: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case accountClosed = "account_closed"
        case accountFrozen = "account_frozen"
        case bankAccountRestricted = "bank_account_restricted"
        case bankOwnershipChanged = "bank_ownership_changed"
        case debitNotAuthorized = "debit_not_authorized"
        case incorrectAccountHolderAddress = "incorrect_account_holder_address"
        case incorrectAccountHolderName = "incorrect_account_holder_name"
        case incorrectAccountHolderTaxId = "incorrect_account_holder_tax_id"
        case insufficientFunds = "insufficient_funds"
        case invalidAccountNumber = "invalid_account_number"
        case invalidCurrency = "invalid_currency"
        case noAccount = "no_account"
        case other
    }
}

extension StripeContracts9.TestHelpers.Treasury.InboundTransfers.Request.Fail.FailureDetails {
    @Form(keys: .snake)
    public struct NetworkDetails: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts9.TestHelpers.Treasury.InboundTransfers.Request.Fail.FailureDetails.NetworkDetails.TypeValue
        public var ach: StripeContracts9.TestHelpers.Treasury.InboundTransfers.Request.Fail.FailureDetails.NetworkDetails.Ach?

        public init(ach: StripeContracts9.TestHelpers.Treasury.InboundTransfers.Request.Fail.FailureDetails.NetworkDetails.Ach? = nil) {
            self.ach = ach
            self.type = .ach
        }

        private init(
            type: StripeContracts9.TestHelpers.Treasury.InboundTransfers.Request.Fail.FailureDetails.NetworkDetails.TypeValue,
            ach: StripeContracts9.TestHelpers.Treasury.InboundTransfers.Request.Fail.FailureDetails.NetworkDetails.Ach?
        ) {
            self.type = type
            self.ach = ach
        }
    }
}

extension StripeContracts9.TestHelpers.Treasury.InboundTransfers.Request.Fail {
    @Form(keys: .snake)
    public struct FailureDetails: Hashable, Sendable, Form.Coded {
        public var code: StripeContracts9.TestHelpers.Treasury.InboundTransfers.Request.Fail.FailureDetails.Code?
        public var networkDetails: StripeContracts9.TestHelpers.Treasury.InboundTransfers.Request.Fail.FailureDetails.NetworkDetails?

        public init(
            code: StripeContracts9.TestHelpers.Treasury.InboundTransfers.Request.Fail.FailureDetails.Code? = nil,
            networkDetails: StripeContracts9.TestHelpers.Treasury.InboundTransfers.Request.Fail.FailureDetails.NetworkDetails? = nil
        ) {
            self.code = code
            self.networkDetails = networkDetails
        }
    }
}

extension StripeContracts9.TestHelpers.Treasury.InboundTransfers.Request.ReturnHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts9.TestHelpers.Treasury.InboundTransfers.Request.ReturnHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.TestHelpers.Treasury.InboundTransfers.Request.Return.FailureDetails.Code {
    public var description: String { rawValue }
}

extension StripeContracts9.TestHelpers.Treasury.InboundTransfers.Request.Return.FailureDetails.NetworkDetails.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts9.TestHelpers.Treasury.InboundTransfers.Request.Return.FailureDetails.NetworkDetails {
    @Form(keys: .snake)
    public struct Ach: Hashable, Sendable, Form.Coded {
        public var returnCode: String

        public init(returnCode: String) {
            self.returnCode = returnCode
        }
    }
}

extension StripeContracts9.TestHelpers.Treasury.InboundTransfers.Request.Return.FailureDetails.NetworkDetails {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ach
    }
}

extension StripeContracts9.TestHelpers.Treasury.InboundTransfers.Request.Return.FailureDetails {
    public enum Code: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case accountClosed = "account_closed"
        case accountFrozen = "account_frozen"
        case bankAccountRestricted = "bank_account_restricted"
        case bankOwnershipChanged = "bank_ownership_changed"
        case debitNotAuthorized = "debit_not_authorized"
        case incorrectAccountHolderAddress = "incorrect_account_holder_address"
        case incorrectAccountHolderName = "incorrect_account_holder_name"
        case incorrectAccountHolderTaxId = "incorrect_account_holder_tax_id"
        case insufficientFunds = "insufficient_funds"
        case invalidAccountNumber = "invalid_account_number"
        case invalidCurrency = "invalid_currency"
        case noAccount = "no_account"
        case other
    }
}

extension StripeContracts9.TestHelpers.Treasury.InboundTransfers.Request.Return.FailureDetails {
    @Form(keys: .snake)
    public struct NetworkDetails: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts9.TestHelpers.Treasury.InboundTransfers.Request.Return.FailureDetails.NetworkDetails.TypeValue
        public var ach: StripeContracts9.TestHelpers.Treasury.InboundTransfers.Request.Return.FailureDetails.NetworkDetails.Ach?

        public init(ach: StripeContracts9.TestHelpers.Treasury.InboundTransfers.Request.Return.FailureDetails.NetworkDetails.Ach? = nil) {
            self.ach = ach
            self.type = .ach
        }

        private init(
            type: StripeContracts9.TestHelpers.Treasury.InboundTransfers.Request.Return.FailureDetails.NetworkDetails.TypeValue,
            ach: StripeContracts9.TestHelpers.Treasury.InboundTransfers.Request.Return.FailureDetails.NetworkDetails.Ach?
        ) {
            self.type = type
            self.ach = ach
        }
    }
}

extension StripeContracts9.TestHelpers.Treasury.InboundTransfers.Request.Return {
    @Form(keys: .snake)
    public struct FailureDetails: Hashable, Sendable, Form.Coded {
        public var code: StripeContracts9.TestHelpers.Treasury.InboundTransfers.Request.Return.FailureDetails.Code?
        public var networkDetails: StripeContracts9.TestHelpers.Treasury.InboundTransfers.Request.Return.FailureDetails.NetworkDetails?

        public init(
            code: StripeContracts9.TestHelpers.Treasury.InboundTransfers.Request.Return.FailureDetails.Code? = nil,
            networkDetails: StripeContracts9.TestHelpers.Treasury.InboundTransfers.Request.Return.FailureDetails.NetworkDetails? = nil
        ) {
            self.code = code
            self.networkDetails = networkDetails
        }
    }
}

extension StripeContracts9.TestHelpers.Treasury.InboundTransfers.Request.SucceedHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts9.TestHelpers.Treasury.InboundTransfers.Request.SucceedHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
