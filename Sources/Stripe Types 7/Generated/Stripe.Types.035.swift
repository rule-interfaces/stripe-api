public import Coder
public import ISO_4217
public import JSON
import JSON_ISO_4217
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2
public import Stripe_Types_5
public import Stripe_Types_6

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentIntent: Hashable, Sendable, JSON.Coded {
        public var created: Int64
        public var id: String
        public var livemode: Bool
        public let object: Stripe.PaymentIntent.Object
        public var status: Stripe.PaymentIntent.Status
        public var allowedPaymentMethodTypes: [Stripe.PaymentIntent.AllowedPaymentMethodTypes]?
        public var amount: Int64?
        public var amountCapturable: Int64?
        public var amountDetails: Stripe.PaymentIntent.AmountDetails?
        public var amountReceived: Int64?
        public var application: Stripe.Expandable<Stripe.Application>?
        public var applicationFeeAmount: Int64?
        public var automaticPaymentMethods: Stripe.PaymentFlowsAutomaticPaymentMethodsPaymentIntent?
        public var canceledAt: Int64?
        public var cancellationReason: Stripe.PaymentIntent.CancellationReason?
        public var captureMethod: Stripe.PaymentIntent.CaptureMethod?
        public var clientSecret: String?
        public var confirmationMethod: Stripe.PaymentIntent.ConfirmationMethod?
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>?
        public var customer: Stripe.PaymentIntent.Customer?
        public var customerAccount: String?
        public var description: String?
        public var excludedPaymentMethodTypes: [Stripe.PaymentIntent.ExcludedPaymentMethodTypes]?
        public var hooks: Stripe.PaymentFlowsPaymentIntentAsyncWorkflows?
        public var lastPaymentError: Stripe.Indirect<Stripe.ApiErrors>?
        public var latestCharge: Stripe.Expandable<Stripe.Charge>?
        public var managedPayments: Stripe.SmorResourceManagedPayments?
        public var metadata: [String: String]?
        public var nextAction: Stripe.PaymentIntentNextAction?
        public var onBehalfOf: Stripe.Expandable<Stripe.Account>?
        public var paymentDetails: Stripe.PaymentFlowsPaymentDetails?
        public var paymentMethod: Stripe.Expandable<Stripe.PaymentMethod>?
        public var paymentMethodConfigurationDetails: Stripe.PaymentMethodConfigBizPaymentMethodConfigurationDetails?
        public var paymentMethodOptions: Stripe.PaymentIntentPaymentMethodOptions?
        public var paymentMethodTypes: [String]?
        public var paymentRecord: Stripe.Expandable<Stripe.PaymentRecord>?
        public var presentmentDetails: Stripe.PaymentFlowsPaymentIntentPresentmentDetails?
        public var processing: Stripe.PaymentIntentProcessing?
        public var receiptEmail: String?
        public var review: Stripe.Expandable<Stripe.Review>?
        public var setupFutureUsage: Stripe.PaymentIntent.SetupFutureUsage?
        public var shipping: Stripe.Shipping?
        public var statementDescriptor: String?
        public var statementDescriptorSuffix: String?
        public var transferData: Stripe.TransferData?
        public var transferGroup: String?

        @inline(never)
        public init(
            created: Int64,
            id: String,
            livemode: Bool,
            status: Stripe.PaymentIntent.Status,
            allowedPaymentMethodTypes: [Stripe.PaymentIntent.AllowedPaymentMethodTypes]? = nil,
            amount: Int64? = nil,
            amountCapturable: Int64? = nil,
            amountDetails: Stripe.PaymentIntent.AmountDetails? = nil,
            amountReceived: Int64? = nil,
            application: Stripe.Expandable<Stripe.Application>? = nil,
            applicationFeeAmount: Int64? = nil,
            automaticPaymentMethods: Stripe.PaymentFlowsAutomaticPaymentMethodsPaymentIntent? = nil,
            canceledAt: Int64? = nil,
            cancellationReason: Stripe.PaymentIntent.CancellationReason? = nil,
            captureMethod: Stripe.PaymentIntent.CaptureMethod? = nil,
            clientSecret: String? = nil,
            confirmationMethod: Stripe.PaymentIntent.ConfirmationMethod? = nil,
            currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            customer: Stripe.PaymentIntent.Customer? = nil,
            customerAccount: String? = nil,
            description: String? = nil,
            excludedPaymentMethodTypes: [Stripe.PaymentIntent.ExcludedPaymentMethodTypes]? = nil,
            hooks: Stripe.PaymentFlowsPaymentIntentAsyncWorkflows? = nil,
            lastPaymentError: Stripe.Indirect<Stripe.ApiErrors>? = nil,
            latestCharge: Stripe.Expandable<Stripe.Charge>? = nil,
            managedPayments: Stripe.SmorResourceManagedPayments? = nil,
            metadata: [String: String]? = nil,
            nextAction: Stripe.PaymentIntentNextAction? = nil,
            onBehalfOf: Stripe.Expandable<Stripe.Account>? = nil,
            paymentDetails: Stripe.PaymentFlowsPaymentDetails? = nil,
            paymentMethod: Stripe.Expandable<Stripe.PaymentMethod>? = nil,
            paymentMethodConfigurationDetails: Stripe.PaymentMethodConfigBizPaymentMethodConfigurationDetails? = nil,
            paymentMethodOptions: Stripe.PaymentIntentPaymentMethodOptions? = nil,
            paymentMethodTypes: [String]? = nil,
            paymentRecord: Stripe.Expandable<Stripe.PaymentRecord>? = nil,
            presentmentDetails: Stripe.PaymentFlowsPaymentIntentPresentmentDetails? = nil,
            processing: Stripe.PaymentIntentProcessing? = nil,
            receiptEmail: String? = nil,
            review: Stripe.Expandable<Stripe.Review>? = nil,
            setupFutureUsage: Stripe.PaymentIntent.SetupFutureUsage? = nil,
            shipping: Stripe.Shipping? = nil,
            statementDescriptor: String? = nil,
            statementDescriptorSuffix: String? = nil,
            transferData: Stripe.TransferData? = nil,
            transferGroup: String? = nil
        ) {
            self.created = created
            self.id = id
            self.livemode = livemode
            self.status = status
            self.allowedPaymentMethodTypes = allowedPaymentMethodTypes
            self.amount = amount
            self.amountCapturable = amountCapturable
            self.amountDetails = amountDetails
            self.amountReceived = amountReceived
            self.application = application
            self.applicationFeeAmount = applicationFeeAmount
            self.automaticPaymentMethods = automaticPaymentMethods
            self.canceledAt = canceledAt
            self.cancellationReason = cancellationReason
            self.captureMethod = captureMethod
            self.clientSecret = clientSecret
            self.confirmationMethod = confirmationMethod
            self.currency = currency
            self.customer = customer
            self.customerAccount = customerAccount
            self.description = description
            self.excludedPaymentMethodTypes = excludedPaymentMethodTypes
            self.hooks = hooks
            self.lastPaymentError = lastPaymentError
            self.latestCharge = latestCharge
            self.managedPayments = managedPayments
            self.metadata = metadata
            self.nextAction = nextAction
            self.onBehalfOf = onBehalfOf
            self.paymentDetails = paymentDetails
            self.paymentMethod = paymentMethod
            self.paymentMethodConfigurationDetails = paymentMethodConfigurationDetails
            self.paymentMethodOptions = paymentMethodOptions
            self.paymentMethodTypes = paymentMethodTypes
            self.paymentRecord = paymentRecord
            self.presentmentDetails = presentmentDetails
            self.processing = processing
            self.receiptEmail = receiptEmail
            self.review = review
            self.setupFutureUsage = setupFutureUsage
            self.shipping = shipping
            self.statementDescriptor = statementDescriptor
            self.statementDescriptorSuffix = statementDescriptorSuffix
            self.transferData = transferData
            self.transferGroup = transferGroup
            self.object = .paymentIntent
        }

        private init(
            created: Int64,
            id: String,
            livemode: Bool,
            object: Stripe.PaymentIntent.Object,
            status: Stripe.PaymentIntent.Status,
            allowedPaymentMethodTypes: [Stripe.PaymentIntent.AllowedPaymentMethodTypes]?,
            amount: Int64?,
            amountCapturable: Int64?,
            amountDetails: Stripe.PaymentIntent.AmountDetails?,
            amountReceived: Int64?,
            application: Stripe.Expandable<Stripe.Application>?,
            applicationFeeAmount: Int64?,
            automaticPaymentMethods: Stripe.PaymentFlowsAutomaticPaymentMethodsPaymentIntent?,
            canceledAt: Int64?,
            cancellationReason: Stripe.PaymentIntent.CancellationReason?,
            captureMethod: Stripe.PaymentIntent.CaptureMethod?,
            clientSecret: String?,
            confirmationMethod: Stripe.PaymentIntent.ConfirmationMethod?,
            currency: Coder::Coder.Text<ISO.`4217`.Code>?,
            customer: Stripe.PaymentIntent.Customer?,
            customerAccount: String?,
            description: String?,
            excludedPaymentMethodTypes: [Stripe.PaymentIntent.ExcludedPaymentMethodTypes]?,
            hooks: Stripe.PaymentFlowsPaymentIntentAsyncWorkflows?,
            lastPaymentError: Stripe.Indirect<Stripe.ApiErrors>?,
            latestCharge: Stripe.Expandable<Stripe.Charge>?,
            managedPayments: Stripe.SmorResourceManagedPayments?,
            metadata: [String: String]?,
            nextAction: Stripe.PaymentIntentNextAction?,
            onBehalfOf: Stripe.Expandable<Stripe.Account>?,
            paymentDetails: Stripe.PaymentFlowsPaymentDetails?,
            paymentMethod: Stripe.Expandable<Stripe.PaymentMethod>?,
            paymentMethodConfigurationDetails: Stripe.PaymentMethodConfigBizPaymentMethodConfigurationDetails?,
            paymentMethodOptions: Stripe.PaymentIntentPaymentMethodOptions?,
            paymentMethodTypes: [String]?,
            paymentRecord: Stripe.Expandable<Stripe.PaymentRecord>?,
            presentmentDetails: Stripe.PaymentFlowsPaymentIntentPresentmentDetails?,
            processing: Stripe.PaymentIntentProcessing?,
            receiptEmail: String?,
            review: Stripe.Expandable<Stripe.Review>?,
            setupFutureUsage: Stripe.PaymentIntent.SetupFutureUsage?,
            shipping: Stripe.Shipping?,
            statementDescriptor: String?,
            statementDescriptorSuffix: String?,
            transferData: Stripe.TransferData?,
            transferGroup: String?
        ) {
            self.created = created
            self.id = id
            self.livemode = livemode
            self.object = object
            self.status = status
            self.allowedPaymentMethodTypes = allowedPaymentMethodTypes
            self.amount = amount
            self.amountCapturable = amountCapturable
            self.amountDetails = amountDetails
            self.amountReceived = amountReceived
            self.application = application
            self.applicationFeeAmount = applicationFeeAmount
            self.automaticPaymentMethods = automaticPaymentMethods
            self.canceledAt = canceledAt
            self.cancellationReason = cancellationReason
            self.captureMethod = captureMethod
            self.clientSecret = clientSecret
            self.confirmationMethod = confirmationMethod
            self.currency = currency
            self.customer = customer
            self.customerAccount = customerAccount
            self.description = description
            self.excludedPaymentMethodTypes = excludedPaymentMethodTypes
            self.hooks = hooks
            self.lastPaymentError = lastPaymentError
            self.latestCharge = latestCharge
            self.managedPayments = managedPayments
            self.metadata = metadata
            self.nextAction = nextAction
            self.onBehalfOf = onBehalfOf
            self.paymentDetails = paymentDetails
            self.paymentMethod = paymentMethod
            self.paymentMethodConfigurationDetails = paymentMethodConfigurationDetails
            self.paymentMethodOptions = paymentMethodOptions
            self.paymentMethodTypes = paymentMethodTypes
            self.paymentRecord = paymentRecord
            self.presentmentDetails = presentmentDetails
            self.processing = processing
            self.receiptEmail = receiptEmail
            self.review = review
            self.setupFutureUsage = setupFutureUsage
            self.shipping = shipping
            self.statementDescriptor = statementDescriptor
            self.statementDescriptorSuffix = statementDescriptorSuffix
            self.transferData = transferData
            self.transferGroup = transferGroup
        }
    }
}

