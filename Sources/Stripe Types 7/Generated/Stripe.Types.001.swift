public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_4
public import Stripe_Types_6

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Account: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: Stripe.Account.Object
        public var businessProfile: Stripe.AccountBusinessProfile?
        public var businessType: Stripe.Account.BusinessType?
        public var capabilities: Stripe.AccountCapabilities?
        public var chargesEnabled: Bool?
        public var company: Stripe.LegalEntityCompany?
        public var controller: Stripe.AccountUnificationAccountController?
        public var country: String?
        public var created: Int64?
        public var defaultCurrency: String?
        public var detailsSubmitted: Bool?
        public var email: String?
        public var externalAccounts: Stripe.Account.ExternalAccounts?
        public var futureRequirements: Stripe.AccountFutureRequirements?
        public var groups: Stripe.AccountGroupMembership?
        public var individual: Stripe.Person?
        public var metadata: [String: String]?
        public var payoutsEnabled: Bool?
        public var requirements: Stripe.AccountRequirements?
        public var settings: Stripe.AccountSettings?
        public var tosAcceptance: Stripe.AccountTosAcceptance?
        public var type: Stripe.Account.TypeValue?

        @inline(never)
        public init(
            id: String,
            businessProfile: Stripe.AccountBusinessProfile? = nil,
            businessType: Stripe.Account.BusinessType? = nil,
            capabilities: Stripe.AccountCapabilities? = nil,
            chargesEnabled: Bool? = nil,
            company: Stripe.LegalEntityCompany? = nil,
            controller: Stripe.AccountUnificationAccountController? = nil,
            country: String? = nil,
            created: Int64? = nil,
            defaultCurrency: String? = nil,
            detailsSubmitted: Bool? = nil,
            email: String? = nil,
            externalAccounts: Stripe.Account.ExternalAccounts? = nil,
            futureRequirements: Stripe.AccountFutureRequirements? = nil,
            groups: Stripe.AccountGroupMembership? = nil,
            individual: Stripe.Person? = nil,
            metadata: [String: String]? = nil,
            payoutsEnabled: Bool? = nil,
            requirements: Stripe.AccountRequirements? = nil,
            settings: Stripe.AccountSettings? = nil,
            tosAcceptance: Stripe.AccountTosAcceptance? = nil,
            type: Stripe.Account.TypeValue? = nil
        ) {
            self.id = id
            self.businessProfile = businessProfile
            self.businessType = businessType
            self.capabilities = capabilities
            self.chargesEnabled = chargesEnabled
            self.company = company
            self.controller = controller
            self.country = country
            self.created = created
            self.defaultCurrency = defaultCurrency
            self.detailsSubmitted = detailsSubmitted
            self.email = email
            self.externalAccounts = externalAccounts
            self.futureRequirements = futureRequirements
            self.groups = groups
            self.individual = individual
            self.metadata = metadata
            self.payoutsEnabled = payoutsEnabled
            self.requirements = requirements
            self.settings = settings
            self.tosAcceptance = tosAcceptance
            self.type = type
            self.object = .account
        }

        private init(
            id: String,
            object: Stripe.Account.Object,
            businessProfile: Stripe.AccountBusinessProfile?,
            businessType: Stripe.Account.BusinessType?,
            capabilities: Stripe.AccountCapabilities?,
            chargesEnabled: Bool?,
            company: Stripe.LegalEntityCompany?,
            controller: Stripe.AccountUnificationAccountController?,
            country: String?,
            created: Int64?,
            defaultCurrency: String?,
            detailsSubmitted: Bool?,
            email: String?,
            externalAccounts: Stripe.Account.ExternalAccounts?,
            futureRequirements: Stripe.AccountFutureRequirements?,
            groups: Stripe.AccountGroupMembership?,
            individual: Stripe.Person?,
            metadata: [String: String]?,
            payoutsEnabled: Bool?,
            requirements: Stripe.AccountRequirements?,
            settings: Stripe.AccountSettings?,
            tosAcceptance: Stripe.AccountTosAcceptance?,
            type: Stripe.Account.TypeValue?
        ) {
            self.id = id
            self.object = object
            self.businessProfile = businessProfile
            self.businessType = businessType
            self.capabilities = capabilities
            self.chargesEnabled = chargesEnabled
            self.company = company
            self.controller = controller
            self.country = country
            self.created = created
            self.defaultCurrency = defaultCurrency
            self.detailsSubmitted = detailsSubmitted
            self.email = email
            self.externalAccounts = externalAccounts
            self.futureRequirements = futureRequirements
            self.groups = groups
            self.individual = individual
            self.metadata = metadata
            self.payoutsEnabled = payoutsEnabled
            self.requirements = requirements
            self.settings = settings
            self.tosAcceptance = tosAcceptance
            self.type = type
        }
    }
}

extension Stripe.Account.BusinessType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "company": .company
            case "government_entity": .governmentEntity
            case "individual": .individual
            case "non_profit": .nonProfit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .company: "company"
        case .governmentEntity: "government_entity"
        case .individual: "individual"
        case .nonProfit: "non_profit"
        case .other(let value): value
        }
    }
}

extension Stripe.Account.ExternalAccounts.Data {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["object"] == .string("card") { return .card(try Stripe.Card.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("bank_account") { return .bankAccount(try Stripe.BankAccount.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .bankAccount(let value): try Stripe.BankAccount.coder.json(value)
                case .card(let value): try Stripe.Card.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.Account.ExternalAccounts.Object {
    public var description: String { rawValue }
}

extension Stripe.Account.ExternalAccounts {
    public enum Data: Hashable, Sendable, JSON.Coded {
        indirect case bankAccount(Stripe.BankAccount)
        indirect case card(Stripe.Card)
        case other(JSON)
    }
}

extension Stripe.Account.ExternalAccounts {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension Stripe.Account.Object {
    public var description: String { rawValue }
}

extension Stripe.Account.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "custom": .custom
            case "express": .express
            case "none": .none
            case "standard": .standard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .custom: "custom"
        case .express: "express"
        case .none: "none"
        case .standard: "standard"
        case .other(let value): value
        }
    }
}

extension Stripe.Account {
    public enum BusinessType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case company
        case governmentEntity
        case individual
        case nonProfit
        case other(String)
    }
}

extension Stripe.Account {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExternalAccounts: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.Account.ExternalAccounts.Data]
        public var hasMore: Bool
        public let object: Stripe.Account.ExternalAccounts.Object
        public var url: String

        public init(data: [Stripe.Account.ExternalAccounts.Data], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.Account.ExternalAccounts.Data], hasMore: Bool, object: Stripe.Account.ExternalAccounts.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension Stripe.Account {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case account
    }
}

extension Stripe.Account {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case custom
        case express
        case none
        case standard
        case other(String)
    }
}
