public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetupIntentPaymentMethodOptions: Hashable, Sendable, JSON.Coded {
        public var acssDebit: Stripe.SetupIntentPaymentMethodOptions.AcssDebit?
        public var amazonPay: Stripe.SetupIntentPaymentMethodOptions.AmazonPay?
        public var bacsDebit: Stripe.SetupIntentPaymentMethodOptions.BacsDebit?
        public var bizum: Stripe.SetupIntentPaymentMethodOptions.Bizum?
        public var blik: Stripe.SetupIntentPaymentMethodOptions.Blik?
        public var card: Stripe.SetupIntentPaymentMethodOptions.Card?
        public var cardPresent: Stripe.SetupIntentPaymentMethodOptions.CardPresent?
        public var klarna: Stripe.SetupIntentPaymentMethodOptions.Klarna?
        public var link: Stripe.SetupIntentPaymentMethodOptions.Link?
        public var paypal: Stripe.SetupIntentPaymentMethodOptions.Paypal?
        public var payto: Stripe.SetupIntentPaymentMethodOptions.Payto?
        public var pix: Stripe.SetupIntentPaymentMethodOptions.Pix?
        public var sepaDebit: Stripe.SetupIntentPaymentMethodOptions.SepaDebit?
        public var upi: Stripe.SetupIntentPaymentMethodOptions.Upi?
        public var usBankAccount: Stripe.SetupIntentPaymentMethodOptions.UsBankAccount?

        public init(
            acssDebit: Stripe.SetupIntentPaymentMethodOptions.AcssDebit? = nil,
            amazonPay: Stripe.SetupIntentPaymentMethodOptions.AmazonPay? = nil,
            bacsDebit: Stripe.SetupIntentPaymentMethodOptions.BacsDebit? = nil,
            bizum: Stripe.SetupIntentPaymentMethodOptions.Bizum? = nil,
            blik: Stripe.SetupIntentPaymentMethodOptions.Blik? = nil,
            card: Stripe.SetupIntentPaymentMethodOptions.Card? = nil,
            cardPresent: Stripe.SetupIntentPaymentMethodOptions.CardPresent? = nil,
            klarna: Stripe.SetupIntentPaymentMethodOptions.Klarna? = nil,
            link: Stripe.SetupIntentPaymentMethodOptions.Link? = nil,
            paypal: Stripe.SetupIntentPaymentMethodOptions.Paypal? = nil,
            payto: Stripe.SetupIntentPaymentMethodOptions.Payto? = nil,
            pix: Stripe.SetupIntentPaymentMethodOptions.Pix? = nil,
            sepaDebit: Stripe.SetupIntentPaymentMethodOptions.SepaDebit? = nil,
            upi: Stripe.SetupIntentPaymentMethodOptions.Upi? = nil,
            usBankAccount: Stripe.SetupIntentPaymentMethodOptions.UsBankAccount? = nil
        ) {
            self.acssDebit = acssDebit
            self.amazonPay = amazonPay
            self.bacsDebit = bacsDebit
            self.bizum = bizum
            self.blik = blik
            self.card = card
            self.cardPresent = cardPresent
            self.klarna = klarna
            self.link = link
            self.paypal = paypal
            self.payto = payto
            self.pix = pix
            self.sepaDebit = sepaDebit
            self.upi = upi
            self.usBankAccount = usBankAccount
        }
    }
}

