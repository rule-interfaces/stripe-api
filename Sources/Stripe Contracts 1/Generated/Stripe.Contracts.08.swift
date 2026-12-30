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

extension StripeContracts1.V2.Core {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AccountLinks: AccountLinks.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: StripeContracts1.V2.Core.AccountLinks.Request.CreateHeaders,
                _ request: StripeContracts1.V2.Core.AccountLinks.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.V2CoreAccountLink
        }
    }
}

extension StripeContracts1.V2.Core.AccountLinks: HTTP.Interface {}

extension StripeContracts1.V2.Core.AccountLinks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/core/account_links"
        HTTP.Header.record(StripeContracts1.V2.Core.AccountLinks.Request.CreateHeaders.self)
        HTTP.Body.json(StripeContracts1.V2.Core.AccountLinks.Request.Create.self)
    }
}

extension StripeContracts1.V2.Core.AccountLinks {
    public enum Request {}
}

extension StripeContracts1.V2.Core.AccountLinks.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.Core.AccountLinks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var account: String
        public var useCase: StripeContracts1.V2.Core.AccountLinks.Request.Create.UseCase

        public init(account: String, useCase: StripeContracts1.V2.Core.AccountLinks.Request.Create.UseCase) {
            self.account = account
            self.useCase = useCase
        }
    }
}

extension StripeContracts1.V2.Core.AccountLinks.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts1.V2.Core.AccountLinks.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.Core.AccountLinks.Request.Create.UseCase.AccountOnboarding.CollectionOptions.Fields {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "currently_due": .currentlyDue
            case "eventually_due": .eventuallyDue
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .currentlyDue: "currently_due"
        case .eventuallyDue: "eventually_due"
        case .other(let value): value
        }
    }
}

extension StripeContracts1.V2.Core.AccountLinks.Request.Create.UseCase.AccountOnboarding.CollectionOptions.FutureRequirements {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "include": .include
            case "omit": .omit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .include: "include"
        case .omit: "omit"
        case .other(let value): value
        }
    }
}

extension StripeContracts1.V2.Core.AccountLinks.Request.Create.UseCase.AccountOnboarding.CollectionOptions {
    public enum Fields: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case currentlyDue
        case eventuallyDue
        case other(String)
    }
}

extension StripeContracts1.V2.Core.AccountLinks.Request.Create.UseCase.AccountOnboarding.CollectionOptions {
    public enum FutureRequirements: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case include
        case omit
        case other(String)
    }
}

extension StripeContracts1.V2.Core.AccountLinks.Request.Create.UseCase.AccountOnboarding {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CollectionOptions: Hashable, Sendable, JSON.Coded {
        public var fields: StripeContracts1.V2.Core.AccountLinks.Request.Create.UseCase.AccountOnboarding.CollectionOptions.Fields?
        public var futureRequirements: StripeContracts1.V2.Core.AccountLinks.Request.Create.UseCase.AccountOnboarding.CollectionOptions.FutureRequirements?

        public init(
            fields: StripeContracts1.V2.Core.AccountLinks.Request.Create.UseCase.AccountOnboarding.CollectionOptions.Fields? = nil,
            futureRequirements: StripeContracts1.V2.Core.AccountLinks.Request.Create.UseCase.AccountOnboarding.CollectionOptions.FutureRequirements? = nil
        ) {
            self.fields = fields
            self.futureRequirements = futureRequirements
        }
    }
}

extension StripeContracts1.V2.Core.AccountLinks.Request.Create.UseCase.AccountUpdate.CollectionOptions.Fields {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "currently_due": .currentlyDue
            case "eventually_due": .eventuallyDue
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .currentlyDue: "currently_due"
        case .eventuallyDue: "eventually_due"
        case .other(let value): value
        }
    }
}

extension StripeContracts1.V2.Core.AccountLinks.Request.Create.UseCase.AccountUpdate.CollectionOptions.FutureRequirements {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "include": .include
            case "omit": .omit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .include: "include"
        case .omit: "omit"
        case .other(let value): value
        }
    }
}

extension StripeContracts1.V2.Core.AccountLinks.Request.Create.UseCase.AccountUpdate.CollectionOptions {
    public enum Fields: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case currentlyDue
        case eventuallyDue
        case other(String)
    }
}

extension StripeContracts1.V2.Core.AccountLinks.Request.Create.UseCase.AccountUpdate.CollectionOptions {
    public enum FutureRequirements: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case include
        case omit
        case other(String)
    }
}

