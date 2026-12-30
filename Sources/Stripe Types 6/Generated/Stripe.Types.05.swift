public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingPortalConfiguration: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var businessProfile: Stripe.PortalBusinessProfile
        public var created: Int64
        public var features: Stripe.PortalFeatures
        public var id: String
        public var isDefault: Bool
        public var livemode: Bool
        public var loginPage: Stripe.PortalLoginPage
        public let object: Stripe.BillingPortalConfiguration.Object
        public var updated: Int64
        public var application: Stripe.BillingPortalConfiguration.Application?
        public var defaultReturnUrl: String?
        public var metadata: [String: String]?
        public var name: String?

        public init(
            active: Bool,
            businessProfile: Stripe.PortalBusinessProfile,
            created: Int64,
            features: Stripe.PortalFeatures,
            id: String,
            isDefault: Bool,
            livemode: Bool,
            loginPage: Stripe.PortalLoginPage,
            updated: Int64,
            application: Stripe.BillingPortalConfiguration.Application? = nil,
            defaultReturnUrl: String? = nil,
            metadata: [String: String]? = nil,
            name: String? = nil
        ) {
            self.active = active
            self.businessProfile = businessProfile
            self.created = created
            self.features = features
            self.id = id
            self.isDefault = isDefault
            self.livemode = livemode
            self.loginPage = loginPage
            self.updated = updated
            self.application = application
            self.defaultReturnUrl = defaultReturnUrl
            self.metadata = metadata
            self.name = name
            self.object = .billingPortalConfiguration
        }

        private init(
            active: Bool,
            businessProfile: Stripe.PortalBusinessProfile,
            created: Int64,
            features: Stripe.PortalFeatures,
            id: String,
            isDefault: Bool,
            livemode: Bool,
            loginPage: Stripe.PortalLoginPage,
            object: Stripe.BillingPortalConfiguration.Object,
            updated: Int64,
            application: Stripe.BillingPortalConfiguration.Application?,
            defaultReturnUrl: String?,
            metadata: [String: String]?,
            name: String?
        ) {
            self.active = active
            self.businessProfile = businessProfile
            self.created = created
            self.features = features
            self.id = id
            self.isDefault = isDefault
            self.livemode = livemode
            self.loginPage = loginPage
            self.object = object
            self.updated = updated
            self.application = application
            self.defaultReturnUrl = defaultReturnUrl
            self.metadata = metadata
            self.name = name
        }
    }
}

extension Stripe.BillingPortalConfiguration.Application {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["deleted"] == .bool(true) && json["object"] == .string("application") { return .deletedApplication(try Stripe.DeletedApplication.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("application") { return .application(try Stripe.Application.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .application(let value): try Stripe.Application.coder.json(value)
                case .deletedApplication(let value): try Stripe.DeletedApplication.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.BillingPortalConfiguration.Object {
    public var description: String { rawValue }
}

extension Stripe.BillingPortalConfiguration {
    public enum Application: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case application(Stripe.Application)
        indirect case deletedApplication(Stripe.DeletedApplication)
        case other(JSON)
    }
}

extension Stripe.BillingPortalConfiguration {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case billingPortalConfiguration = "billing_portal.configuration"
    }
}
