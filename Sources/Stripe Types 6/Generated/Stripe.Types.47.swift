public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentIntentPaymentMethodOptions: Hashable, Sendable, JSON.Coded {
        public var acssDebit: Stripe.PaymentIntentPaymentMethodOptions.AcssDebit?
        public var affirm: Stripe.PaymentIntentPaymentMethodOptions.Affirm?
        public var afterpayClearpay: Stripe.PaymentIntentPaymentMethodOptions.AfterpayClearpay?
        public var alipay: Stripe.PaymentIntentPaymentMethodOptions.Alipay?
        public var alma: Stripe.PaymentIntentPaymentMethodOptions.Alma?
        public var amazonPay: Stripe.PaymentIntentPaymentMethodOptions.AmazonPay?
        public var auBecsDebit: Stripe.PaymentIntentPaymentMethodOptions.AuBecsDebit?
        public var bacsDebit: Stripe.PaymentIntentPaymentMethodOptions.BacsDebit?
        public var bancontact: Stripe.PaymentIntentPaymentMethodOptions.Bancontact?
        public var billie: Stripe.PaymentIntentPaymentMethodOptions.Billie?
        public var bizum: Stripe.PaymentIntentPaymentMethodOptions.Bizum?
        public var blik: Stripe.PaymentIntentPaymentMethodOptions.Blik?
        public var boleto: Stripe.PaymentIntentPaymentMethodOptions.Boleto?
        public var card: Stripe.PaymentIntentPaymentMethodOptions.Card?
        public var cardPresent: Stripe.PaymentIntentPaymentMethodOptions.CardPresent?
        public var cashapp: Stripe.PaymentIntentPaymentMethodOptions.Cashapp?
        public var crypto: Stripe.PaymentIntentPaymentMethodOptions.Crypto?
        public var customerBalance: Stripe.PaymentIntentPaymentMethodOptions.CustomerBalance?
        public var eps: Stripe.PaymentIntentPaymentMethodOptions.Eps?
        public var fpx: Stripe.PaymentIntentPaymentMethodOptions.Fpx?
        public var giropay: Stripe.PaymentIntentPaymentMethodOptions.Giropay?
        public var grabpay: Stripe.PaymentIntentPaymentMethodOptions.Grabpay?
        public var ideal: Stripe.PaymentIntentPaymentMethodOptions.Ideal?
        public var interacPresent: Stripe.PaymentIntentPaymentMethodOptions.InteracPresent?
        public var kakaoPay: Stripe.PaymentIntentPaymentMethodOptions.KakaoPay?
        public var klarna: Stripe.PaymentIntentPaymentMethodOptions.Klarna?
        public var konbini: Stripe.PaymentIntentPaymentMethodOptions.Konbini?
        public var krCard: Stripe.PaymentIntentPaymentMethodOptions.KrCard?
        public var link: Stripe.PaymentIntentPaymentMethodOptions.Link?
        public var mbWay: Stripe.PaymentIntentPaymentMethodOptions.MbWay?
        public var mobilepay: Stripe.PaymentIntentPaymentMethodOptions.Mobilepay?
        public var multibanco: Stripe.PaymentIntentPaymentMethodOptions.Multibanco?
        public var naverPay: Stripe.PaymentIntentPaymentMethodOptions.NaverPay?
        public var nzBankAccount: Stripe.PaymentIntentPaymentMethodOptions.NzBankAccount?
        public var oxxo: Stripe.PaymentIntentPaymentMethodOptions.Oxxo?
        public var p24: Stripe.PaymentIntentPaymentMethodOptions.P24?
        public var payByBank: Stripe.PaymentIntentPaymentMethodOptions.PayByBank?
        public var payco: Stripe.PaymentIntentPaymentMethodOptions.Payco?
        public var paynow: Stripe.PaymentIntentPaymentMethodOptions.Paynow?
        public var paypal: Stripe.PaymentIntentPaymentMethodOptions.Paypal?
        public var paypay: Stripe.PaymentIntentPaymentMethodOptions.Paypay?
        public var payto: Stripe.PaymentIntentPaymentMethodOptions.Payto?
        public var pix: Stripe.PaymentIntentPaymentMethodOptions.Pix?
        public var promptpay: Stripe.PaymentIntentPaymentMethodOptions.Promptpay?
        public var revolutPay: Stripe.PaymentIntentPaymentMethodOptions.RevolutPay?
        public var samsungPay: Stripe.PaymentIntentPaymentMethodOptions.SamsungPay?
        public var satispay: Stripe.PaymentIntentPaymentMethodOptions.Satispay?
        public var scalapay: Stripe.PaymentIntentPaymentMethodOptions.Scalapay?
        public var sepaDebit: Stripe.PaymentIntentPaymentMethodOptions.SepaDebit?
        public var sequra: Stripe.PaymentIntentPaymentMethodOptions.Sequra?
        public var sofort: Stripe.PaymentIntentPaymentMethodOptions.Sofort?
        public var sunbit: Stripe.PaymentIntentPaymentMethodOptions.Sunbit?
        public var swish: Stripe.PaymentIntentPaymentMethodOptions.Swish?
        public var twint: Stripe.PaymentIntentPaymentMethodOptions.Twint?
        public var upi: Stripe.PaymentIntentPaymentMethodOptions.Upi?
        public var usBankAccount: Stripe.PaymentIntentPaymentMethodOptions.UsBankAccount?
        public var wechatPay: Stripe.PaymentIntentPaymentMethodOptions.WechatPay?
        public var wero: Stripe.PaymentIntentPaymentMethodOptions.Wero?
        public var zip: Stripe.PaymentIntentPaymentMethodOptions.Zip?

        @inline(never)
        public init(
            acssDebit: Stripe.PaymentIntentPaymentMethodOptions.AcssDebit? = nil,
            affirm: Stripe.PaymentIntentPaymentMethodOptions.Affirm? = nil,
            afterpayClearpay: Stripe.PaymentIntentPaymentMethodOptions.AfterpayClearpay? = nil,
            alipay: Stripe.PaymentIntentPaymentMethodOptions.Alipay? = nil,
            alma: Stripe.PaymentIntentPaymentMethodOptions.Alma? = nil,
            amazonPay: Stripe.PaymentIntentPaymentMethodOptions.AmazonPay? = nil,
            auBecsDebit: Stripe.PaymentIntentPaymentMethodOptions.AuBecsDebit? = nil,
            bacsDebit: Stripe.PaymentIntentPaymentMethodOptions.BacsDebit? = nil,
            bancontact: Stripe.PaymentIntentPaymentMethodOptions.Bancontact? = nil,
            billie: Stripe.PaymentIntentPaymentMethodOptions.Billie? = nil,
            bizum: Stripe.PaymentIntentPaymentMethodOptions.Bizum? = nil,
            blik: Stripe.PaymentIntentPaymentMethodOptions.Blik? = nil,
            boleto: Stripe.PaymentIntentPaymentMethodOptions.Boleto? = nil,
            card: Stripe.PaymentIntentPaymentMethodOptions.Card? = nil,
            cardPresent: Stripe.PaymentIntentPaymentMethodOptions.CardPresent? = nil,
            cashapp: Stripe.PaymentIntentPaymentMethodOptions.Cashapp? = nil,
            crypto: Stripe.PaymentIntentPaymentMethodOptions.Crypto? = nil,
            customerBalance: Stripe.PaymentIntentPaymentMethodOptions.CustomerBalance? = nil,
            eps: Stripe.PaymentIntentPaymentMethodOptions.Eps? = nil,
            fpx: Stripe.PaymentIntentPaymentMethodOptions.Fpx? = nil,
            giropay: Stripe.PaymentIntentPaymentMethodOptions.Giropay? = nil,
            grabpay: Stripe.PaymentIntentPaymentMethodOptions.Grabpay? = nil,
            ideal: Stripe.PaymentIntentPaymentMethodOptions.Ideal? = nil,
            interacPresent: Stripe.PaymentIntentPaymentMethodOptions.InteracPresent? = nil,
            kakaoPay: Stripe.PaymentIntentPaymentMethodOptions.KakaoPay? = nil,
            klarna: Stripe.PaymentIntentPaymentMethodOptions.Klarna? = nil,
            konbini: Stripe.PaymentIntentPaymentMethodOptions.Konbini? = nil,
            krCard: Stripe.PaymentIntentPaymentMethodOptions.KrCard? = nil,
            link: Stripe.PaymentIntentPaymentMethodOptions.Link? = nil,
            mbWay: Stripe.PaymentIntentPaymentMethodOptions.MbWay? = nil,
            mobilepay: Stripe.PaymentIntentPaymentMethodOptions.Mobilepay? = nil,
            multibanco: Stripe.PaymentIntentPaymentMethodOptions.Multibanco? = nil,
            naverPay: Stripe.PaymentIntentPaymentMethodOptions.NaverPay? = nil,
            nzBankAccount: Stripe.PaymentIntentPaymentMethodOptions.NzBankAccount? = nil,
            oxxo: Stripe.PaymentIntentPaymentMethodOptions.Oxxo? = nil,
            p24: Stripe.PaymentIntentPaymentMethodOptions.P24? = nil,
            payByBank: Stripe.PaymentIntentPaymentMethodOptions.PayByBank? = nil,
            payco: Stripe.PaymentIntentPaymentMethodOptions.Payco? = nil,
            paynow: Stripe.PaymentIntentPaymentMethodOptions.Paynow? = nil,
            paypal: Stripe.PaymentIntentPaymentMethodOptions.Paypal? = nil,
            paypay: Stripe.PaymentIntentPaymentMethodOptions.Paypay? = nil,
            payto: Stripe.PaymentIntentPaymentMethodOptions.Payto? = nil,
            pix: Stripe.PaymentIntentPaymentMethodOptions.Pix? = nil,
            promptpay: Stripe.PaymentIntentPaymentMethodOptions.Promptpay? = nil,
            revolutPay: Stripe.PaymentIntentPaymentMethodOptions.RevolutPay? = nil,
            samsungPay: Stripe.PaymentIntentPaymentMethodOptions.SamsungPay? = nil,
            satispay: Stripe.PaymentIntentPaymentMethodOptions.Satispay? = nil,
            scalapay: Stripe.PaymentIntentPaymentMethodOptions.Scalapay? = nil,
            sepaDebit: Stripe.PaymentIntentPaymentMethodOptions.SepaDebit? = nil,
            sequra: Stripe.PaymentIntentPaymentMethodOptions.Sequra? = nil,
            sofort: Stripe.PaymentIntentPaymentMethodOptions.Sofort? = nil,
            sunbit: Stripe.PaymentIntentPaymentMethodOptions.Sunbit? = nil,
            swish: Stripe.PaymentIntentPaymentMethodOptions.Swish? = nil,
            twint: Stripe.PaymentIntentPaymentMethodOptions.Twint? = nil,
            upi: Stripe.PaymentIntentPaymentMethodOptions.Upi? = nil,
            usBankAccount: Stripe.PaymentIntentPaymentMethodOptions.UsBankAccount? = nil,
            wechatPay: Stripe.PaymentIntentPaymentMethodOptions.WechatPay? = nil,
            wero: Stripe.PaymentIntentPaymentMethodOptions.Wero? = nil,
            zip: Stripe.PaymentIntentPaymentMethodOptions.Zip? = nil
        ) {
            self.acssDebit = acssDebit
            self.affirm = affirm
            self.afterpayClearpay = afterpayClearpay
            self.alipay = alipay
            self.alma = alma
            self.amazonPay = amazonPay
            self.auBecsDebit = auBecsDebit
            self.bacsDebit = bacsDebit
            self.bancontact = bancontact
            self.billie = billie
            self.bizum = bizum
            self.blik = blik
            self.boleto = boleto
            self.card = card
            self.cardPresent = cardPresent
            self.cashapp = cashapp
            self.crypto = crypto
            self.customerBalance = customerBalance
            self.eps = eps
            self.fpx = fpx
            self.giropay = giropay
            self.grabpay = grabpay
            self.ideal = ideal
            self.interacPresent = interacPresent
            self.kakaoPay = kakaoPay
            self.klarna = klarna
            self.konbini = konbini
            self.krCard = krCard
            self.link = link
            self.mbWay = mbWay
            self.mobilepay = mobilepay
            self.multibanco = multibanco
            self.naverPay = naverPay
            self.nzBankAccount = nzBankAccount
            self.oxxo = oxxo
            self.p24 = p24
            self.payByBank = payByBank
            self.payco = payco
            self.paynow = paynow
            self.paypal = paypal
            self.paypay = paypay
            self.payto = payto
            self.pix = pix
            self.promptpay = promptpay
            self.revolutPay = revolutPay
            self.samsungPay = samsungPay
            self.satispay = satispay
            self.scalapay = scalapay
            self.sepaDebit = sepaDebit
            self.sequra = sequra
            self.sofort = sofort
            self.sunbit = sunbit
            self.swish = swish
            self.twint = twint
            self.upi = upi
            self.usBankAccount = usBankAccount
            self.wechatPay = wechatPay
            self.wero = wero
            self.zip = zip
        }
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions.AcssDebit {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .paymentIntentPaymentMethodOptionsAcssDebit(try Stripe.PaymentIntentPaymentMethodOptionsAcssDebit.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .paymentIntentTypeSpecificPaymentMethodOptionsClient(try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .paymentIntentPaymentMethodOptionsAcssDebit(let value): try Stripe.PaymentIntentPaymentMethodOptionsAcssDebit.coder.json(value)
                case .paymentIntentTypeSpecificPaymentMethodOptionsClient(let value): try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions.Affirm {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .paymentMethodOptionsAffirm(try Stripe.PaymentMethodOptionsAffirm.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .paymentIntentTypeSpecificPaymentMethodOptionsClient(try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .paymentMethodOptionsAffirm(let value): try Stripe.PaymentMethodOptionsAffirm.coder.json(value)
                case .paymentIntentTypeSpecificPaymentMethodOptionsClient(let value): try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions.AfterpayClearpay {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .paymentMethodOptionsAfterpayClearpay(try Stripe.PaymentMethodOptionsAfterpayClearpay.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .paymentIntentTypeSpecificPaymentMethodOptionsClient(try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .paymentMethodOptionsAfterpayClearpay(let value): try Stripe.PaymentMethodOptionsAfterpayClearpay.coder.json(value)
                case .paymentIntentTypeSpecificPaymentMethodOptionsClient(let value): try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions.Alipay {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .paymentMethodOptionsAlipay(try Stripe.PaymentMethodOptionsAlipay.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .paymentIntentTypeSpecificPaymentMethodOptionsClient(try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .paymentMethodOptionsAlipay(let value): try Stripe.PaymentMethodOptionsAlipay.coder.json(value)
                case .paymentIntentTypeSpecificPaymentMethodOptionsClient(let value): try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions.Alma {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .paymentMethodOptionsAlma(try Stripe.PaymentMethodOptionsAlma.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .paymentIntentTypeSpecificPaymentMethodOptionsClient(try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .paymentMethodOptionsAlma(let value): try Stripe.PaymentMethodOptionsAlma.coder.json(value)
                case .paymentIntentTypeSpecificPaymentMethodOptionsClient(let value): try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions.AmazonPay {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .paymentMethodOptionsAmazonPay(try Stripe.PaymentMethodOptionsAmazonPay.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .paymentIntentTypeSpecificPaymentMethodOptionsClient(try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .paymentMethodOptionsAmazonPay(let value): try Stripe.PaymentMethodOptionsAmazonPay.coder.json(value)
                case .paymentIntentTypeSpecificPaymentMethodOptionsClient(let value): try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions.AuBecsDebit {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .paymentIntentPaymentMethodOptionsAuBecsDebit(try Stripe.PaymentIntentPaymentMethodOptionsAuBecsDebit.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .paymentIntentTypeSpecificPaymentMethodOptionsClient(try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .paymentIntentPaymentMethodOptionsAuBecsDebit(let value): try Stripe.PaymentIntentPaymentMethodOptionsAuBecsDebit.coder.json(value)
                case .paymentIntentTypeSpecificPaymentMethodOptionsClient(let value): try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions.BacsDebit {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .paymentIntentPaymentMethodOptionsBacsDebit(try Stripe.PaymentIntentPaymentMethodOptionsBacsDebit.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .paymentIntentTypeSpecificPaymentMethodOptionsClient(try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .paymentIntentPaymentMethodOptionsBacsDebit(let value): try Stripe.PaymentIntentPaymentMethodOptionsBacsDebit.coder.json(value)
                case .paymentIntentTypeSpecificPaymentMethodOptionsClient(let value): try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions.Bancontact {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Stripe.has(json, ["preferred_language"]) { return .paymentMethodOptionsBancontact(try Stripe.PaymentMethodOptionsBancontact.coder.parse(json: json)) }
                if json.isObject { return .paymentIntentTypeSpecificPaymentMethodOptionsClient(try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .paymentMethodOptionsBancontact(let value): try Stripe.PaymentMethodOptionsBancontact.coder.json(value)
                case .paymentIntentTypeSpecificPaymentMethodOptionsClient(let value): try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions.Billie {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .paymentMethodOptionsBillie(try Stripe.PaymentMethodOptionsBillie.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .paymentIntentTypeSpecificPaymentMethodOptionsClient(try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .paymentMethodOptionsBillie(let value): try Stripe.PaymentMethodOptionsBillie.coder.json(value)
                case .paymentIntentTypeSpecificPaymentMethodOptionsClient(let value): try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions.Bizum {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .paymentMethodOptionsBizum(try JSON.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .paymentIntentTypeSpecificPaymentMethodOptionsClient(try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .paymentMethodOptionsBizum(let value): try JSON.coder.json(value)
                case .paymentIntentTypeSpecificPaymentMethodOptionsClient(let value): try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions.Blik {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .paymentIntentPaymentMethodOptionsBlik(try Stripe.PaymentIntentPaymentMethodOptionsBlik.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .paymentIntentTypeSpecificPaymentMethodOptionsClient(try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .paymentIntentPaymentMethodOptionsBlik(let value): try Stripe.PaymentIntentPaymentMethodOptionsBlik.coder.json(value)
                case .paymentIntentTypeSpecificPaymentMethodOptionsClient(let value): try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions.Boleto {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Stripe.has(json, ["expires_after_days"]) { return .paymentMethodOptionsBoleto(try Stripe.PaymentMethodOptionsBoleto.coder.parse(json: json)) }
                if json.isObject { return .paymentIntentTypeSpecificPaymentMethodOptionsClient(try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .paymentMethodOptionsBoleto(let value): try Stripe.PaymentMethodOptionsBoleto.coder.json(value)
                case .paymentIntentTypeSpecificPaymentMethodOptionsClient(let value): try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions.Card {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .paymentIntentPaymentMethodOptionsCard(try Stripe.PaymentIntentPaymentMethodOptionsCard.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .paymentIntentTypeSpecificPaymentMethodOptionsClient(try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .paymentIntentPaymentMethodOptionsCard(let value): try Stripe.PaymentIntentPaymentMethodOptionsCard.coder.json(value)
                case .paymentIntentTypeSpecificPaymentMethodOptionsClient(let value): try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions.CardPresent {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .paymentMethodOptionsCardPresent(try Stripe.PaymentMethodOptionsCardPresent.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .paymentIntentTypeSpecificPaymentMethodOptionsClient(try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .paymentMethodOptionsCardPresent(let value): try Stripe.PaymentMethodOptionsCardPresent.coder.json(value)
                case .paymentIntentTypeSpecificPaymentMethodOptionsClient(let value): try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions.Cashapp {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .paymentMethodOptionsCashapp(try Stripe.PaymentMethodOptionsCashapp.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .paymentIntentTypeSpecificPaymentMethodOptionsClient(try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .paymentMethodOptionsCashapp(let value): try Stripe.PaymentMethodOptionsCashapp.coder.json(value)
                case .paymentIntentTypeSpecificPaymentMethodOptionsClient(let value): try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions.Crypto {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .paymentMethodOptionsCrypto(try Stripe.PaymentMethodOptionsCrypto.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .paymentIntentTypeSpecificPaymentMethodOptionsClient(try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .paymentMethodOptionsCrypto(let value): try Stripe.PaymentMethodOptionsCrypto.coder.json(value)
                case .paymentIntentTypeSpecificPaymentMethodOptionsClient(let value): try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions.CustomerBalance {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .paymentMethodOptionsCustomerBalance(try Stripe.PaymentMethodOptionsCustomerBalance.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .paymentIntentTypeSpecificPaymentMethodOptionsClient(try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .paymentMethodOptionsCustomerBalance(let value): try Stripe.PaymentMethodOptionsCustomerBalance.coder.json(value)
                case .paymentIntentTypeSpecificPaymentMethodOptionsClient(let value): try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions.Eps {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .paymentIntentPaymentMethodOptionsEps(try Stripe.PaymentIntentPaymentMethodOptionsEps.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .paymentIntentTypeSpecificPaymentMethodOptionsClient(try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .paymentIntentPaymentMethodOptionsEps(let value): try Stripe.PaymentIntentPaymentMethodOptionsEps.coder.json(value)
                case .paymentIntentTypeSpecificPaymentMethodOptionsClient(let value): try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions.Fpx {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .paymentMethodOptionsFpx(try Stripe.PaymentMethodOptionsFpx.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .paymentIntentTypeSpecificPaymentMethodOptionsClient(try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .paymentMethodOptionsFpx(let value): try Stripe.PaymentMethodOptionsFpx.coder.json(value)
                case .paymentIntentTypeSpecificPaymentMethodOptionsClient(let value): try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions.Giropay {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .paymentMethodOptionsGiropay(try Stripe.PaymentMethodOptionsGiropay.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .paymentIntentTypeSpecificPaymentMethodOptionsClient(try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .paymentMethodOptionsGiropay(let value): try Stripe.PaymentMethodOptionsGiropay.coder.json(value)
                case .paymentIntentTypeSpecificPaymentMethodOptionsClient(let value): try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions.Grabpay {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .paymentMethodOptionsGrabpay(try Stripe.PaymentMethodOptionsGrabpay.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .paymentIntentTypeSpecificPaymentMethodOptionsClient(try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .paymentMethodOptionsGrabpay(let value): try Stripe.PaymentMethodOptionsGrabpay.coder.json(value)
                case .paymentIntentTypeSpecificPaymentMethodOptionsClient(let value): try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions.Ideal {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .paymentMethodOptionsIdeal(try Stripe.PaymentMethodOptionsIdeal.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .paymentIntentTypeSpecificPaymentMethodOptionsClient(try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .paymentMethodOptionsIdeal(let value): try Stripe.PaymentMethodOptionsIdeal.coder.json(value)
                case .paymentIntentTypeSpecificPaymentMethodOptionsClient(let value): try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions.InteracPresent {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .paymentMethodOptionsInteracPresent(try JSON.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .paymentIntentTypeSpecificPaymentMethodOptionsClient(try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .paymentMethodOptionsInteracPresent(let value): try JSON.coder.json(value)
                case .paymentIntentTypeSpecificPaymentMethodOptionsClient(let value): try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions.KakaoPay {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .paymentFlowsPrivatePaymentMethodsKakaoPayPaymentMethodOptions(try Stripe.PaymentFlowsPrivatePaymentMethodsKakaoPayPaymentMethodOptions.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .paymentIntentTypeSpecificPaymentMethodOptionsClient(try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .paymentFlowsPrivatePaymentMethodsKakaoPayPaymentMethodOptions(let value): try Stripe.PaymentFlowsPrivatePaymentMethodsKakaoPayPaymentMethodOptions.coder.json(value)
                case .paymentIntentTypeSpecificPaymentMethodOptionsClient(let value): try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions.Klarna {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .paymentMethodOptionsKlarna(try Stripe.PaymentMethodOptionsKlarna.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .paymentIntentTypeSpecificPaymentMethodOptionsClient(try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .paymentMethodOptionsKlarna(let value): try Stripe.PaymentMethodOptionsKlarna.coder.json(value)
                case .paymentIntentTypeSpecificPaymentMethodOptionsClient(let value): try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions.Konbini {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .paymentMethodOptionsKonbini(try Stripe.PaymentMethodOptionsKonbini.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .paymentIntentTypeSpecificPaymentMethodOptionsClient(try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .paymentMethodOptionsKonbini(let value): try Stripe.PaymentMethodOptionsKonbini.coder.json(value)
                case .paymentIntentTypeSpecificPaymentMethodOptionsClient(let value): try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions.KrCard {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .paymentMethodOptionsKrCard(try Stripe.PaymentMethodOptionsKrCard.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .paymentIntentTypeSpecificPaymentMethodOptionsClient(try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .paymentMethodOptionsKrCard(let value): try Stripe.PaymentMethodOptionsKrCard.coder.json(value)
                case .paymentIntentTypeSpecificPaymentMethodOptionsClient(let value): try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions.Link {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .paymentIntentPaymentMethodOptionsLink(try Stripe.PaymentIntentPaymentMethodOptionsLink.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .paymentIntentTypeSpecificPaymentMethodOptionsClient(try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .paymentIntentPaymentMethodOptionsLink(let value): try Stripe.PaymentIntentPaymentMethodOptionsLink.coder.json(value)
                case .paymentIntentTypeSpecificPaymentMethodOptionsClient(let value): try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions.MbWay {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .paymentMethodOptionsMbWay(try Stripe.PaymentMethodOptionsMbWay.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .paymentIntentTypeSpecificPaymentMethodOptionsClient(try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .paymentMethodOptionsMbWay(let value): try Stripe.PaymentMethodOptionsMbWay.coder.json(value)
                case .paymentIntentTypeSpecificPaymentMethodOptionsClient(let value): try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions.Mobilepay {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .paymentIntentPaymentMethodOptionsMobilepay(try Stripe.PaymentIntentPaymentMethodOptionsMobilepay.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .paymentIntentTypeSpecificPaymentMethodOptionsClient(try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .paymentIntentPaymentMethodOptionsMobilepay(let value): try Stripe.PaymentIntentPaymentMethodOptionsMobilepay.coder.json(value)
                case .paymentIntentTypeSpecificPaymentMethodOptionsClient(let value): try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions.Multibanco {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .paymentMethodOptionsMultibanco(try Stripe.PaymentMethodOptionsMultibanco.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .paymentIntentTypeSpecificPaymentMethodOptionsClient(try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .paymentMethodOptionsMultibanco(let value): try Stripe.PaymentMethodOptionsMultibanco.coder.json(value)
                case .paymentIntentTypeSpecificPaymentMethodOptionsClient(let value): try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions.NaverPay {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .paymentFlowsPrivatePaymentMethodsNaverPayPaymentMethodOptions(try Stripe.PaymentFlowsPrivatePaymentMethodsNaverPayPaymentMethodOptions.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .paymentIntentTypeSpecificPaymentMethodOptionsClient(try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .paymentFlowsPrivatePaymentMethodsNaverPayPaymentMethodOptions(let value): try Stripe.PaymentFlowsPrivatePaymentMethodsNaverPayPaymentMethodOptions.coder.json(value)
                case .paymentIntentTypeSpecificPaymentMethodOptionsClient(let value): try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions.NzBankAccount {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .paymentIntentPaymentMethodOptionsNzBankAccount(try Stripe.PaymentIntentPaymentMethodOptionsNzBankAccount.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .paymentIntentTypeSpecificPaymentMethodOptionsClient(try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .paymentIntentPaymentMethodOptionsNzBankAccount(let value): try Stripe.PaymentIntentPaymentMethodOptionsNzBankAccount.coder.json(value)
                case .paymentIntentTypeSpecificPaymentMethodOptionsClient(let value): try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions.Oxxo {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Stripe.has(json, ["expires_after_days"]) { return .paymentMethodOptionsOxxo(try Stripe.PaymentMethodOptionsOxxo.coder.parse(json: json)) }
                if json.isObject { return .paymentIntentTypeSpecificPaymentMethodOptionsClient(try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .paymentMethodOptionsOxxo(let value): try Stripe.PaymentMethodOptionsOxxo.coder.json(value)
                case .paymentIntentTypeSpecificPaymentMethodOptionsClient(let value): try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions.P24 {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .paymentMethodOptionsP24(try Stripe.PaymentMethodOptionsP24.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .paymentIntentTypeSpecificPaymentMethodOptionsClient(try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .paymentMethodOptionsP24(let value): try Stripe.PaymentMethodOptionsP24.coder.json(value)
                case .paymentIntentTypeSpecificPaymentMethodOptionsClient(let value): try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions.PayByBank {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .paymentMethodOptionsPayByBank(try JSON.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .paymentIntentTypeSpecificPaymentMethodOptionsClient(try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .paymentMethodOptionsPayByBank(let value): try JSON.coder.json(value)
                case .paymentIntentTypeSpecificPaymentMethodOptionsClient(let value): try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions.Payco {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .paymentFlowsPrivatePaymentMethodsPaycoPaymentMethodOptions(try Stripe.PaymentFlowsPrivatePaymentMethodsPaycoPaymentMethodOptions.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .paymentIntentTypeSpecificPaymentMethodOptionsClient(try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .paymentFlowsPrivatePaymentMethodsPaycoPaymentMethodOptions(let value): try Stripe.PaymentFlowsPrivatePaymentMethodsPaycoPaymentMethodOptions.coder.json(value)
                case .paymentIntentTypeSpecificPaymentMethodOptionsClient(let value): try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions.Paynow {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .paymentMethodOptionsPaynow(try Stripe.PaymentMethodOptionsPaynow.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .paymentIntentTypeSpecificPaymentMethodOptionsClient(try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .paymentMethodOptionsPaynow(let value): try Stripe.PaymentMethodOptionsPaynow.coder.json(value)
                case .paymentIntentTypeSpecificPaymentMethodOptionsClient(let value): try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions.Paypal {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .paymentMethodOptionsPaypal(try Stripe.PaymentMethodOptionsPaypal.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .paymentIntentTypeSpecificPaymentMethodOptionsClient(try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .paymentMethodOptionsPaypal(let value): try Stripe.PaymentMethodOptionsPaypal.coder.json(value)
                case .paymentIntentTypeSpecificPaymentMethodOptionsClient(let value): try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions.Paypay {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .paymentMethodOptionsPaypay(try JSON.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .paymentIntentTypeSpecificPaymentMethodOptionsClient(try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .paymentMethodOptionsPaypay(let value): try JSON.coder.json(value)
                case .paymentIntentTypeSpecificPaymentMethodOptionsClient(let value): try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions.Payto {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .paymentIntentPaymentMethodOptionsPayto(try Stripe.PaymentIntentPaymentMethodOptionsPayto.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .paymentIntentTypeSpecificPaymentMethodOptionsClient(try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .paymentIntentPaymentMethodOptionsPayto(let value): try Stripe.PaymentIntentPaymentMethodOptionsPayto.coder.json(value)
                case .paymentIntentTypeSpecificPaymentMethodOptionsClient(let value): try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions.Pix {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .paymentMethodOptionsPix(try Stripe.PaymentMethodOptionsPix.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .paymentIntentTypeSpecificPaymentMethodOptionsClient(try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .paymentMethodOptionsPix(let value): try Stripe.PaymentMethodOptionsPix.coder.json(value)
                case .paymentIntentTypeSpecificPaymentMethodOptionsClient(let value): try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions.Promptpay {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .paymentMethodOptionsPromptpay(try Stripe.PaymentMethodOptionsPromptpay.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .paymentIntentTypeSpecificPaymentMethodOptionsClient(try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .paymentMethodOptionsPromptpay(let value): try Stripe.PaymentMethodOptionsPromptpay.coder.json(value)
                case .paymentIntentTypeSpecificPaymentMethodOptionsClient(let value): try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions.RevolutPay {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .paymentMethodOptionsRevolutPay(try Stripe.PaymentMethodOptionsRevolutPay.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .paymentIntentTypeSpecificPaymentMethodOptionsClient(try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .paymentMethodOptionsRevolutPay(let value): try Stripe.PaymentMethodOptionsRevolutPay.coder.json(value)
                case .paymentIntentTypeSpecificPaymentMethodOptionsClient(let value): try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions.SamsungPay {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .paymentFlowsPrivatePaymentMethodsSamsungPayPaymentMethodOptions(try Stripe.PaymentFlowsPrivatePaymentMethodsSamsungPayPaymentMethodOptions.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .paymentIntentTypeSpecificPaymentMethodOptionsClient(try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .paymentFlowsPrivatePaymentMethodsSamsungPayPaymentMethodOptions(let value): try Stripe.PaymentFlowsPrivatePaymentMethodsSamsungPayPaymentMethodOptions.coder.json(value)
                case .paymentIntentTypeSpecificPaymentMethodOptionsClient(let value): try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions.Satispay {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .paymentMethodOptionsSatispay(try Stripe.PaymentMethodOptionsSatispay.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .paymentIntentTypeSpecificPaymentMethodOptionsClient(try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .paymentMethodOptionsSatispay(let value): try Stripe.PaymentMethodOptionsSatispay.coder.json(value)
                case .paymentIntentTypeSpecificPaymentMethodOptionsClient(let value): try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions.Scalapay {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .paymentMethodOptionsScalapay(try Stripe.PaymentMethodOptionsScalapay.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .paymentIntentTypeSpecificPaymentMethodOptionsClient(try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .paymentMethodOptionsScalapay(let value): try Stripe.PaymentMethodOptionsScalapay.coder.json(value)
                case .paymentIntentTypeSpecificPaymentMethodOptionsClient(let value): try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions.SepaDebit {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .paymentIntentPaymentMethodOptionsSepaDebit(try Stripe.PaymentIntentPaymentMethodOptionsSepaDebit.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .paymentIntentTypeSpecificPaymentMethodOptionsClient(try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .paymentIntentPaymentMethodOptionsSepaDebit(let value): try Stripe.PaymentIntentPaymentMethodOptionsSepaDebit.coder.json(value)
                case .paymentIntentTypeSpecificPaymentMethodOptionsClient(let value): try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions.Sequra {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .paymentMethodOptionsSequra(try Stripe.PaymentMethodOptionsSequra.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .paymentIntentTypeSpecificPaymentMethodOptionsClient(try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .paymentMethodOptionsSequra(let value): try Stripe.PaymentMethodOptionsSequra.coder.json(value)
                case .paymentIntentTypeSpecificPaymentMethodOptionsClient(let value): try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions.Sofort {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .paymentMethodOptionsSofort(try Stripe.PaymentMethodOptionsSofort.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .paymentIntentTypeSpecificPaymentMethodOptionsClient(try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .paymentMethodOptionsSofort(let value): try Stripe.PaymentMethodOptionsSofort.coder.json(value)
                case .paymentIntentTypeSpecificPaymentMethodOptionsClient(let value): try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions.Sunbit {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .paymentMethodOptionsSunbit(try Stripe.PaymentMethodOptionsSunbit.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .paymentIntentTypeSpecificPaymentMethodOptionsClient(try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .paymentMethodOptionsSunbit(let value): try Stripe.PaymentMethodOptionsSunbit.coder.json(value)
                case .paymentIntentTypeSpecificPaymentMethodOptionsClient(let value): try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions.Swish {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .paymentIntentPaymentMethodOptionsSwish(try Stripe.PaymentIntentPaymentMethodOptionsSwish.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .paymentIntentTypeSpecificPaymentMethodOptionsClient(try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .paymentIntentPaymentMethodOptionsSwish(let value): try Stripe.PaymentIntentPaymentMethodOptionsSwish.coder.json(value)
                case .paymentIntentTypeSpecificPaymentMethodOptionsClient(let value): try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions.Twint {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .paymentMethodOptionsTwint(try Stripe.PaymentMethodOptionsTwint.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .paymentIntentTypeSpecificPaymentMethodOptionsClient(try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .paymentMethodOptionsTwint(let value): try Stripe.PaymentMethodOptionsTwint.coder.json(value)
                case .paymentIntentTypeSpecificPaymentMethodOptionsClient(let value): try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions.Upi {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .paymentMethodOptionsUpi(try Stripe.PaymentMethodOptionsUpi.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .paymentIntentTypeSpecificPaymentMethodOptionsClient(try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .paymentMethodOptionsUpi(let value): try Stripe.PaymentMethodOptionsUpi.coder.json(value)
                case .paymentIntentTypeSpecificPaymentMethodOptionsClient(let value): try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions.UsBankAccount {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .paymentIntentPaymentMethodOptionsUsBankAccount(try Stripe.PaymentIntentPaymentMethodOptionsUsBankAccount.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .paymentIntentTypeSpecificPaymentMethodOptionsClient(try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .paymentIntentPaymentMethodOptionsUsBankAccount(let value): try Stripe.PaymentIntentPaymentMethodOptionsUsBankAccount.coder.json(value)
                case .paymentIntentTypeSpecificPaymentMethodOptionsClient(let value): try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions.WechatPay {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .paymentMethodOptionsWechatPay(try Stripe.PaymentMethodOptionsWechatPay.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .paymentIntentTypeSpecificPaymentMethodOptionsClient(try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .paymentMethodOptionsWechatPay(let value): try Stripe.PaymentMethodOptionsWechatPay.coder.json(value)
                case .paymentIntentTypeSpecificPaymentMethodOptionsClient(let value): try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions.Wero {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .paymentMethodOptionsWero(try Stripe.PaymentMethodOptionsWero.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .paymentIntentTypeSpecificPaymentMethodOptionsClient(try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .paymentMethodOptionsWero(let value): try Stripe.PaymentMethodOptionsWero.coder.json(value)
                case .paymentIntentTypeSpecificPaymentMethodOptionsClient(let value): try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions.Zip {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .paymentMethodOptionsZip(try Stripe.PaymentMethodOptionsZip.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .paymentIntentTypeSpecificPaymentMethodOptionsClient(try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .paymentMethodOptionsZip(let value): try Stripe.PaymentMethodOptionsZip.coder.json(value)
                case .paymentIntentTypeSpecificPaymentMethodOptionsClient(let value): try Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions {
    public enum AcssDebit: Hashable, Sendable, JSON.Coded {
        indirect case paymentIntentPaymentMethodOptionsAcssDebit(Stripe.PaymentIntentPaymentMethodOptionsAcssDebit)
        indirect case paymentIntentTypeSpecificPaymentMethodOptionsClient(Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient)
        case other(JSON)
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions {
    public enum Affirm: Hashable, Sendable, JSON.Coded {
        indirect case paymentMethodOptionsAffirm(Stripe.PaymentMethodOptionsAffirm)
        indirect case paymentIntentTypeSpecificPaymentMethodOptionsClient(Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient)
        case other(JSON)
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions {
    public enum AfterpayClearpay: Hashable, Sendable, JSON.Coded {
        indirect case paymentMethodOptionsAfterpayClearpay(Stripe.PaymentMethodOptionsAfterpayClearpay)
        indirect case paymentIntentTypeSpecificPaymentMethodOptionsClient(Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient)
        case other(JSON)
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions {
    public enum Alipay: Hashable, Sendable, JSON.Coded {
        indirect case paymentMethodOptionsAlipay(Stripe.PaymentMethodOptionsAlipay)
        indirect case paymentIntentTypeSpecificPaymentMethodOptionsClient(Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient)
        case other(JSON)
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions {
    public enum Alma: Hashable, Sendable, JSON.Coded {
        indirect case paymentMethodOptionsAlma(Stripe.PaymentMethodOptionsAlma)
        indirect case paymentIntentTypeSpecificPaymentMethodOptionsClient(Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient)
        case other(JSON)
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions {
    public enum AmazonPay: Hashable, Sendable, JSON.Coded {
        indirect case paymentMethodOptionsAmazonPay(Stripe.PaymentMethodOptionsAmazonPay)
        indirect case paymentIntentTypeSpecificPaymentMethodOptionsClient(Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient)
        case other(JSON)
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions {
    public enum AuBecsDebit: Hashable, Sendable, JSON.Coded {
        indirect case paymentIntentPaymentMethodOptionsAuBecsDebit(Stripe.PaymentIntentPaymentMethodOptionsAuBecsDebit)
        indirect case paymentIntentTypeSpecificPaymentMethodOptionsClient(Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient)
        case other(JSON)
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions {
    public enum BacsDebit: Hashable, Sendable, JSON.Coded {
        indirect case paymentIntentPaymentMethodOptionsBacsDebit(Stripe.PaymentIntentPaymentMethodOptionsBacsDebit)
        indirect case paymentIntentTypeSpecificPaymentMethodOptionsClient(Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient)
        case other(JSON)
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions {
    public enum Bancontact: Hashable, Sendable, JSON.Coded {
        indirect case paymentMethodOptionsBancontact(Stripe.PaymentMethodOptionsBancontact)
        indirect case paymentIntentTypeSpecificPaymentMethodOptionsClient(Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient)
        case other(JSON)
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions {
    public enum Billie: Hashable, Sendable, JSON.Coded {
        indirect case paymentMethodOptionsBillie(Stripe.PaymentMethodOptionsBillie)
        indirect case paymentIntentTypeSpecificPaymentMethodOptionsClient(Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient)
        case other(JSON)
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions {
    public enum Bizum: Hashable, Sendable, JSON.Coded {
        indirect case paymentMethodOptionsBizum(JSON)
        indirect case paymentIntentTypeSpecificPaymentMethodOptionsClient(Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient)
        case other(JSON)
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions {
    public enum Blik: Hashable, Sendable, JSON.Coded {
        indirect case paymentIntentPaymentMethodOptionsBlik(Stripe.PaymentIntentPaymentMethodOptionsBlik)
        indirect case paymentIntentTypeSpecificPaymentMethodOptionsClient(Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient)
        case other(JSON)
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions {
    public enum Boleto: Hashable, Sendable, JSON.Coded {
        indirect case paymentMethodOptionsBoleto(Stripe.PaymentMethodOptionsBoleto)
        indirect case paymentIntentTypeSpecificPaymentMethodOptionsClient(Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient)
        case other(JSON)
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions {
    public enum Card: Hashable, Sendable, JSON.Coded {
        indirect case paymentIntentPaymentMethodOptionsCard(Stripe.PaymentIntentPaymentMethodOptionsCard)
        indirect case paymentIntentTypeSpecificPaymentMethodOptionsClient(Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient)
        case other(JSON)
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions {
    public enum CardPresent: Hashable, Sendable, JSON.Coded {
        indirect case paymentMethodOptionsCardPresent(Stripe.PaymentMethodOptionsCardPresent)
        indirect case paymentIntentTypeSpecificPaymentMethodOptionsClient(Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient)
        case other(JSON)
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions {
    public enum Cashapp: Hashable, Sendable, JSON.Coded {
        indirect case paymentMethodOptionsCashapp(Stripe.PaymentMethodOptionsCashapp)
        indirect case paymentIntentTypeSpecificPaymentMethodOptionsClient(Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient)
        case other(JSON)
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions {
    public enum Crypto: Hashable, Sendable, JSON.Coded {
        indirect case paymentMethodOptionsCrypto(Stripe.PaymentMethodOptionsCrypto)
        indirect case paymentIntentTypeSpecificPaymentMethodOptionsClient(Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient)
        case other(JSON)
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions {
    public enum CustomerBalance: Hashable, Sendable, JSON.Coded {
        indirect case paymentMethodOptionsCustomerBalance(Stripe.PaymentMethodOptionsCustomerBalance)
        indirect case paymentIntentTypeSpecificPaymentMethodOptionsClient(Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient)
        case other(JSON)
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions {
    public enum Eps: Hashable, Sendable, JSON.Coded {
        indirect case paymentIntentPaymentMethodOptionsEps(Stripe.PaymentIntentPaymentMethodOptionsEps)
        indirect case paymentIntentTypeSpecificPaymentMethodOptionsClient(Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient)
        case other(JSON)
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions {
    public enum Fpx: Hashable, Sendable, JSON.Coded {
        indirect case paymentMethodOptionsFpx(Stripe.PaymentMethodOptionsFpx)
        indirect case paymentIntentTypeSpecificPaymentMethodOptionsClient(Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient)
        case other(JSON)
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions {
    public enum Giropay: Hashable, Sendable, JSON.Coded {
        indirect case paymentMethodOptionsGiropay(Stripe.PaymentMethodOptionsGiropay)
        indirect case paymentIntentTypeSpecificPaymentMethodOptionsClient(Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient)
        case other(JSON)
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions {
    public enum Grabpay: Hashable, Sendable, JSON.Coded {
        indirect case paymentMethodOptionsGrabpay(Stripe.PaymentMethodOptionsGrabpay)
        indirect case paymentIntentTypeSpecificPaymentMethodOptionsClient(Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient)
        case other(JSON)
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions {
    public enum Ideal: Hashable, Sendable, JSON.Coded {
        indirect case paymentMethodOptionsIdeal(Stripe.PaymentMethodOptionsIdeal)
        indirect case paymentIntentTypeSpecificPaymentMethodOptionsClient(Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient)
        case other(JSON)
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions {
    public enum InteracPresent: Hashable, Sendable, JSON.Coded {
        indirect case paymentMethodOptionsInteracPresent(JSON)
        indirect case paymentIntentTypeSpecificPaymentMethodOptionsClient(Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient)
        case other(JSON)
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions {
    public enum KakaoPay: Hashable, Sendable, JSON.Coded {
        indirect case paymentFlowsPrivatePaymentMethodsKakaoPayPaymentMethodOptions(Stripe.PaymentFlowsPrivatePaymentMethodsKakaoPayPaymentMethodOptions)
        indirect case paymentIntentTypeSpecificPaymentMethodOptionsClient(Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient)
        case other(JSON)
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions {
    public enum Klarna: Hashable, Sendable, JSON.Coded {
        indirect case paymentMethodOptionsKlarna(Stripe.PaymentMethodOptionsKlarna)
        indirect case paymentIntentTypeSpecificPaymentMethodOptionsClient(Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient)
        case other(JSON)
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions {
    public enum Konbini: Hashable, Sendable, JSON.Coded {
        indirect case paymentMethodOptionsKonbini(Stripe.PaymentMethodOptionsKonbini)
        indirect case paymentIntentTypeSpecificPaymentMethodOptionsClient(Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient)
        case other(JSON)
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions {
    public enum KrCard: Hashable, Sendable, JSON.Coded {
        indirect case paymentMethodOptionsKrCard(Stripe.PaymentMethodOptionsKrCard)
        indirect case paymentIntentTypeSpecificPaymentMethodOptionsClient(Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient)
        case other(JSON)
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions {
    public enum Link: Hashable, Sendable, JSON.Coded {
        indirect case paymentIntentPaymentMethodOptionsLink(Stripe.PaymentIntentPaymentMethodOptionsLink)
        indirect case paymentIntentTypeSpecificPaymentMethodOptionsClient(Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient)
        case other(JSON)
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions {
    public enum MbWay: Hashable, Sendable, JSON.Coded {
        indirect case paymentMethodOptionsMbWay(Stripe.PaymentMethodOptionsMbWay)
        indirect case paymentIntentTypeSpecificPaymentMethodOptionsClient(Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient)
        case other(JSON)
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions {
    public enum Mobilepay: Hashable, Sendable, JSON.Coded {
        indirect case paymentIntentPaymentMethodOptionsMobilepay(Stripe.PaymentIntentPaymentMethodOptionsMobilepay)
        indirect case paymentIntentTypeSpecificPaymentMethodOptionsClient(Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient)
        case other(JSON)
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions {
    public enum Multibanco: Hashable, Sendable, JSON.Coded {
        indirect case paymentMethodOptionsMultibanco(Stripe.PaymentMethodOptionsMultibanco)
        indirect case paymentIntentTypeSpecificPaymentMethodOptionsClient(Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient)
        case other(JSON)
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions {
    public enum NaverPay: Hashable, Sendable, JSON.Coded {
        indirect case paymentFlowsPrivatePaymentMethodsNaverPayPaymentMethodOptions(Stripe.PaymentFlowsPrivatePaymentMethodsNaverPayPaymentMethodOptions)
        indirect case paymentIntentTypeSpecificPaymentMethodOptionsClient(Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient)
        case other(JSON)
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions {
    public enum NzBankAccount: Hashable, Sendable, JSON.Coded {
        indirect case paymentIntentPaymentMethodOptionsNzBankAccount(Stripe.PaymentIntentPaymentMethodOptionsNzBankAccount)
        indirect case paymentIntentTypeSpecificPaymentMethodOptionsClient(Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient)
        case other(JSON)
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions {
    public enum Oxxo: Hashable, Sendable, JSON.Coded {
        indirect case paymentMethodOptionsOxxo(Stripe.PaymentMethodOptionsOxxo)
        indirect case paymentIntentTypeSpecificPaymentMethodOptionsClient(Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient)
        case other(JSON)
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions {
    public enum P24: Hashable, Sendable, JSON.Coded {
        indirect case paymentMethodOptionsP24(Stripe.PaymentMethodOptionsP24)
        indirect case paymentIntentTypeSpecificPaymentMethodOptionsClient(Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient)
        case other(JSON)
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions {
    public enum PayByBank: Hashable, Sendable, JSON.Coded {
        indirect case paymentMethodOptionsPayByBank(JSON)
        indirect case paymentIntentTypeSpecificPaymentMethodOptionsClient(Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient)
        case other(JSON)
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions {
    public enum Payco: Hashable, Sendable, JSON.Coded {
        indirect case paymentFlowsPrivatePaymentMethodsPaycoPaymentMethodOptions(Stripe.PaymentFlowsPrivatePaymentMethodsPaycoPaymentMethodOptions)
        indirect case paymentIntentTypeSpecificPaymentMethodOptionsClient(Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient)
        case other(JSON)
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions {
    public enum Paynow: Hashable, Sendable, JSON.Coded {
        indirect case paymentMethodOptionsPaynow(Stripe.PaymentMethodOptionsPaynow)
        indirect case paymentIntentTypeSpecificPaymentMethodOptionsClient(Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient)
        case other(JSON)
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions {
    public enum Paypal: Hashable, Sendable, JSON.Coded {
        indirect case paymentMethodOptionsPaypal(Stripe.PaymentMethodOptionsPaypal)
        indirect case paymentIntentTypeSpecificPaymentMethodOptionsClient(Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient)
        case other(JSON)
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions {
    public enum Paypay: Hashable, Sendable, JSON.Coded {
        indirect case paymentMethodOptionsPaypay(JSON)
        indirect case paymentIntentTypeSpecificPaymentMethodOptionsClient(Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient)
        case other(JSON)
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions {
    public enum Payto: Hashable, Sendable, JSON.Coded {
        indirect case paymentIntentPaymentMethodOptionsPayto(Stripe.PaymentIntentPaymentMethodOptionsPayto)
        indirect case paymentIntentTypeSpecificPaymentMethodOptionsClient(Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient)
        case other(JSON)
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions {
    public enum Pix: Hashable, Sendable, JSON.Coded {
        indirect case paymentMethodOptionsPix(Stripe.PaymentMethodOptionsPix)
        indirect case paymentIntentTypeSpecificPaymentMethodOptionsClient(Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient)
        case other(JSON)
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions {
    public enum Promptpay: Hashable, Sendable, JSON.Coded {
        indirect case paymentMethodOptionsPromptpay(Stripe.PaymentMethodOptionsPromptpay)
        indirect case paymentIntentTypeSpecificPaymentMethodOptionsClient(Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient)
        case other(JSON)
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions {
    public enum RevolutPay: Hashable, Sendable, JSON.Coded {
        indirect case paymentMethodOptionsRevolutPay(Stripe.PaymentMethodOptionsRevolutPay)
        indirect case paymentIntentTypeSpecificPaymentMethodOptionsClient(Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient)
        case other(JSON)
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions {
    public enum SamsungPay: Hashable, Sendable, JSON.Coded {
        indirect case paymentFlowsPrivatePaymentMethodsSamsungPayPaymentMethodOptions(Stripe.PaymentFlowsPrivatePaymentMethodsSamsungPayPaymentMethodOptions)
        indirect case paymentIntentTypeSpecificPaymentMethodOptionsClient(Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient)
        case other(JSON)
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions {
    public enum Satispay: Hashable, Sendable, JSON.Coded {
        indirect case paymentMethodOptionsSatispay(Stripe.PaymentMethodOptionsSatispay)
        indirect case paymentIntentTypeSpecificPaymentMethodOptionsClient(Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient)
        case other(JSON)
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions {
    public enum Scalapay: Hashable, Sendable, JSON.Coded {
        indirect case paymentMethodOptionsScalapay(Stripe.PaymentMethodOptionsScalapay)
        indirect case paymentIntentTypeSpecificPaymentMethodOptionsClient(Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient)
        case other(JSON)
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions {
    public enum SepaDebit: Hashable, Sendable, JSON.Coded {
        indirect case paymentIntentPaymentMethodOptionsSepaDebit(Stripe.PaymentIntentPaymentMethodOptionsSepaDebit)
        indirect case paymentIntentTypeSpecificPaymentMethodOptionsClient(Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient)
        case other(JSON)
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions {
    public enum Sequra: Hashable, Sendable, JSON.Coded {
        indirect case paymentMethodOptionsSequra(Stripe.PaymentMethodOptionsSequra)
        indirect case paymentIntentTypeSpecificPaymentMethodOptionsClient(Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient)
        case other(JSON)
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions {
    public enum Sofort: Hashable, Sendable, JSON.Coded {
        indirect case paymentMethodOptionsSofort(Stripe.PaymentMethodOptionsSofort)
        indirect case paymentIntentTypeSpecificPaymentMethodOptionsClient(Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient)
        case other(JSON)
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions {
    public enum Sunbit: Hashable, Sendable, JSON.Coded {
        indirect case paymentMethodOptionsSunbit(Stripe.PaymentMethodOptionsSunbit)
        indirect case paymentIntentTypeSpecificPaymentMethodOptionsClient(Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient)
        case other(JSON)
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions {
    public enum Swish: Hashable, Sendable, JSON.Coded {
        indirect case paymentIntentPaymentMethodOptionsSwish(Stripe.PaymentIntentPaymentMethodOptionsSwish)
        indirect case paymentIntentTypeSpecificPaymentMethodOptionsClient(Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient)
        case other(JSON)
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions {
    public enum Twint: Hashable, Sendable, JSON.Coded {
        indirect case paymentMethodOptionsTwint(Stripe.PaymentMethodOptionsTwint)
        indirect case paymentIntentTypeSpecificPaymentMethodOptionsClient(Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient)
        case other(JSON)
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions {
    public enum Upi: Hashable, Sendable, JSON.Coded {
        indirect case paymentMethodOptionsUpi(Stripe.PaymentMethodOptionsUpi)
        indirect case paymentIntentTypeSpecificPaymentMethodOptionsClient(Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient)
        case other(JSON)
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions {
    public enum UsBankAccount: Hashable, Sendable, JSON.Coded {
        indirect case paymentIntentPaymentMethodOptionsUsBankAccount(Stripe.PaymentIntentPaymentMethodOptionsUsBankAccount)
        indirect case paymentIntentTypeSpecificPaymentMethodOptionsClient(Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient)
        case other(JSON)
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions {
    public enum WechatPay: Hashable, Sendable, JSON.Coded {
        indirect case paymentMethodOptionsWechatPay(Stripe.PaymentMethodOptionsWechatPay)
        indirect case paymentIntentTypeSpecificPaymentMethodOptionsClient(Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient)
        case other(JSON)
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions {
    public enum Wero: Hashable, Sendable, JSON.Coded {
        indirect case paymentMethodOptionsWero(Stripe.PaymentMethodOptionsWero)
        indirect case paymentIntentTypeSpecificPaymentMethodOptionsClient(Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient)
        case other(JSON)
    }
}

extension Stripe.PaymentIntentPaymentMethodOptions {
    public enum Zip: Hashable, Sendable, JSON.Coded {
        indirect case paymentMethodOptionsZip(Stripe.PaymentMethodOptionsZip)
        indirect case paymentIntentTypeSpecificPaymentMethodOptionsClient(Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient)
        case other(JSON)
    }
}
