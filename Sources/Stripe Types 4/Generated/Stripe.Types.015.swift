public import Coder
import Form_IETF_RFC_3339
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2CoreAccountLink: Hashable, Sendable, JSON.Coded {
        public var account: String
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var livemode: Bool
        public let object: Stripe.V2CoreAccountLink.Object
        public var url: String
        public var useCase: Stripe.V2CoreAccountLink.UseCase

        public init(
            account: String,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            livemode: Bool,
            url: String,
            useCase: Stripe.V2CoreAccountLink.UseCase
        ) {
            self.account = account
            self.created = created
            self.expiresAt = expiresAt
            self.livemode = livemode
            self.url = url
            self.useCase = useCase
            self.object = .v2CoreAccountLink
        }

        private init(
            account: String,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            livemode: Bool,
            object: Stripe.V2CoreAccountLink.Object,
            url: String,
            useCase: Stripe.V2CoreAccountLink.UseCase
        ) {
            self.account = account
            self.created = created
            self.expiresAt = expiresAt
            self.livemode = livemode
            self.object = object
            self.url = url
            self.useCase = useCase
        }
    }
}

extension Stripe.V2CoreAccountLink.Object {
    public var description: String { rawValue }
}

extension Stripe.V2CoreAccountLink.UseCase.AccountOnboarding.CollectionOptions.Fields {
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

extension Stripe.V2CoreAccountLink.UseCase.AccountOnboarding.CollectionOptions.FutureRequirements {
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

extension Stripe.V2CoreAccountLink.UseCase.AccountOnboarding.CollectionOptions {
    public enum Fields: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case currentlyDue
        case eventuallyDue
        case other(String)
    }
}

extension Stripe.V2CoreAccountLink.UseCase.AccountOnboarding.CollectionOptions {
    public enum FutureRequirements: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case include
        case omit
        case other(String)
    }
}

extension Stripe.V2CoreAccountLink.UseCase.AccountOnboarding {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CollectionOptions: Hashable, Sendable, JSON.Coded {
        public var fields: Stripe.V2CoreAccountLink.UseCase.AccountOnboarding.CollectionOptions.Fields?
        public var futureRequirements: Stripe.V2CoreAccountLink.UseCase.AccountOnboarding.CollectionOptions.FutureRequirements?

        public init(
            fields: Stripe.V2CoreAccountLink.UseCase.AccountOnboarding.CollectionOptions.Fields? = nil,
            futureRequirements: Stripe.V2CoreAccountLink.UseCase.AccountOnboarding.CollectionOptions.FutureRequirements? = nil
        ) {
            self.fields = fields
            self.futureRequirements = futureRequirements
        }
    }
}

extension Stripe.V2CoreAccountLink.UseCase.AccountUpdate.CollectionOptions.Fields {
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

extension Stripe.V2CoreAccountLink.UseCase.AccountUpdate.CollectionOptions.FutureRequirements {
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

extension Stripe.V2CoreAccountLink.UseCase.AccountUpdate.CollectionOptions {
    public enum Fields: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case currentlyDue
        case eventuallyDue
        case other(String)
    }
}

extension Stripe.V2CoreAccountLink.UseCase.AccountUpdate.CollectionOptions {
    public enum FutureRequirements: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case include
        case omit
        case other(String)
    }
}

extension Stripe.V2CoreAccountLink.UseCase.AccountUpdate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CollectionOptions: Hashable, Sendable, JSON.Coded {
        public var fields: Stripe.V2CoreAccountLink.UseCase.AccountUpdate.CollectionOptions.Fields?
        public var futureRequirements: Stripe.V2CoreAccountLink.UseCase.AccountUpdate.CollectionOptions.FutureRequirements?

        public init(
            fields: Stripe.V2CoreAccountLink.UseCase.AccountUpdate.CollectionOptions.Fields? = nil,
            futureRequirements: Stripe.V2CoreAccountLink.UseCase.AccountUpdate.CollectionOptions.FutureRequirements? = nil
        ) {
            self.fields = fields
            self.futureRequirements = futureRequirements
        }
    }
}

extension Stripe.V2CoreAccountLink.UseCase.TypeValue {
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

extension Stripe.V2CoreAccountLink.UseCase {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountDashboard: Hashable, Sendable, JSON.Coded {
        public var refreshUrl: String

        public init(refreshUrl: String) {
            self.refreshUrl = refreshUrl
        }
    }
}

extension Stripe.V2CoreAccountLink.UseCase {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountOnboarding: Hashable, Sendable, JSON.Coded {
        public var refreshUrl: String
        public var collectionOptions: Stripe.V2CoreAccountLink.UseCase.AccountOnboarding.CollectionOptions?
        public var returnUrl: String?

        public init(refreshUrl: String, collectionOptions: Stripe.V2CoreAccountLink.UseCase.AccountOnboarding.CollectionOptions? = nil, returnUrl: String? = nil) {
            self.refreshUrl = refreshUrl
            self.collectionOptions = collectionOptions
            self.returnUrl = returnUrl
        }
    }
}

extension Stripe.V2CoreAccountLink.UseCase {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountUpdate: Hashable, Sendable, JSON.Coded {
        public var refreshUrl: String
        public var collectionOptions: Stripe.V2CoreAccountLink.UseCase.AccountUpdate.CollectionOptions?
        public var returnUrl: String?

        public init(refreshUrl: String, collectionOptions: Stripe.V2CoreAccountLink.UseCase.AccountUpdate.CollectionOptions? = nil, returnUrl: String? = nil) {
            self.refreshUrl = refreshUrl
            self.collectionOptions = collectionOptions
            self.returnUrl = returnUrl
        }
    }
}

extension Stripe.V2CoreAccountLink.UseCase {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accountDashboard
        case accountOnboarding
        case accountUpdate
        case other(String)
    }
}

extension Stripe.V2CoreAccountLink {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case v2CoreAccountLink = "v2.core.account_link"
    }
}

extension Stripe.V2CoreAccountLink {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UseCase: Hashable, Sendable, JSON.Coded {
        public var type: Stripe.V2CoreAccountLink.UseCase.TypeValue
        public var accountDashboard: Stripe.V2CoreAccountLink.UseCase.AccountDashboard?
        public var accountOnboarding: Stripe.V2CoreAccountLink.UseCase.AccountOnboarding?
        public var accountUpdate: Stripe.V2CoreAccountLink.UseCase.AccountUpdate?

        public init(
            type: Stripe.V2CoreAccountLink.UseCase.TypeValue,
            accountDashboard: Stripe.V2CoreAccountLink.UseCase.AccountDashboard? = nil,
            accountOnboarding: Stripe.V2CoreAccountLink.UseCase.AccountOnboarding? = nil,
            accountUpdate: Stripe.V2CoreAccountLink.UseCase.AccountUpdate? = nil
        ) {
            self.type = type
            self.accountDashboard = accountDashboard
            self.accountOnboarding = accountOnboarding
            self.accountUpdate = accountUpdate
        }
    }
}
