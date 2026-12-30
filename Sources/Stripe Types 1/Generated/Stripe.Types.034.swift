import Coder_Macros
public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountCapabilities: Hashable, Sendable, JSON.Coded {
        public var acssDebitPayments: Stripe.AccountCapabilities.AcssDebitPayments?
        public var affirmPayments: Stripe.AccountCapabilities.AffirmPayments?
        public var afterpayClearpayPayments: Stripe.AccountCapabilities.AfterpayClearpayPayments?
        public var almaPayments: Stripe.AccountCapabilities.AlmaPayments?
        public var amazonPayPayments: Stripe.AccountCapabilities.AmazonPayPayments?
        public var appDistribution: Stripe.AccountCapabilities.AppDistribution?
        public var auBecsDebitPayments: Stripe.AccountCapabilities.AuBecsDebitPayments?
        public var bacsDebitPayments: Stripe.AccountCapabilities.BacsDebitPayments?
        public var bancontactPayments: Stripe.AccountCapabilities.BancontactPayments?
        public var bankTransferPayments: Stripe.AccountCapabilities.BankTransferPayments?
        public var billiePayments: Stripe.AccountCapabilities.BilliePayments?
        public var bizumPayments: Stripe.AccountCapabilities.BizumPayments?
        public var blikPayments: Stripe.AccountCapabilities.BlikPayments?
        public var blikRecurringPayments: Stripe.AccountCapabilities.BlikRecurringPayments?
        public var boletoPayments: Stripe.AccountCapabilities.BoletoPayments?
        public var cardIssuing: Stripe.AccountCapabilities.CardIssuing?
        public var cardPayments: Stripe.AccountCapabilities.CardPayments?
        public var cartesBancairesPayments: Stripe.AccountCapabilities.CartesBancairesPayments?
        public var cashappPayments: Stripe.AccountCapabilities.CashappPayments?
        public var cryptoPayments: Stripe.AccountCapabilities.CryptoPayments?
        public var epsPayments: Stripe.AccountCapabilities.EpsPayments?
        public var fpxPayments: Stripe.AccountCapabilities.FpxPayments?
        public var gbBankTransferPayments: Stripe.AccountCapabilities.GbBankTransferPayments?
        public var giropayPayments: Stripe.AccountCapabilities.GiropayPayments?
        public var grabpayPayments: Stripe.AccountCapabilities.GrabpayPayments?
        public var idealPayments: Stripe.AccountCapabilities.IdealPayments?
        public var indiaInternationalPayments: Stripe.AccountCapabilities.IndiaInternationalPayments?
        public var jcbPayments: Stripe.AccountCapabilities.JcbPayments?
        public var jpBankTransferPayments: Stripe.AccountCapabilities.JpBankTransferPayments?
        public var kakaoPayPayments: Stripe.AccountCapabilities.KakaoPayPayments?
        public var klarnaPayments: Stripe.AccountCapabilities.KlarnaPayments?
        public var konbiniPayments: Stripe.AccountCapabilities.KonbiniPayments?
        public var krCardPayments: Stripe.AccountCapabilities.KrCardPayments?
        public var legacyPayments: Stripe.AccountCapabilities.LegacyPayments?
        public var linkPayments: Stripe.AccountCapabilities.LinkPayments?
        public var mbWayPayments: Stripe.AccountCapabilities.MbWayPayments?
        public var mobilepayPayments: Stripe.AccountCapabilities.MobilepayPayments?
        public var multibancoPayments: Stripe.AccountCapabilities.MultibancoPayments?
        public var mxBankTransferPayments: Stripe.AccountCapabilities.MxBankTransferPayments?
        public var naverPayPayments: Stripe.AccountCapabilities.NaverPayPayments?
        public var nzBankAccountBecsDebitPayments: Stripe.AccountCapabilities.NzBankAccountBecsDebitPayments?
        public var oxxoPayments: Stripe.AccountCapabilities.OxxoPayments?
        public var p24Payments: Stripe.AccountCapabilities.P24Payments?
        public var payByBankPayments: Stripe.AccountCapabilities.PayByBankPayments?
        public var paycoPayments: Stripe.AccountCapabilities.PaycoPayments?
        public var paynowPayments: Stripe.AccountCapabilities.PaynowPayments?
        public var paypayPayments: Stripe.AccountCapabilities.PaypayPayments?
        public var paytoPayments: Stripe.AccountCapabilities.PaytoPayments?
        public var pixPayments: Stripe.AccountCapabilities.PixPayments?
        public var promptpayPayments: Stripe.AccountCapabilities.PromptpayPayments?
        public var revolutPayPayments: Stripe.AccountCapabilities.RevolutPayPayments?
        public var samsungPayPayments: Stripe.AccountCapabilities.SamsungPayPayments?
        public var satispayPayments: Stripe.AccountCapabilities.SatispayPayments?
        public var scalapayPayments: Stripe.AccountCapabilities.ScalapayPayments?
        public var sepaBankTransferPayments: Stripe.AccountCapabilities.SepaBankTransferPayments?
        public var sepaDebitPayments: Stripe.AccountCapabilities.SepaDebitPayments?
        public var sequraPayments: Stripe.AccountCapabilities.SequraPayments?
        public var sofortPayments: Stripe.AccountCapabilities.SofortPayments?
        public var sunbitPayments: Stripe.AccountCapabilities.SunbitPayments?
        public var swishPayments: Stripe.AccountCapabilities.SwishPayments?
        @Named("tax_reporting_us_1099_k")
        public var taxReportingUs1099K: Stripe.AccountCapabilities.TaxReportingUs1099K?
        @Named("tax_reporting_us_1099_misc")
        public var taxReportingUs1099Misc: Stripe.AccountCapabilities.TaxReportingUs1099Misc?
        public var transfers: Stripe.AccountCapabilities.Transfers?
        public var treasury: Stripe.AccountCapabilities.Treasury?
        public var twintPayments: Stripe.AccountCapabilities.TwintPayments?
        public var upiPayments: Stripe.AccountCapabilities.UpiPayments?
        public var usBankAccountAchPayments: Stripe.AccountCapabilities.UsBankAccountAchPayments?
        public var usBankTransferPayments: Stripe.AccountCapabilities.UsBankTransferPayments?
        public var vippsPayments: Stripe.AccountCapabilities.VippsPayments?
        public var weroPayments: Stripe.AccountCapabilities.WeroPayments?
        public var zipPayments: Stripe.AccountCapabilities.ZipPayments?

        @inline(never)
        public init(
            acssDebitPayments: Stripe.AccountCapabilities.AcssDebitPayments? = nil,
            affirmPayments: Stripe.AccountCapabilities.AffirmPayments? = nil,
            afterpayClearpayPayments: Stripe.AccountCapabilities.AfterpayClearpayPayments? = nil,
            almaPayments: Stripe.AccountCapabilities.AlmaPayments? = nil,
            amazonPayPayments: Stripe.AccountCapabilities.AmazonPayPayments? = nil,
            appDistribution: Stripe.AccountCapabilities.AppDistribution? = nil,
            auBecsDebitPayments: Stripe.AccountCapabilities.AuBecsDebitPayments? = nil,
            bacsDebitPayments: Stripe.AccountCapabilities.BacsDebitPayments? = nil,
            bancontactPayments: Stripe.AccountCapabilities.BancontactPayments? = nil,
            bankTransferPayments: Stripe.AccountCapabilities.BankTransferPayments? = nil,
            billiePayments: Stripe.AccountCapabilities.BilliePayments? = nil,
            bizumPayments: Stripe.AccountCapabilities.BizumPayments? = nil,
            blikPayments: Stripe.AccountCapabilities.BlikPayments? = nil,
            blikRecurringPayments: Stripe.AccountCapabilities.BlikRecurringPayments? = nil,
            boletoPayments: Stripe.AccountCapabilities.BoletoPayments? = nil,
            cardIssuing: Stripe.AccountCapabilities.CardIssuing? = nil,
            cardPayments: Stripe.AccountCapabilities.CardPayments? = nil,
            cartesBancairesPayments: Stripe.AccountCapabilities.CartesBancairesPayments? = nil,
            cashappPayments: Stripe.AccountCapabilities.CashappPayments? = nil,
            cryptoPayments: Stripe.AccountCapabilities.CryptoPayments? = nil,
            epsPayments: Stripe.AccountCapabilities.EpsPayments? = nil,
            fpxPayments: Stripe.AccountCapabilities.FpxPayments? = nil,
            gbBankTransferPayments: Stripe.AccountCapabilities.GbBankTransferPayments? = nil,
            giropayPayments: Stripe.AccountCapabilities.GiropayPayments? = nil,
            grabpayPayments: Stripe.AccountCapabilities.GrabpayPayments? = nil,
            idealPayments: Stripe.AccountCapabilities.IdealPayments? = nil,
            indiaInternationalPayments: Stripe.AccountCapabilities.IndiaInternationalPayments? = nil,
            jcbPayments: Stripe.AccountCapabilities.JcbPayments? = nil,
            jpBankTransferPayments: Stripe.AccountCapabilities.JpBankTransferPayments? = nil,
            kakaoPayPayments: Stripe.AccountCapabilities.KakaoPayPayments? = nil,
            klarnaPayments: Stripe.AccountCapabilities.KlarnaPayments? = nil,
            konbiniPayments: Stripe.AccountCapabilities.KonbiniPayments? = nil,
            krCardPayments: Stripe.AccountCapabilities.KrCardPayments? = nil,
            legacyPayments: Stripe.AccountCapabilities.LegacyPayments? = nil,
            linkPayments: Stripe.AccountCapabilities.LinkPayments? = nil,
            mbWayPayments: Stripe.AccountCapabilities.MbWayPayments? = nil,
            mobilepayPayments: Stripe.AccountCapabilities.MobilepayPayments? = nil,
            multibancoPayments: Stripe.AccountCapabilities.MultibancoPayments? = nil,
            mxBankTransferPayments: Stripe.AccountCapabilities.MxBankTransferPayments? = nil,
            naverPayPayments: Stripe.AccountCapabilities.NaverPayPayments? = nil,
            nzBankAccountBecsDebitPayments: Stripe.AccountCapabilities.NzBankAccountBecsDebitPayments? = nil,
            oxxoPayments: Stripe.AccountCapabilities.OxxoPayments? = nil,
            p24Payments: Stripe.AccountCapabilities.P24Payments? = nil,
            payByBankPayments: Stripe.AccountCapabilities.PayByBankPayments? = nil,
            paycoPayments: Stripe.AccountCapabilities.PaycoPayments? = nil,
            paynowPayments: Stripe.AccountCapabilities.PaynowPayments? = nil,
            paypayPayments: Stripe.AccountCapabilities.PaypayPayments? = nil,
            paytoPayments: Stripe.AccountCapabilities.PaytoPayments? = nil,
            pixPayments: Stripe.AccountCapabilities.PixPayments? = nil,
            promptpayPayments: Stripe.AccountCapabilities.PromptpayPayments? = nil,
            revolutPayPayments: Stripe.AccountCapabilities.RevolutPayPayments? = nil,
            samsungPayPayments: Stripe.AccountCapabilities.SamsungPayPayments? = nil,
            satispayPayments: Stripe.AccountCapabilities.SatispayPayments? = nil,
            scalapayPayments: Stripe.AccountCapabilities.ScalapayPayments? = nil,
            sepaBankTransferPayments: Stripe.AccountCapabilities.SepaBankTransferPayments? = nil,
            sepaDebitPayments: Stripe.AccountCapabilities.SepaDebitPayments? = nil,
            sequraPayments: Stripe.AccountCapabilities.SequraPayments? = nil,
            sofortPayments: Stripe.AccountCapabilities.SofortPayments? = nil,
            sunbitPayments: Stripe.AccountCapabilities.SunbitPayments? = nil,
            swishPayments: Stripe.AccountCapabilities.SwishPayments? = nil,
            taxReportingUs1099K: Stripe.AccountCapabilities.TaxReportingUs1099K? = nil,
            taxReportingUs1099Misc: Stripe.AccountCapabilities.TaxReportingUs1099Misc? = nil,
            transfers: Stripe.AccountCapabilities.Transfers? = nil,
            treasury: Stripe.AccountCapabilities.Treasury? = nil,
            twintPayments: Stripe.AccountCapabilities.TwintPayments? = nil,
            upiPayments: Stripe.AccountCapabilities.UpiPayments? = nil,
            usBankAccountAchPayments: Stripe.AccountCapabilities.UsBankAccountAchPayments? = nil,
            usBankTransferPayments: Stripe.AccountCapabilities.UsBankTransferPayments? = nil,
            vippsPayments: Stripe.AccountCapabilities.VippsPayments? = nil,
            weroPayments: Stripe.AccountCapabilities.WeroPayments? = nil,
            zipPayments: Stripe.AccountCapabilities.ZipPayments? = nil
        ) {
            self.acssDebitPayments = acssDebitPayments
            self.affirmPayments = affirmPayments
            self.afterpayClearpayPayments = afterpayClearpayPayments
            self.almaPayments = almaPayments
            self.amazonPayPayments = amazonPayPayments
            self.appDistribution = appDistribution
            self.auBecsDebitPayments = auBecsDebitPayments
            self.bacsDebitPayments = bacsDebitPayments
            self.bancontactPayments = bancontactPayments
            self.bankTransferPayments = bankTransferPayments
            self.billiePayments = billiePayments
            self.bizumPayments = bizumPayments
            self.blikPayments = blikPayments
            self.blikRecurringPayments = blikRecurringPayments
            self.boletoPayments = boletoPayments
            self.cardIssuing = cardIssuing
            self.cardPayments = cardPayments
            self.cartesBancairesPayments = cartesBancairesPayments
            self.cashappPayments = cashappPayments
            self.cryptoPayments = cryptoPayments
            self.epsPayments = epsPayments
            self.fpxPayments = fpxPayments
            self.gbBankTransferPayments = gbBankTransferPayments
            self.giropayPayments = giropayPayments
            self.grabpayPayments = grabpayPayments
            self.idealPayments = idealPayments
            self.indiaInternationalPayments = indiaInternationalPayments
            self.jcbPayments = jcbPayments
            self.jpBankTransferPayments = jpBankTransferPayments
            self.kakaoPayPayments = kakaoPayPayments
            self.klarnaPayments = klarnaPayments
            self.konbiniPayments = konbiniPayments
            self.krCardPayments = krCardPayments
            self.legacyPayments = legacyPayments
            self.linkPayments = linkPayments
            self.mbWayPayments = mbWayPayments
            self.mobilepayPayments = mobilepayPayments
            self.multibancoPayments = multibancoPayments
            self.mxBankTransferPayments = mxBankTransferPayments
            self.naverPayPayments = naverPayPayments
            self.nzBankAccountBecsDebitPayments = nzBankAccountBecsDebitPayments
            self.oxxoPayments = oxxoPayments
            self.p24Payments = p24Payments
            self.payByBankPayments = payByBankPayments
            self.paycoPayments = paycoPayments
            self.paynowPayments = paynowPayments
            self.paypayPayments = paypayPayments
            self.paytoPayments = paytoPayments
            self.pixPayments = pixPayments
            self.promptpayPayments = promptpayPayments
            self.revolutPayPayments = revolutPayPayments
            self.samsungPayPayments = samsungPayPayments
            self.satispayPayments = satispayPayments
            self.scalapayPayments = scalapayPayments
            self.sepaBankTransferPayments = sepaBankTransferPayments
            self.sepaDebitPayments = sepaDebitPayments
            self.sequraPayments = sequraPayments
            self.sofortPayments = sofortPayments
            self.sunbitPayments = sunbitPayments
            self.swishPayments = swishPayments
            self.taxReportingUs1099K = taxReportingUs1099K
            self.taxReportingUs1099Misc = taxReportingUs1099Misc
            self.transfers = transfers
            self.treasury = treasury
            self.twintPayments = twintPayments
            self.upiPayments = upiPayments
            self.usBankAccountAchPayments = usBankAccountAchPayments
            self.usBankTransferPayments = usBankTransferPayments
            self.vippsPayments = vippsPayments
            self.weroPayments = weroPayments
            self.zipPayments = zipPayments
        }
    }
}