extension Stripe.SetupIntentPaymentMethodOptions.AcssDebit {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .setupIntentPaymentMethodOptionsAcssDebit(try Stripe.SetupIntentPaymentMethodOptionsAcssDebit.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .setupIntentTypeSpecificPaymentMethodOptionsClient(try Stripe.SetupIntentTypeSpecificPaymentMethodOptionsClient.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .setupIntentPaymentMethodOptionsAcssDebit(let value): try Stripe.SetupIntentPaymentMethodOptionsAcssDebit.coder.json(value)
                case .setupIntentTypeSpecificPaymentMethodOptionsClient(let value): try Stripe.SetupIntentTypeSpecificPaymentMethodOptionsClient.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.SetupIntentPaymentMethodOptions.AmazonPay {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .setupIntentPaymentMethodOptionsAmazonPay(try JSON.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .setupIntentTypeSpecificPaymentMethodOptionsClient(try Stripe.SetupIntentTypeSpecificPaymentMethodOptionsClient.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .setupIntentPaymentMethodOptionsAmazonPay(let value): try JSON.coder.json(value)
                case .setupIntentTypeSpecificPaymentMethodOptionsClient(let value): try Stripe.SetupIntentTypeSpecificPaymentMethodOptionsClient.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.SetupIntentPaymentMethodOptions.BacsDebit {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .setupIntentPaymentMethodOptionsBacsDebit(try Stripe.SetupIntentPaymentMethodOptionsBacsDebit.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .setupIntentTypeSpecificPaymentMethodOptionsClient(try Stripe.SetupIntentTypeSpecificPaymentMethodOptionsClient.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .setupIntentPaymentMethodOptionsBacsDebit(let value): try Stripe.SetupIntentPaymentMethodOptionsBacsDebit.coder.json(value)
                case .setupIntentTypeSpecificPaymentMethodOptionsClient(let value): try Stripe.SetupIntentTypeSpecificPaymentMethodOptionsClient.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.SetupIntentPaymentMethodOptions.Bizum {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .setupIntentPaymentMethodOptionsBizum(try JSON.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .setupIntentTypeSpecificPaymentMethodOptionsClient(try Stripe.SetupIntentTypeSpecificPaymentMethodOptionsClient.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .setupIntentPaymentMethodOptionsBizum(let value): try JSON.coder.json(value)
                case .setupIntentTypeSpecificPaymentMethodOptionsClient(let value): try Stripe.SetupIntentTypeSpecificPaymentMethodOptionsClient.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.SetupIntentPaymentMethodOptions.Blik {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .setupIntentPaymentMethodOptionsBlik(try Stripe.SetupIntentPaymentMethodOptionsBlik.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .setupIntentTypeSpecificPaymentMethodOptionsClient(try Stripe.SetupIntentTypeSpecificPaymentMethodOptionsClient.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .setupIntentPaymentMethodOptionsBlik(let value): try Stripe.SetupIntentPaymentMethodOptionsBlik.coder.json(value)
                case .setupIntentTypeSpecificPaymentMethodOptionsClient(let value): try Stripe.SetupIntentTypeSpecificPaymentMethodOptionsClient.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.SetupIntentPaymentMethodOptions.Card {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .setupIntentPaymentMethodOptionsCard(try Stripe.SetupIntentPaymentMethodOptionsCard.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .setupIntentTypeSpecificPaymentMethodOptionsClient(try Stripe.SetupIntentTypeSpecificPaymentMethodOptionsClient.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .setupIntentPaymentMethodOptionsCard(let value): try Stripe.SetupIntentPaymentMethodOptionsCard.coder.json(value)
                case .setupIntentTypeSpecificPaymentMethodOptionsClient(let value): try Stripe.SetupIntentTypeSpecificPaymentMethodOptionsClient.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.SetupIntentPaymentMethodOptions.CardPresent {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .setupIntentPaymentMethodOptionsCardPresent(try JSON.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .setupIntentTypeSpecificPaymentMethodOptionsClient(try Stripe.SetupIntentTypeSpecificPaymentMethodOptionsClient.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .setupIntentPaymentMethodOptionsCardPresent(let value): try JSON.coder.json(value)
                case .setupIntentTypeSpecificPaymentMethodOptionsClient(let value): try Stripe.SetupIntentTypeSpecificPaymentMethodOptionsClient.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.SetupIntentPaymentMethodOptions.Klarna {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .setupIntentPaymentMethodOptionsKlarna(try Stripe.SetupIntentPaymentMethodOptionsKlarna.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .setupIntentTypeSpecificPaymentMethodOptionsClient(try Stripe.SetupIntentTypeSpecificPaymentMethodOptionsClient.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .setupIntentPaymentMethodOptionsKlarna(let value): try Stripe.SetupIntentPaymentMethodOptionsKlarna.coder.json(value)
                case .setupIntentTypeSpecificPaymentMethodOptionsClient(let value): try Stripe.SetupIntentTypeSpecificPaymentMethodOptionsClient.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.SetupIntentPaymentMethodOptions.Link {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .setupIntentPaymentMethodOptionsLink(try JSON.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .setupIntentTypeSpecificPaymentMethodOptionsClient(try Stripe.SetupIntentTypeSpecificPaymentMethodOptionsClient.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .setupIntentPaymentMethodOptionsLink(let value): try JSON.coder.json(value)
                case .setupIntentTypeSpecificPaymentMethodOptionsClient(let value): try Stripe.SetupIntentTypeSpecificPaymentMethodOptionsClient.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.SetupIntentPaymentMethodOptions.Paypal {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .setupIntentPaymentMethodOptionsPaypal(try Stripe.SetupIntentPaymentMethodOptionsPaypal.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .setupIntentTypeSpecificPaymentMethodOptionsClient(try Stripe.SetupIntentTypeSpecificPaymentMethodOptionsClient.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .setupIntentPaymentMethodOptionsPaypal(let value): try Stripe.SetupIntentPaymentMethodOptionsPaypal.coder.json(value)
                case .setupIntentTypeSpecificPaymentMethodOptionsClient(let value): try Stripe.SetupIntentTypeSpecificPaymentMethodOptionsClient.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.SetupIntentPaymentMethodOptions.Payto {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .setupIntentPaymentMethodOptionsPayto(try Stripe.SetupIntentPaymentMethodOptionsPayto.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .setupIntentTypeSpecificPaymentMethodOptionsClient(try Stripe.SetupIntentTypeSpecificPaymentMethodOptionsClient.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .setupIntentPaymentMethodOptionsPayto(let value): try Stripe.SetupIntentPaymentMethodOptionsPayto.coder.json(value)
                case .setupIntentTypeSpecificPaymentMethodOptionsClient(let value): try Stripe.SetupIntentTypeSpecificPaymentMethodOptionsClient.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.SetupIntentPaymentMethodOptions.Pix {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .setupIntentPaymentMethodOptionsPix(try Stripe.SetupIntentPaymentMethodOptionsPix.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .setupIntentTypeSpecificPaymentMethodOptionsClient(try Stripe.SetupIntentTypeSpecificPaymentMethodOptionsClient.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .setupIntentPaymentMethodOptionsPix(let value): try Stripe.SetupIntentPaymentMethodOptionsPix.coder.json(value)
                case .setupIntentTypeSpecificPaymentMethodOptionsClient(let value): try Stripe.SetupIntentTypeSpecificPaymentMethodOptionsClient.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.SetupIntentPaymentMethodOptions.SepaDebit {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .setupIntentPaymentMethodOptionsSepaDebit(try Stripe.SetupIntentPaymentMethodOptionsSepaDebit.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .setupIntentTypeSpecificPaymentMethodOptionsClient(try Stripe.SetupIntentTypeSpecificPaymentMethodOptionsClient.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .setupIntentPaymentMethodOptionsSepaDebit(let value): try Stripe.SetupIntentPaymentMethodOptionsSepaDebit.coder.json(value)
                case .setupIntentTypeSpecificPaymentMethodOptionsClient(let value): try Stripe.SetupIntentTypeSpecificPaymentMethodOptionsClient.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.SetupIntentPaymentMethodOptions.Upi {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .setupIntentPaymentMethodOptionsUpi(try Stripe.SetupIntentPaymentMethodOptionsUpi.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .setupIntentTypeSpecificPaymentMethodOptionsClient(try Stripe.SetupIntentTypeSpecificPaymentMethodOptionsClient.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .setupIntentPaymentMethodOptionsUpi(let value): try Stripe.SetupIntentPaymentMethodOptionsUpi.coder.json(value)
                case .setupIntentTypeSpecificPaymentMethodOptionsClient(let value): try Stripe.SetupIntentTypeSpecificPaymentMethodOptionsClient.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.SetupIntentPaymentMethodOptions.UsBankAccount {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .setupIntentPaymentMethodOptionsUsBankAccount(try Stripe.SetupIntentPaymentMethodOptionsUsBankAccount.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .setupIntentTypeSpecificPaymentMethodOptionsClient(try Stripe.SetupIntentTypeSpecificPaymentMethodOptionsClient.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .setupIntentPaymentMethodOptionsUsBankAccount(let value): try Stripe.SetupIntentPaymentMethodOptionsUsBankAccount.coder.json(value)
                case .setupIntentTypeSpecificPaymentMethodOptionsClient(let value): try Stripe.SetupIntentTypeSpecificPaymentMethodOptionsClient.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.SetupIntentPaymentMethodOptions {
    public enum AcssDebit: Hashable, Sendable, JSON.Coded {
        indirect case setupIntentPaymentMethodOptionsAcssDebit(Stripe.SetupIntentPaymentMethodOptionsAcssDebit)
        indirect case setupIntentTypeSpecificPaymentMethodOptionsClient(Stripe.SetupIntentTypeSpecificPaymentMethodOptionsClient)
        case other(JSON)
    }
}

extension Stripe.SetupIntentPaymentMethodOptions {
    public enum AmazonPay: Hashable, Sendable, JSON.Coded {
        indirect case setupIntentPaymentMethodOptionsAmazonPay(JSON)
        indirect case setupIntentTypeSpecificPaymentMethodOptionsClient(Stripe.SetupIntentTypeSpecificPaymentMethodOptionsClient)
        case other(JSON)
    }
}

extension Stripe.SetupIntentPaymentMethodOptions {
    public enum BacsDebit: Hashable, Sendable, JSON.Coded {
        indirect case setupIntentPaymentMethodOptionsBacsDebit(Stripe.SetupIntentPaymentMethodOptionsBacsDebit)
        indirect case setupIntentTypeSpecificPaymentMethodOptionsClient(Stripe.SetupIntentTypeSpecificPaymentMethodOptionsClient)
        case other(JSON)
    }
}

extension Stripe.SetupIntentPaymentMethodOptions {
    public enum Bizum: Hashable, Sendable, JSON.Coded {
        indirect case setupIntentPaymentMethodOptionsBizum(JSON)
        indirect case setupIntentTypeSpecificPaymentMethodOptionsClient(Stripe.SetupIntentTypeSpecificPaymentMethodOptionsClient)
        case other(JSON)
    }
}

extension Stripe.SetupIntentPaymentMethodOptions {
    public enum Blik: Hashable, Sendable, JSON.Coded {
        indirect case setupIntentPaymentMethodOptionsBlik(Stripe.SetupIntentPaymentMethodOptionsBlik)
        indirect case setupIntentTypeSpecificPaymentMethodOptionsClient(Stripe.SetupIntentTypeSpecificPaymentMethodOptionsClient)
        case other(JSON)
    }
}

extension Stripe.SetupIntentPaymentMethodOptions {
    public enum Card: Hashable, Sendable, JSON.Coded {
        indirect case setupIntentPaymentMethodOptionsCard(Stripe.SetupIntentPaymentMethodOptionsCard)
        indirect case setupIntentTypeSpecificPaymentMethodOptionsClient(Stripe.SetupIntentTypeSpecificPaymentMethodOptionsClient)
        case other(JSON)
    }
}

extension Stripe.SetupIntentPaymentMethodOptions {
    public enum CardPresent: Hashable, Sendable, JSON.Coded {
        indirect case setupIntentPaymentMethodOptionsCardPresent(JSON)
        indirect case setupIntentTypeSpecificPaymentMethodOptionsClient(Stripe.SetupIntentTypeSpecificPaymentMethodOptionsClient)
        case other(JSON)
    }
}

extension Stripe.SetupIntentPaymentMethodOptions {
    public enum Klarna: Hashable, Sendable, JSON.Coded {
        indirect case setupIntentPaymentMethodOptionsKlarna(Stripe.SetupIntentPaymentMethodOptionsKlarna)
        indirect case setupIntentTypeSpecificPaymentMethodOptionsClient(Stripe.SetupIntentTypeSpecificPaymentMethodOptionsClient)
        case other(JSON)
    }
}

extension Stripe.SetupIntentPaymentMethodOptions {
    public enum Link: Hashable, Sendable, JSON.Coded {
        indirect case setupIntentPaymentMethodOptionsLink(JSON)
        indirect case setupIntentTypeSpecificPaymentMethodOptionsClient(Stripe.SetupIntentTypeSpecificPaymentMethodOptionsClient)
        case other(JSON)
    }
}

extension Stripe.SetupIntentPaymentMethodOptions {
    public enum Paypal: Hashable, Sendable, JSON.Coded {
        indirect case setupIntentPaymentMethodOptionsPaypal(Stripe.SetupIntentPaymentMethodOptionsPaypal)
        indirect case setupIntentTypeSpecificPaymentMethodOptionsClient(Stripe.SetupIntentTypeSpecificPaymentMethodOptionsClient)
        case other(JSON)
    }
}

extension Stripe.SetupIntentPaymentMethodOptions {
    public enum Payto: Hashable, Sendable, JSON.Coded {
        indirect case setupIntentPaymentMethodOptionsPayto(Stripe.SetupIntentPaymentMethodOptionsPayto)
        indirect case setupIntentTypeSpecificPaymentMethodOptionsClient(Stripe.SetupIntentTypeSpecificPaymentMethodOptionsClient)
        case other(JSON)
    }
}

extension Stripe.SetupIntentPaymentMethodOptions {
    public enum Pix: Hashable, Sendable, JSON.Coded {
        indirect case setupIntentPaymentMethodOptionsPix(Stripe.SetupIntentPaymentMethodOptionsPix)
        indirect case setupIntentTypeSpecificPaymentMethodOptionsClient(Stripe.SetupIntentTypeSpecificPaymentMethodOptionsClient)
        case other(JSON)
    }
}

extension Stripe.SetupIntentPaymentMethodOptions {
    public enum SepaDebit: Hashable, Sendable, JSON.Coded {
        indirect case setupIntentPaymentMethodOptionsSepaDebit(Stripe.SetupIntentPaymentMethodOptionsSepaDebit)
        indirect case setupIntentTypeSpecificPaymentMethodOptionsClient(Stripe.SetupIntentTypeSpecificPaymentMethodOptionsClient)
        case other(JSON)
    }
}

extension Stripe.SetupIntentPaymentMethodOptions {
    public enum Upi: Hashable, Sendable, JSON.Coded {
        indirect case setupIntentPaymentMethodOptionsUpi(Stripe.SetupIntentPaymentMethodOptionsUpi)
        indirect case setupIntentTypeSpecificPaymentMethodOptionsClient(Stripe.SetupIntentTypeSpecificPaymentMethodOptionsClient)
        case other(JSON)
    }
}

extension Stripe.SetupIntentPaymentMethodOptions {
    public enum UsBankAccount: Hashable, Sendable, JSON.Coded {
        indirect case setupIntentPaymentMethodOptionsUsBankAccount(Stripe.SetupIntentPaymentMethodOptionsUsBankAccount)
        indirect case setupIntentTypeSpecificPaymentMethodOptionsClient(Stripe.SetupIntentTypeSpecificPaymentMethodOptionsClient)
        case other(JSON)
    }
}