extension StripeContracts1.V2.Core.AccountLinks.Request.Create.UseCase.AccountUpdate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CollectionOptions: Hashable, Sendable, JSON.Coded {
        public var fields: StripeContracts1.V2.Core.AccountLinks.Request.Create.UseCase.AccountUpdate.CollectionOptions.Fields?
        public var futureRequirements: StripeContracts1.V2.Core.AccountLinks.Request.Create.UseCase.AccountUpdate.CollectionOptions.FutureRequirements?

        public init(
            fields: StripeContracts1.V2.Core.AccountLinks.Request.Create.UseCase.AccountUpdate.CollectionOptions.Fields? = nil,
            futureRequirements: StripeContracts1.V2.Core.AccountLinks.Request.Create.UseCase.AccountUpdate.CollectionOptions.FutureRequirements? = nil
        ) {
            self.fields = fields
            self.futureRequirements = futureRequirements
        }
    }
}

extension StripeContracts1.V2.Core.AccountLinks.Request.Create.UseCase.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "account_dashboard": .accountDashboard
            case "account_onboarding": .accountOnboarding
            case "account_update": .accountUpdate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accountDashboard: "account_dashboard"
        case .accountOnboarding: "account_onboarding"
        case .accountUpdate: "account_update"
        case .other(let value): value
        }
    }
}

extension StripeContracts1.V2.Core.AccountLinks.Request.Create.UseCase {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountDashboard: Hashable, Sendable, JSON.Coded {
        public var refreshUrl: String

        public init(refreshUrl: String) {
            self.refreshUrl = refreshUrl
        }
    }
}

extension StripeContracts1.V2.Core.AccountLinks.Request.Create.UseCase {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountOnboarding: Hashable, Sendable, JSON.Coded {
        public var refreshUrl: String
        public var collectionOptions: StripeContracts1.V2.Core.AccountLinks.Request.Create.UseCase.AccountOnboarding.CollectionOptions?
        public var returnUrl: String?

        public init(refreshUrl: String, collectionOptions: StripeContracts1.V2.Core.AccountLinks.Request.Create.UseCase.AccountOnboarding.CollectionOptions? = nil, returnUrl: String? = nil) {
            self.refreshUrl = refreshUrl
            self.collectionOptions = collectionOptions
            self.returnUrl = returnUrl
        }
    }
}

extension StripeContracts1.V2.Core.AccountLinks.Request.Create.UseCase {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountUpdate: Hashable, Sendable, JSON.Coded {
        public var refreshUrl: String
        public var collectionOptions: StripeContracts1.V2.Core.AccountLinks.Request.Create.UseCase.AccountUpdate.CollectionOptions?
        public var returnUrl: String?

        public init(refreshUrl: String, collectionOptions: StripeContracts1.V2.Core.AccountLinks.Request.Create.UseCase.AccountUpdate.CollectionOptions? = nil, returnUrl: String? = nil) {
            self.refreshUrl = refreshUrl
            self.collectionOptions = collectionOptions
            self.returnUrl = returnUrl
        }
    }
}

extension StripeContracts1.V2.Core.AccountLinks.Request.Create.UseCase {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accountDashboard
        case accountOnboarding
        case accountUpdate
        case other(String)
    }
}

extension StripeContracts1.V2.Core.AccountLinks.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UseCase: Hashable, Sendable, JSON.Coded {
        public var type: StripeContracts1.V2.Core.AccountLinks.Request.Create.UseCase.TypeValue
        public var accountDashboard: StripeContracts1.V2.Core.AccountLinks.Request.Create.UseCase.AccountDashboard?
        public var accountOnboarding: StripeContracts1.V2.Core.AccountLinks.Request.Create.UseCase.AccountOnboarding?
        public var accountUpdate: StripeContracts1.V2.Core.AccountLinks.Request.Create.UseCase.AccountUpdate?

        public init(
            type: StripeContracts1.V2.Core.AccountLinks.Request.Create.UseCase.TypeValue,
            accountDashboard: StripeContracts1.V2.Core.AccountLinks.Request.Create.UseCase.AccountDashboard? = nil,
            accountOnboarding: StripeContracts1.V2.Core.AccountLinks.Request.Create.UseCase.AccountOnboarding? = nil,
            accountUpdate: StripeContracts1.V2.Core.AccountLinks.Request.Create.UseCase.AccountUpdate? = nil
        ) {
            self.type = type
            self.accountDashboard = accountDashboard
            self.accountOnboarding = accountOnboarding
            self.accountUpdate = accountUpdate
        }
    }
}
