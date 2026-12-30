public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingPortalSession: Hashable, Sendable, JSON.Coded {
        public var configuration: Stripe.Expandable<Stripe.BillingPortalConfiguration>
        public var created: Int64
        public var customer: String
        public var id: String
        public var livemode: Bool
        public let object: Stripe.BillingPortalSession.Object
        public var url: String
        public var afterExpiration: Stripe.PortalAfterExpiration?
        public var customerAccount: String?
        public var flow: Stripe.PortalFlowsFlow?
        public var locale: Stripe.BillingPortalSession.Locale?
        public var onBehalfOf: String?
        public var returnUrl: String?

        public init(
            configuration: Stripe.Expandable<Stripe.BillingPortalConfiguration>,
            created: Int64,
            customer: String,
            id: String,
            livemode: Bool,
            url: String,
            afterExpiration: Stripe.PortalAfterExpiration? = nil,
            customerAccount: String? = nil,
            flow: Stripe.PortalFlowsFlow? = nil,
            locale: Stripe.BillingPortalSession.Locale? = nil,
            onBehalfOf: String? = nil,
            returnUrl: String? = nil
        ) {
            self.configuration = configuration
            self.created = created
            self.customer = customer
            self.id = id
            self.livemode = livemode
            self.url = url
            self.afterExpiration = afterExpiration
            self.customerAccount = customerAccount
            self.flow = flow
            self.locale = locale
            self.onBehalfOf = onBehalfOf
            self.returnUrl = returnUrl
            self.object = .billingPortalSession
        }

        private init(
            configuration: Stripe.Expandable<Stripe.BillingPortalConfiguration>,
            created: Int64,
            customer: String,
            id: String,
            livemode: Bool,
            object: Stripe.BillingPortalSession.Object,
            url: String,
            afterExpiration: Stripe.PortalAfterExpiration?,
            customerAccount: String?,
            flow: Stripe.PortalFlowsFlow?,
            locale: Stripe.BillingPortalSession.Locale?,
            onBehalfOf: String?,
            returnUrl: String?
        ) {
            self.configuration = configuration
            self.created = created
            self.customer = customer
            self.id = id
            self.livemode = livemode
            self.object = object
            self.url = url
            self.afterExpiration = afterExpiration
            self.customerAccount = customerAccount
            self.flow = flow
            self.locale = locale
            self.onBehalfOf = onBehalfOf
            self.returnUrl = returnUrl
        }
    }
}

extension Stripe.BillingPortalSession.Locale {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "bg": .bg
            case "cs": .cs
            case "da": .da
            case "de": .de
            case "el": .el
            case "en": .en
            case "en-AU": .enAu
            case "en-CA": .enCa
            case "en-GB": .enGb
            case "en-IE": .enIe
            case "en-IN": .enIn
            case "en-NZ": .enNz
            case "en-SG": .enSg
            case "es": .es
            case "es-419": .es419
            case "et": .et
            case "fi": .fi
            case "fil": .fil
            case "fr": .fr
            case "fr-CA": .frCa
            case "hr": .hr
            case "hu": .hu
            case "id": .id
            case "it": .it
            case "ja": .ja
            case "ko": .ko
            case "lt": .lt
            case "lv": .lv
            case "ms": .ms
            case "mt": .mt
            case "nb": .nb
            case "nl": .nl
            case "pl": .pl
            case "pt": .pt
            case "pt-BR": .ptBr
            case "ro": .ro
            case "ru": .ru
            case "sk": .sk
            case "sl": .sl
            case "sv": .sv
            case "th": .th
            case "tr": .tr
            case "vi": .vi
            case "zh": .zh
            case "zh-HK": .zhHk
            case "zh-TW": .zhTw
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .bg: "bg"
        case .cs: "cs"
        case .da: "da"
        case .de: "de"
        case .el: "el"
        case .en: "en"
        case .enAu: "en-AU"
        case .enCa: "en-CA"
        case .enGb: "en-GB"
        case .enIe: "en-IE"
        case .enIn: "en-IN"
        case .enNz: "en-NZ"
        case .enSg: "en-SG"
        case .es: "es"
        case .es419: "es-419"
        case .et: "et"
        case .fi: "fi"
        case .fil: "fil"
        case .fr: "fr"
        case .frCa: "fr-CA"
        case .hr: "hr"
        case .hu: "hu"
        case .id: "id"
        case .it: "it"
        case .ja: "ja"
        case .ko: "ko"
        case .lt: "lt"
        case .lv: "lv"
        case .ms: "ms"
        case .mt: "mt"
        case .nb: "nb"
        case .nl: "nl"
        case .pl: "pl"
        case .pt: "pt"
        case .ptBr: "pt-BR"
        case .ro: "ro"
        case .ru: "ru"
        case .sk: "sk"
        case .sl: "sl"
        case .sv: "sv"
        case .th: "th"
        case .tr: "tr"
        case .vi: "vi"
        case .zh: "zh"
        case .zhHk: "zh-HK"
        case .zhTw: "zh-TW"
        case .other(let value): value
        }
    }
}

extension Stripe.BillingPortalSession.Object {
    public var description: String { rawValue }
}

extension Stripe.BillingPortalSession {
    public enum Locale: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case bg
        case cs
        case da
        case de
        case el
        case en
        case enAu
        case enCa
        case enGb
        case enIe
        case enIn
        case enNz
        case enSg
        case es
        case es419
        case et
        case fi
        case fil
        case fr
        case frCa
        case hr
        case hu
        case id
        case it
        case ja
        case ko
        case lt
        case lv
        case ms
        case mt
        case nb
        case nl
        case pl
        case pt
        case ptBr
        case ro
        case ru
        case sk
        case sl
        case sv
        case th
        case tr
        case vi
        case zh
        case zhHk
        case zhTw
        case other(String)
    }
}

extension Stripe.BillingPortalSession {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case billingPortalSession = "billing_portal.session"
    }
}
