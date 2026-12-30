public import Coder
public import ISO_4217
public import JSON
import JSON_ISO_4217
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Source: Hashable, Sendable, JSON.Coded {
        public var clientSecret: String
        public var created: Int64
        public var flow: String
        public var id: String
        public var livemode: Bool
        public let object: Stripe.Source.Object
        public var status: String
        public var type: Stripe.Source.TypeValue
        public var achCreditTransfer: Stripe.SourceTypeAchCreditTransfer?
        public var achDebit: Stripe.SourceTypeAchDebit?
        public var acssDebit: Stripe.SourceTypeAcssDebit?
        public var alipay: Stripe.SourceTypeAlipay?
        public var allowRedisplay: Stripe.Source.AllowRedisplay?
        public var amount: Int64?
        public var auBecsDebit: Stripe.SourceTypeAuBecsDebit?
        public var bancontact: Stripe.SourceTypeBancontact?
        public var card: Stripe.SourceTypeCard?
        public var cardPresent: Stripe.SourceTypeCardPresent?
        public var codeVerification: Stripe.SourceCodeVerificationFlow?
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>?
        public var customer: String?
        public var eps: Stripe.SourceTypeEps?
        public var giropay: Stripe.SourceTypeGiropay?
        public var ideal: Stripe.SourceTypeIdeal?
        public var klarna: Stripe.SourceTypeKlarna?
        public var metadata: [String: String]?
        public var multibanco: Stripe.SourceTypeMultibanco?
        public var owner: Stripe.SourceOwner?
        public var p24: Stripe.SourceTypeP24?
        public var receiver: Stripe.SourceReceiverFlow?
        public var redirect: Stripe.SourceRedirectFlow?
        public var sepaDebit: Stripe.SourceTypeSepaDebit?
        public var sofort: Stripe.SourceTypeSofort?
        public var sourceOrder: Stripe.SourceOrder?
        public var statementDescriptor: String?
        public var threeDSecure: Stripe.SourceTypeThreeDSecure?
        public var usage: String?
        public var wechat: Stripe.SourceTypeWechat?

        @inline(never)
        public init(
            clientSecret: String,
            created: Int64,
            flow: String,
            id: String,
            livemode: Bool,
            status: String,
            type: Stripe.Source.TypeValue,
            achCreditTransfer: Stripe.SourceTypeAchCreditTransfer? = nil,
            achDebit: Stripe.SourceTypeAchDebit? = nil,
            acssDebit: Stripe.SourceTypeAcssDebit? = nil,
            alipay: Stripe.SourceTypeAlipay? = nil,
            allowRedisplay: Stripe.Source.AllowRedisplay? = nil,
            amount: Int64? = nil,
            auBecsDebit: Stripe.SourceTypeAuBecsDebit? = nil,
            bancontact: Stripe.SourceTypeBancontact? = nil,
            card: Stripe.SourceTypeCard? = nil,
            cardPresent: Stripe.SourceTypeCardPresent? = nil,
            codeVerification: Stripe.SourceCodeVerificationFlow? = nil,
            currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            customer: String? = nil,
            eps: Stripe.SourceTypeEps? = nil,
            giropay: Stripe.SourceTypeGiropay? = nil,
            ideal: Stripe.SourceTypeIdeal? = nil,
            klarna: Stripe.SourceTypeKlarna? = nil,
            metadata: [String: String]? = nil,
            multibanco: Stripe.SourceTypeMultibanco? = nil,
            owner: Stripe.SourceOwner? = nil,
            p24: Stripe.SourceTypeP24? = nil,
            receiver: Stripe.SourceReceiverFlow? = nil,
            redirect: Stripe.SourceRedirectFlow? = nil,
            sepaDebit: Stripe.SourceTypeSepaDebit? = nil,
            sofort: Stripe.SourceTypeSofort? = nil,
            sourceOrder: Stripe.SourceOrder? = nil,
            statementDescriptor: String? = nil,
            threeDSecure: Stripe.SourceTypeThreeDSecure? = nil,
            usage: String? = nil,
            wechat: Stripe.SourceTypeWechat? = nil
        ) {
            self.clientSecret = clientSecret
            self.created = created
            self.flow = flow
            self.id = id
            self.livemode = livemode
            self.status = status
            self.type = type
            self.achCreditTransfer = achCreditTransfer
            self.achDebit = achDebit
            self.acssDebit = acssDebit
            self.alipay = alipay
            self.allowRedisplay = allowRedisplay
            self.amount = amount
            self.auBecsDebit = auBecsDebit
            self.bancontact = bancontact
            self.card = card
            self.cardPresent = cardPresent
            self.codeVerification = codeVerification
            self.currency = currency
            self.customer = customer
            self.eps = eps
            self.giropay = giropay
            self.ideal = ideal
            self.klarna = klarna
            self.metadata = metadata
            self.multibanco = multibanco
            self.owner = owner
            self.p24 = p24
            self.receiver = receiver
            self.redirect = redirect
            self.sepaDebit = sepaDebit
            self.sofort = sofort
            self.sourceOrder = sourceOrder
            self.statementDescriptor = statementDescriptor
            self.threeDSecure = threeDSecure
            self.usage = usage
            self.wechat = wechat
            self.object = .source
        }

        private init(
            clientSecret: String,
            created: Int64,
            flow: String,
            id: String,
            livemode: Bool,
            object: Stripe.Source.Object,
            status: String,
            type: Stripe.Source.TypeValue,
            achCreditTransfer: Stripe.SourceTypeAchCreditTransfer?,
            achDebit: Stripe.SourceTypeAchDebit?,
            acssDebit: Stripe.SourceTypeAcssDebit?,
            alipay: Stripe.SourceTypeAlipay?,
            allowRedisplay: Stripe.Source.AllowRedisplay?,
            amount: Int64?,
            auBecsDebit: Stripe.SourceTypeAuBecsDebit?,
            bancontact: Stripe.SourceTypeBancontact?,
            card: Stripe.SourceTypeCard?,
            cardPresent: Stripe.SourceTypeCardPresent?,
            codeVerification: Stripe.SourceCodeVerificationFlow?,
            currency: Coder::Coder.Text<ISO.`4217`.Code>?,
            customer: String?,
            eps: Stripe.SourceTypeEps?,
            giropay: Stripe.SourceTypeGiropay?,
            ideal: Stripe.SourceTypeIdeal?,
            klarna: Stripe.SourceTypeKlarna?,
            metadata: [String: String]?,
            multibanco: Stripe.SourceTypeMultibanco?,
            owner: Stripe.SourceOwner?,
            p24: Stripe.SourceTypeP24?,
            receiver: Stripe.SourceReceiverFlow?,
            redirect: Stripe.SourceRedirectFlow?,
            sepaDebit: Stripe.SourceTypeSepaDebit?,
            sofort: Stripe.SourceTypeSofort?,
            sourceOrder: Stripe.SourceOrder?,
            statementDescriptor: String?,
            threeDSecure: Stripe.SourceTypeThreeDSecure?,
            usage: String?,
            wechat: Stripe.SourceTypeWechat?
        ) {
            self.clientSecret = clientSecret
            self.created = created
            self.flow = flow
            self.id = id
            self.livemode = livemode
            self.object = object
            self.status = status
            self.type = type
            self.achCreditTransfer = achCreditTransfer
            self.achDebit = achDebit
            self.acssDebit = acssDebit
            self.alipay = alipay
            self.allowRedisplay = allowRedisplay
            self.amount = amount
            self.auBecsDebit = auBecsDebit
            self.bancontact = bancontact
            self.card = card
            self.cardPresent = cardPresent
            self.codeVerification = codeVerification
            self.currency = currency
            self.customer = customer
            self.eps = eps
            self.giropay = giropay
            self.ideal = ideal
            self.klarna = klarna
            self.metadata = metadata
            self.multibanco = multibanco
            self.owner = owner
            self.p24 = p24
            self.receiver = receiver
            self.redirect = redirect
            self.sepaDebit = sepaDebit
            self.sofort = sofort
            self.sourceOrder = sourceOrder
            self.statementDescriptor = statementDescriptor
            self.threeDSecure = threeDSecure
            self.usage = usage
            self.wechat = wechat
        }
    }
}