extension Stripe.PaymentIntent.AllowedPaymentMethodTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "acss_debit": .acssDebit
            case "affirm": .affirm
            case "afterpay_clearpay": .afterpayClearpay
            case "alipay": .alipay
            case "alma": .alma
            case "amazon_pay": .amazonPay
            case "au_becs_debit": .auBecsDebit
            case "bacs_debit": .bacsDebit
            case "bancontact": .bancontact
            case "billie": .billie
            case "bizum": .bizum
            case "blik": .blik
            case "boku_promptpay": .bokuPromptpay
            case "boleto": .boleto
            case "capchase_pay": .capchasePay
            case "card": .card
            case "card_present": .cardPresent
            case "cashapp": .cashapp
            case "check_scan": .checkScan
            case "click_to_pay": .clickToPay
            case "crypto": .crypto
            case "customer_balance": .customerBalance
            case "demo_pay": .demoPay
            case "duitnow": .duitnow
            case "dummy_auth_push": .dummyAuthPush
            case "dummy_passthrough_card": .dummyPassthroughCard
            case "edenred": .edenred
            case "eps": .eps
            case "fpx": .fpx
            case "gcash": .gcash
            case "getbalance": .getbalance
            case "gift_card": .giftCard
            case "giropay": .giropay
            case "gopay": .gopay
            case "grabpay": .grabpay
            case "id_bank_transfer": .idBankTransfer
            case "ideal": .ideal
            case "interac_present": .interacPresent
            case "kakao_pay": .kakaoPay
            case "klarna": .klarna
            case "knet": .knet
            case "konbini": .konbini
            case "kr_card": .krCard
            case "kr_market": .krMarket
            case "kriya": .kriya
            case "link": .link
            case "mb_way": .mbWay
            case "mobilepay": .mobilepay
            case "momo": .momo
            case "mondu": .mondu
            case "multibanco": .multibanco
            case "naver_pay": .naverPay
            case "netbanking": .netbanking
            case "ng_bank": .ngBank
            case "ng_bank_transfer": .ngBankTransfer
            case "ng_card": .ngCard
            case "ng_market": .ngMarket
            case "ng_ussd": .ngUssd
            case "ng_wallet": .ngWallet
            case "nz_bank_account": .nzBankAccount
            case "octopus": .octopus
            case "oxxo": .oxxo
            case "p24": .p24
            case "paper_check": .paperCheck
            case "pay_by_bank": .payByBank
            case "payco": .payco
            case "paynow": .paynow
            case "paypal": .paypal
            case "paypay": .paypay
            case "payto": .payto
            case "pix": .pix
            case "promptpay": .promptpay
            case "qris": .qris
            case "rechnung": .rechnung
            case "revolut_pay": .revolutPay
            case "samsung_pay": .samsungPay
            case "satispay": .satispay
            case "scalapay": .scalapay
            case "sepa_debit": .sepaDebit
            case "sequra": .sequra
            case "shop_pay": .shopPay
            case "shopeepay": .shopeepay
            case "sofort": .sofort
            case "south_korea_market": .southKoreaMarket
            case "stripe_balance": .stripeBalance
            case "sunbit": .sunbit
            case "swish": .swish
            case "tamara": .tamara
            case "test_pay": .testPay
            case "touch_n_go": .touchNGo
            case "truemoney": .truemoney
            case "twint": .twint
            case "upi": .upi
            case "us_bank_account": .usBankAccount
            case "us_cash_voucher": .usCashVoucher
            case "vipps": .vipps
            case "wechat_pay": .wechatPay
            case "wero": .wero
            case "zip": .zip
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .acssDebit: "acss_debit"
        case .affirm: "affirm"
        case .afterpayClearpay: "afterpay_clearpay"
        case .alipay: "alipay"
        case .alma: "alma"
        case .amazonPay: "amazon_pay"
        case .auBecsDebit: "au_becs_debit"
        case .bacsDebit: "bacs_debit"
        case .bancontact: "bancontact"
        case .billie: "billie"
        case .bizum: "bizum"
        case .blik: "blik"
        case .bokuPromptpay: "boku_promptpay"
        case .boleto: "boleto"
        case .capchasePay: "capchase_pay"
        case .card: "card"
        case .cardPresent: "card_present"
        case .cashapp: "cashapp"
        case .checkScan: "check_scan"
        case .clickToPay: "click_to_pay"
        case .crypto: "crypto"
        case .customerBalance: "customer_balance"
        case .demoPay: "demo_pay"
        case .duitnow: "duitnow"
        case .dummyAuthPush: "dummy_auth_push"
        case .dummyPassthroughCard: "dummy_passthrough_card"
        case .edenred: "edenred"
        case .eps: "eps"
        case .fpx: "fpx"
        case .gcash: "gcash"
        case .getbalance: "getbalance"
        case .giftCard: "gift_card"
        case .giropay: "giropay"
        case .gopay: "gopay"
        case .grabpay: "grabpay"
        case .idBankTransfer: "id_bank_transfer"
        case .ideal: "ideal"
        case .interacPresent: "interac_present"
        case .kakaoPay: "kakao_pay"
        case .klarna: "klarna"
        case .knet: "knet"
        case .konbini: "konbini"
        case .krCard: "kr_card"
        case .krMarket: "kr_market"
        case .kriya: "kriya"
        case .link: "link"
        case .mbWay: "mb_way"
        case .mobilepay: "mobilepay"
        case .momo: "momo"
        case .mondu: "mondu"
        case .multibanco: "multibanco"
        case .naverPay: "naver_pay"
        case .netbanking: "netbanking"
        case .ngBank: "ng_bank"
        case .ngBankTransfer: "ng_bank_transfer"
        case .ngCard: "ng_card"
        case .ngMarket: "ng_market"
        case .ngUssd: "ng_ussd"
        case .ngWallet: "ng_wallet"
        case .nzBankAccount: "nz_bank_account"
        case .octopus: "octopus"
        case .oxxo: "oxxo"
        case .p24: "p24"
        case .paperCheck: "paper_check"
        case .payByBank: "pay_by_bank"
        case .payco: "payco"
        case .paynow: "paynow"
        case .paypal: "paypal"
        case .paypay: "paypay"
        case .payto: "payto"
        case .pix: "pix"
        case .promptpay: "promptpay"
        case .qris: "qris"
        case .rechnung: "rechnung"
        case .revolutPay: "revolut_pay"
        case .samsungPay: "samsung_pay"
        case .satispay: "satispay"
        case .scalapay: "scalapay"
        case .sepaDebit: "sepa_debit"
        case .sequra: "sequra"
        case .shopPay: "shop_pay"
        case .shopeepay: "shopeepay"
        case .sofort: "sofort"
        case .southKoreaMarket: "south_korea_market"
        case .stripeBalance: "stripe_balance"
        case .sunbit: "sunbit"
        case .swish: "swish"
        case .tamara: "tamara"
        case .testPay: "test_pay"
        case .touchNGo: "touch_n_go"
        case .truemoney: "truemoney"
        case .twint: "twint"
        case .upi: "upi"
        case .usBankAccount: "us_bank_account"
        case .usCashVoucher: "us_cash_voucher"
        case .vipps: "vipps"
        case .wechatPay: "wechat_pay"
        case .wero: "wero"
        case .zip: "zip"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentIntent.AmountDetails {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .paymentFlowsAmountDetails(try Stripe.PaymentFlowsAmountDetails.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .paymentFlowsAmountDetailsClient(try Stripe.PaymentFlowsAmountDetailsClient.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .paymentFlowsAmountDetails(let value): try Stripe.PaymentFlowsAmountDetails.coder.json(value)
                case .paymentFlowsAmountDetailsClient(let value): try Stripe.PaymentFlowsAmountDetailsClient.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.PaymentIntent.CancellationReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "abandoned": .abandoned
            case "automatic": .automatic
            case "duplicate": .duplicate
            case "expired": .expired
            case "failed_invoice": .failedInvoice
            case "fraudulent": .fraudulent
            case "requested_by_customer": .requestedByCustomer
            case "void_invoice": .voidInvoice
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .abandoned: "abandoned"
        case .automatic: "automatic"
        case .duplicate: "duplicate"
        case .expired: "expired"
        case .failedInvoice: "failed_invoice"
        case .fraudulent: "fraudulent"
        case .requestedByCustomer: "requested_by_customer"
        case .voidInvoice: "void_invoice"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentIntent.CaptureMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "automatic": .automatic
            case "automatic_async": .automaticAsync
            case "manual": .manual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .automatic: "automatic"
        case .automaticAsync: "automatic_async"
        case .manual: "manual"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentIntent.ConfirmationMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "automatic": .automatic
            case "manual": .manual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .automatic: "automatic"
        case .manual: "manual"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentIntent.Customer {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["deleted"] == .bool(true) && json["object"] == .string("customer") { return .deletedCustomer(try Stripe.DeletedCustomer.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("customer") { return .customer(try Stripe.Customer.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .customer(let value): try Stripe.Customer.coder.json(value)
                case .deletedCustomer(let value): try Stripe.DeletedCustomer.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.PaymentIntent.ExcludedPaymentMethodTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "acss_debit": .acssDebit
            case "affirm": .affirm
            case "afterpay_clearpay": .afterpayClearpay
            case "alipay": .alipay
            case "alma": .alma
            case "amazon_pay": .amazonPay
            case "au_becs_debit": .auBecsDebit
            case "bacs_debit": .bacsDebit
            case "bancontact": .bancontact
            case "billie": .billie
            case "bizum": .bizum
            case "blik": .blik
            case "boleto": .boleto
            case "card": .card
            case "cashapp": .cashapp
            case "crypto": .crypto
            case "customer_balance": .customerBalance
            case "eps": .eps
            case "fpx": .fpx
            case "giropay": .giropay
            case "grabpay": .grabpay
            case "ideal": .ideal
            case "kakao_pay": .kakaoPay
            case "klarna": .klarna
            case "konbini": .konbini
            case "kr_card": .krCard
            case "mb_way": .mbWay
            case "mobilepay": .mobilepay
            case "multibanco": .multibanco
            case "naver_pay": .naverPay
            case "nz_bank_account": .nzBankAccount
            case "oxxo": .oxxo
            case "p24": .p24
            case "pay_by_bank": .payByBank
            case "payco": .payco
            case "paynow": .paynow
            case "paypal": .paypal
            case "paypay": .paypay
            case "payto": .payto
            case "pix": .pix
            case "promptpay": .promptpay
            case "revolut_pay": .revolutPay
            case "samsung_pay": .samsungPay
            case "satispay": .satispay
            case "scalapay": .scalapay
            case "sepa_debit": .sepaDebit
            case "sequra": .sequra
            case "sofort": .sofort
            case "sunbit": .sunbit
            case "swish": .swish
            case "twint": .twint
            case "upi": .upi
            case "us_bank_account": .usBankAccount
            case "wechat_pay": .wechatPay
            case "wero": .wero
            case "zip": .zip
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .acssDebit: "acss_debit"
        case .affirm: "affirm"
        case .afterpayClearpay: "afterpay_clearpay"
        case .alipay: "alipay"
        case .alma: "alma"
        case .amazonPay: "amazon_pay"
        case .auBecsDebit: "au_becs_debit"
        case .bacsDebit: "bacs_debit"
        case .bancontact: "bancontact"
        case .billie: "billie"
        case .bizum: "bizum"
        case .blik: "blik"
        case .boleto: "boleto"
        case .card: "card"
        case .cashapp: "cashapp"
        case .crypto: "crypto"
        case .customerBalance: "customer_balance"
        case .eps: "eps"
        case .fpx: "fpx"
        case .giropay: "giropay"
        case .grabpay: "grabpay"
        case .ideal: "ideal"
        case .kakaoPay: "kakao_pay"
        case .klarna: "klarna"
        case .konbini: "konbini"
        case .krCard: "kr_card"
        case .mbWay: "mb_way"
        case .mobilepay: "mobilepay"
        case .multibanco: "multibanco"
        case .naverPay: "naver_pay"
        case .nzBankAccount: "nz_bank_account"
        case .oxxo: "oxxo"
        case .p24: "p24"
        case .payByBank: "pay_by_bank"
        case .payco: "payco"
        case .paynow: "paynow"
        case .paypal: "paypal"
        case .paypay: "paypay"
        case .payto: "payto"
        case .pix: "pix"
        case .promptpay: "promptpay"
        case .revolutPay: "revolut_pay"
        case .samsungPay: "samsung_pay"
        case .satispay: "satispay"
        case .scalapay: "scalapay"
        case .sepaDebit: "sepa_debit"
        case .sequra: "sequra"
        case .sofort: "sofort"
        case .sunbit: "sunbit"
        case .swish: "swish"
        case .twint: "twint"
        case .upi: "upi"
        case .usBankAccount: "us_bank_account"
        case .wechatPay: "wechat_pay"
        case .wero: "wero"
        case .zip: "zip"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentIntent.Object {
    public var description: String { rawValue }
}

extension Stripe.PaymentIntent.SetupFutureUsage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "off_session": .offSession
            case "on_session": .onSession
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .offSession: "off_session"
        case .onSession: "on_session"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentIntent.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "canceled": .canceled
            case "processing": .processing
            case "requires_action": .requiresAction
            case "requires_capture": .requiresCapture
            case "requires_confirmation": .requiresConfirmation
            case "requires_payment_method": .requiresPaymentMethod
            case "succeeded": .succeeded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .canceled: "canceled"
        case .processing: "processing"
        case .requiresAction: "requires_action"
        case .requiresCapture: "requires_capture"
        case .requiresConfirmation: "requires_confirmation"
        case .requiresPaymentMethod: "requires_payment_method"
        case .succeeded: "succeeded"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentIntent {
    public enum AllowedPaymentMethodTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case acssDebit
        case affirm
        case afterpayClearpay
        case alipay
        case alma
        case amazonPay
        case auBecsDebit
        case bacsDebit
        case bancontact
        case billie
        case bizum
        case blik
        case bokuPromptpay
        case boleto
        case capchasePay
        case card
        case cardPresent
        case cashapp
        case checkScan
        case clickToPay
        case crypto
        case customerBalance
        case demoPay
        case duitnow
        case dummyAuthPush
        case dummyPassthroughCard
        case edenred
        case eps
        case fpx
        case gcash
        case getbalance
        case giftCard
        case giropay
        case gopay
        case grabpay
        case idBankTransfer
        case ideal
        case interacPresent
        case kakaoPay
        case klarna
        case knet
        case konbini
        case krCard
        case krMarket
        case kriya
        case link
        case mbWay
        case mobilepay
        case momo
        case mondu
        case multibanco
        case naverPay
        case netbanking
        case ngBank
        case ngBankTransfer
        case ngCard
        case ngMarket
        case ngUssd
        case ngWallet
        case nzBankAccount
        case octopus
        case oxxo
        case p24
        case paperCheck
        case payByBank
        case payco
        case paynow
        case paypal
        case paypay
        case payto
        case pix
        case promptpay
        case qris
        case rechnung
        case revolutPay
        case samsungPay
        case satispay
        case scalapay
        case sepaDebit
        case sequra
        case shopPay
        case shopeepay
        case sofort
        case southKoreaMarket
        case stripeBalance
        case sunbit
        case swish
        case tamara
        case testPay
        case touchNGo
        case truemoney
        case twint
        case upi
        case usBankAccount
        case usCashVoucher
        case vipps
        case wechatPay
        case wero
        case zip
        case other(String)
    }
}

extension Stripe.PaymentIntent {
    public enum AmountDetails: Hashable, Sendable, JSON.Coded {
        indirect case paymentFlowsAmountDetails(Stripe.PaymentFlowsAmountDetails)
        indirect case paymentFlowsAmountDetailsClient(Stripe.PaymentFlowsAmountDetailsClient)
        case other(JSON)
    }
}

extension Stripe.PaymentIntent {
    public enum CancellationReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case abandoned
        case automatic
        case duplicate
        case expired
        case failedInvoice
        case fraudulent
        case requestedByCustomer
        case voidInvoice
        case other(String)
    }
}

extension Stripe.PaymentIntent {
    public enum CaptureMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case automatic
        case automaticAsync
        case manual
        case other(String)
    }
}

extension Stripe.PaymentIntent {
    public enum ConfirmationMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case automatic
        case manual
        case other(String)
    }
}

extension Stripe.PaymentIntent {
    public enum Customer: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case customer(Stripe.Customer)
        indirect case deletedCustomer(Stripe.DeletedCustomer)
        case other(JSON)
    }
}

extension Stripe.PaymentIntent {
    public enum ExcludedPaymentMethodTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case acssDebit
        case affirm
        case afterpayClearpay
        case alipay
        case alma
        case amazonPay
        case auBecsDebit
        case bacsDebit
        case bancontact
        case billie
        case bizum
        case blik
        case boleto
        case card
        case cashapp
        case crypto
        case customerBalance
        case eps
        case fpx
        case giropay
        case grabpay
        case ideal
        case kakaoPay
        case klarna
        case konbini
        case krCard
        case mbWay
        case mobilepay
        case multibanco
        case naverPay
        case nzBankAccount
        case oxxo
        case p24
        case payByBank
        case payco
        case paynow
        case paypal
        case paypay
        case payto
        case pix
        case promptpay
        case revolutPay
        case samsungPay
        case satispay
        case scalapay
        case sepaDebit
        case sequra
        case sofort
        case sunbit
        case swish
        case twint
        case upi
        case usBankAccount
        case wechatPay
        case wero
        case zip
        case other(String)
    }
}

extension Stripe.PaymentIntent {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paymentIntent = "payment_intent"
    }
}

extension Stripe.PaymentIntent {
    public enum SetupFutureUsage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case offSession
        case onSession
        case other(String)
    }
}

extension Stripe.PaymentIntent {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case canceled
        case processing
        case requiresAction
        case requiresCapture
        case requiresConfirmation
        case requiresPaymentMethod
        case succeeded
        case other(String)
    }
}