extension Stripe.AccountCapabilities.AcssDebitPayments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountCapabilities.AffirmPayments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountCapabilities.AfterpayClearpayPayments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountCapabilities.AlmaPayments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountCapabilities.AmazonPayPayments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountCapabilities.AppDistribution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountCapabilities.AuBecsDebitPayments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountCapabilities.BacsDebitPayments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountCapabilities.BancontactPayments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountCapabilities.BankTransferPayments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountCapabilities.BilliePayments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountCapabilities.BizumPayments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountCapabilities.BlikPayments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountCapabilities.BlikRecurringPayments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountCapabilities.BoletoPayments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountCapabilities.CardIssuing {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountCapabilities.CardPayments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountCapabilities.CartesBancairesPayments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountCapabilities.CashappPayments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountCapabilities.CryptoPayments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountCapabilities.EpsPayments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountCapabilities.FpxPayments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountCapabilities.GbBankTransferPayments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountCapabilities.GiropayPayments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountCapabilities.GrabpayPayments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountCapabilities.IdealPayments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountCapabilities.IndiaInternationalPayments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountCapabilities.JcbPayments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountCapabilities.JpBankTransferPayments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountCapabilities.KakaoPayPayments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountCapabilities.KlarnaPayments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountCapabilities.KonbiniPayments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountCapabilities.KrCardPayments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountCapabilities.LegacyPayments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountCapabilities.LinkPayments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountCapabilities.MbWayPayments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountCapabilities.MobilepayPayments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountCapabilities.MultibancoPayments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountCapabilities.MxBankTransferPayments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountCapabilities.NaverPayPayments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountCapabilities.NzBankAccountBecsDebitPayments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountCapabilities.OxxoPayments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountCapabilities.P24Payments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountCapabilities.PayByBankPayments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountCapabilities.PaycoPayments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountCapabilities.PaynowPayments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountCapabilities.PaypayPayments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountCapabilities.PaytoPayments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountCapabilities.PixPayments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountCapabilities.PromptpayPayments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountCapabilities.RevolutPayPayments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountCapabilities.SamsungPayPayments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountCapabilities.SatispayPayments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountCapabilities.ScalapayPayments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountCapabilities.SepaBankTransferPayments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountCapabilities.SepaDebitPayments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountCapabilities.SequraPayments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountCapabilities.SofortPayments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountCapabilities.SunbitPayments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountCapabilities.SwishPayments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountCapabilities.TaxReportingUs1099K {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountCapabilities.TaxReportingUs1099Misc {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountCapabilities.Transfers {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountCapabilities.Treasury {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountCapabilities.TwintPayments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountCapabilities.UpiPayments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountCapabilities.UsBankAccountAchPayments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountCapabilities.UsBankTransferPayments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountCapabilities.VippsPayments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountCapabilities.WeroPayments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountCapabilities.ZipPayments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountCapabilities {
    public enum AcssDebitPayments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}

extension Stripe.AccountCapabilities {
    public enum AffirmPayments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}

extension Stripe.AccountCapabilities {
    public enum AfterpayClearpayPayments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}

extension Stripe.AccountCapabilities {
    public enum AlmaPayments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}

extension Stripe.AccountCapabilities {
    public enum AmazonPayPayments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}

extension Stripe.AccountCapabilities {
    public enum AppDistribution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}

extension Stripe.AccountCapabilities {
    public enum AuBecsDebitPayments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}

extension Stripe.AccountCapabilities {
    public enum BacsDebitPayments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}

extension Stripe.AccountCapabilities {
    public enum BancontactPayments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}

extension Stripe.AccountCapabilities {
    public enum BankTransferPayments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}

extension Stripe.AccountCapabilities {
    public enum BilliePayments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}

extension Stripe.AccountCapabilities {
    public enum BizumPayments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}

extension Stripe.AccountCapabilities {
    public enum BlikPayments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}

extension Stripe.AccountCapabilities {
    public enum BlikRecurringPayments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}

extension Stripe.AccountCapabilities {
    public enum BoletoPayments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}

extension Stripe.AccountCapabilities {
    public enum CardIssuing: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}

extension Stripe.AccountCapabilities {
    public enum CardPayments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}

extension Stripe.AccountCapabilities {
    public enum CartesBancairesPayments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}

extension Stripe.AccountCapabilities {
    public enum CashappPayments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}

extension Stripe.AccountCapabilities {
    public enum CryptoPayments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}

extension Stripe.AccountCapabilities {
    public enum EpsPayments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}

extension Stripe.AccountCapabilities {
    public enum FpxPayments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}

extension Stripe.AccountCapabilities {
    public enum GbBankTransferPayments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}

extension Stripe.AccountCapabilities {
    public enum GiropayPayments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}

extension Stripe.AccountCapabilities {
    public enum GrabpayPayments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}

extension Stripe.AccountCapabilities {
    public enum IdealPayments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}

extension Stripe.AccountCapabilities {
    public enum IndiaInternationalPayments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}

extension Stripe.AccountCapabilities {
    public enum JcbPayments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}

extension Stripe.AccountCapabilities {
    public enum JpBankTransferPayments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}

extension Stripe.AccountCapabilities {
    public enum KakaoPayPayments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}

extension Stripe.AccountCapabilities {
    public enum KlarnaPayments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}

extension Stripe.AccountCapabilities {
    public enum KonbiniPayments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}

extension Stripe.AccountCapabilities {
    public enum KrCardPayments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}

extension Stripe.AccountCapabilities {
    public enum LegacyPayments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}

extension Stripe.AccountCapabilities {
    public enum LinkPayments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}

extension Stripe.AccountCapabilities {
    public enum MbWayPayments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}

extension Stripe.AccountCapabilities {
    public enum MobilepayPayments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}

extension Stripe.AccountCapabilities {
    public enum MultibancoPayments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}

extension Stripe.AccountCapabilities {
    public enum MxBankTransferPayments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}

extension Stripe.AccountCapabilities {
    public enum NaverPayPayments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}

extension Stripe.AccountCapabilities {
    public enum NzBankAccountBecsDebitPayments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}

extension Stripe.AccountCapabilities {
    public enum OxxoPayments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}

extension Stripe.AccountCapabilities {
    public enum P24Payments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}

extension Stripe.AccountCapabilities {
    public enum PayByBankPayments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}

extension Stripe.AccountCapabilities {
    public enum PaycoPayments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}

extension Stripe.AccountCapabilities {
    public enum PaynowPayments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}

extension Stripe.AccountCapabilities {
    public enum PaypayPayments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}

extension Stripe.AccountCapabilities {
    public enum PaytoPayments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}

extension Stripe.AccountCapabilities {
    public enum PixPayments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}

extension Stripe.AccountCapabilities {
    public enum PromptpayPayments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}

extension Stripe.AccountCapabilities {
    public enum RevolutPayPayments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}

extension Stripe.AccountCapabilities {
    public enum SamsungPayPayments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}

extension Stripe.AccountCapabilities {
    public enum SatispayPayments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}

extension Stripe.AccountCapabilities {
    public enum ScalapayPayments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}

extension Stripe.AccountCapabilities {
    public enum SepaBankTransferPayments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}

extension Stripe.AccountCapabilities {
    public enum SepaDebitPayments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}

extension Stripe.AccountCapabilities {
    public enum SequraPayments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}

extension Stripe.AccountCapabilities {
    public enum SofortPayments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}

extension Stripe.AccountCapabilities {
    public enum SunbitPayments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}

extension Stripe.AccountCapabilities {
    public enum SwishPayments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}

extension Stripe.AccountCapabilities {
    public enum TaxReportingUs1099K: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}

extension Stripe.AccountCapabilities {
    public enum TaxReportingUs1099Misc: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}

extension Stripe.AccountCapabilities {
    public enum Transfers: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}

extension Stripe.AccountCapabilities {
    public enum Treasury: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}

extension Stripe.AccountCapabilities {
    public enum TwintPayments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}

extension Stripe.AccountCapabilities {
    public enum UpiPayments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}

extension Stripe.AccountCapabilities {
    public enum UsBankAccountAchPayments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}

extension Stripe.AccountCapabilities {
    public enum UsBankTransferPayments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}

extension Stripe.AccountCapabilities {
    public enum VippsPayments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}

extension Stripe.AccountCapabilities {
    public enum WeroPayments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}

extension Stripe.AccountCapabilities {
    public enum ZipPayments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}
