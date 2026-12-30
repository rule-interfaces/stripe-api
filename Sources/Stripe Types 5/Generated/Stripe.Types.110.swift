public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalConfigurationConfigurationResourceTipping: Hashable, Sendable, JSON.Coded {
        public var aed: Stripe.TerminalConfigurationConfigurationResourceCurrencySpecificConfig?
        public var aud: Stripe.TerminalConfigurationConfigurationResourceCurrencySpecificConfig?
        public var cad: Stripe.TerminalConfigurationConfigurationResourceCurrencySpecificConfig?
        public var chf: Stripe.TerminalConfigurationConfigurationResourceCurrencySpecificConfig?
        public var czk: Stripe.TerminalConfigurationConfigurationResourceCurrencySpecificConfig?
        public var dkk: Stripe.TerminalConfigurationConfigurationResourceCurrencySpecificConfig?
        public var eur: Stripe.TerminalConfigurationConfigurationResourceCurrencySpecificConfig?
        public var gbp: Stripe.TerminalConfigurationConfigurationResourceCurrencySpecificConfig?
        public var gip: Stripe.TerminalConfigurationConfigurationResourceCurrencySpecificConfig?
        public var hkd: Stripe.TerminalConfigurationConfigurationResourceCurrencySpecificConfig?
        public var huf: Stripe.TerminalConfigurationConfigurationResourceCurrencySpecificConfig?
        public var jpy: Stripe.TerminalConfigurationConfigurationResourceCurrencySpecificConfig?
        public var mxn: Stripe.TerminalConfigurationConfigurationResourceCurrencySpecificConfig?
        public var myr: Stripe.TerminalConfigurationConfigurationResourceCurrencySpecificConfig?
        public var nok: Stripe.TerminalConfigurationConfigurationResourceCurrencySpecificConfig?
        public var nzd: Stripe.TerminalConfigurationConfigurationResourceCurrencySpecificConfig?
        public var pln: Stripe.TerminalConfigurationConfigurationResourceCurrencySpecificConfig?
        public var ron: Stripe.TerminalConfigurationConfigurationResourceCurrencySpecificConfig?
        public var sek: Stripe.TerminalConfigurationConfigurationResourceCurrencySpecificConfig?
        public var sgd: Stripe.TerminalConfigurationConfigurationResourceCurrencySpecificConfig?
        public var usd: Stripe.TerminalConfigurationConfigurationResourceCurrencySpecificConfig?

        public init(
            aed: Stripe.TerminalConfigurationConfigurationResourceCurrencySpecificConfig? = nil,
            aud: Stripe.TerminalConfigurationConfigurationResourceCurrencySpecificConfig? = nil,
            cad: Stripe.TerminalConfigurationConfigurationResourceCurrencySpecificConfig? = nil,
            chf: Stripe.TerminalConfigurationConfigurationResourceCurrencySpecificConfig? = nil,
            czk: Stripe.TerminalConfigurationConfigurationResourceCurrencySpecificConfig? = nil,
            dkk: Stripe.TerminalConfigurationConfigurationResourceCurrencySpecificConfig? = nil,
            eur: Stripe.TerminalConfigurationConfigurationResourceCurrencySpecificConfig? = nil,
            gbp: Stripe.TerminalConfigurationConfigurationResourceCurrencySpecificConfig? = nil,
            gip: Stripe.TerminalConfigurationConfigurationResourceCurrencySpecificConfig? = nil,
            hkd: Stripe.TerminalConfigurationConfigurationResourceCurrencySpecificConfig? = nil,
            huf: Stripe.TerminalConfigurationConfigurationResourceCurrencySpecificConfig? = nil,
            jpy: Stripe.TerminalConfigurationConfigurationResourceCurrencySpecificConfig? = nil,
            mxn: Stripe.TerminalConfigurationConfigurationResourceCurrencySpecificConfig? = nil,
            myr: Stripe.TerminalConfigurationConfigurationResourceCurrencySpecificConfig? = nil,
            nok: Stripe.TerminalConfigurationConfigurationResourceCurrencySpecificConfig? = nil,
            nzd: Stripe.TerminalConfigurationConfigurationResourceCurrencySpecificConfig? = nil,
            pln: Stripe.TerminalConfigurationConfigurationResourceCurrencySpecificConfig? = nil,
            ron: Stripe.TerminalConfigurationConfigurationResourceCurrencySpecificConfig? = nil,
            sek: Stripe.TerminalConfigurationConfigurationResourceCurrencySpecificConfig? = nil,
            sgd: Stripe.TerminalConfigurationConfigurationResourceCurrencySpecificConfig? = nil,
            usd: Stripe.TerminalConfigurationConfigurationResourceCurrencySpecificConfig? = nil
        ) {
            self.aed = aed
            self.aud = aud
            self.cad = cad
            self.chf = chf
            self.czk = czk
            self.dkk = dkk
            self.eur = eur
            self.gbp = gbp
            self.gip = gip
            self.hkd = hkd
            self.huf = huf
            self.jpy = jpy
            self.mxn = mxn
            self.myr = myr
            self.nok = nok
            self.nzd = nzd
            self.pln = pln
            self.ron = ron
            self.sek = sek
            self.sgd = sgd
            self.usd = usd
        }
    }
}