extension Stripe.Source.AllowRedisplay {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "always": .always
            case "limited": .limited
            case "unspecified": .unspecified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .always: "always"
        case .limited: "limited"
        case .unspecified: "unspecified"
        case .other(let value): value
        }
    }
}

extension Stripe.Source.Object {
    public var description: String { rawValue }
}

extension Stripe.Source.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ach_credit_transfer": .achCreditTransfer
            case "ach_debit": .achDebit
            case "acss_debit": .acssDebit
            case "alipay": .alipay
            case "au_becs_debit": .auBecsDebit
            case "bancontact": .bancontact
            case "card": .card
            case "card_present": .cardPresent
            case "eps": .eps
            case "giropay": .giropay
            case "ideal": .ideal
            case "klarna": .klarna
            case "multibanco": .multibanco
            case "p24": .p24
            case "sepa_debit": .sepaDebit
            case "sofort": .sofort
            case "three_d_secure": .threeDSecure
            case "wechat": .wechat
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .achCreditTransfer: "ach_credit_transfer"
        case .achDebit: "ach_debit"
        case .acssDebit: "acss_debit"
        case .alipay: "alipay"
        case .auBecsDebit: "au_becs_debit"
        case .bancontact: "bancontact"
        case .card: "card"
        case .cardPresent: "card_present"
        case .eps: "eps"
        case .giropay: "giropay"
        case .ideal: "ideal"
        case .klarna: "klarna"
        case .multibanco: "multibanco"
        case .p24: "p24"
        case .sepaDebit: "sepa_debit"
        case .sofort: "sofort"
        case .threeDSecure: "three_d_secure"
        case .wechat: "wechat"
        case .other(let value): value
        }
    }
}

extension Stripe.Source {
    public enum AllowRedisplay: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case always
        case limited
        case unspecified
        case other(String)
    }
}

extension Stripe.Source {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case source
    }
}

extension Stripe.Source {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case achCreditTransfer
        case achDebit
        case acssDebit
        case alipay
        case auBecsDebit
        case bancontact
        case card
        case cardPresent
        case eps
        case giropay
        case ideal
        case klarna
        case multibanco
        case p24
        case sepaDebit
        case sofort
        case threeDSecure
        case wechat
        case other(String)
    }
}
