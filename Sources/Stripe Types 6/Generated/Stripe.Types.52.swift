public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxProductRegistrationsResourceCountryOptions: Hashable, Sendable, JSON.Coded {
        public var ae: Stripe.TaxProductRegistrationsResourceCountryOptionsDefaultInboundGoods?
        public var al: Stripe.TaxProductRegistrationsResourceCountryOptionsDefault?
        public var am: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified?
        public var ao: Stripe.TaxProductRegistrationsResourceCountryOptionsDefault?
        public var at: Stripe.TaxProductRegistrationsResourceCountryOptionsEurope?
        public var au: Stripe.TaxProductRegistrationsResourceCountryOptionsDefaultInboundGoods?
        public var aw: Stripe.TaxProductRegistrationsResourceCountryOptionsDefault?
        public var az: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified?
        public var ba: Stripe.TaxProductRegistrationsResourceCountryOptionsDefault?
        public var bb: Stripe.TaxProductRegistrationsResourceCountryOptionsDefault?
        public var bd: Stripe.TaxProductRegistrationsResourceCountryOptionsDefault?
        public var be: Stripe.TaxProductRegistrationsResourceCountryOptionsEurope?
        public var bf: Stripe.TaxProductRegistrationsResourceCountryOptionsDefault?
        public var bg: Stripe.TaxProductRegistrationsResourceCountryOptionsEurope?
        public var bh: Stripe.TaxProductRegistrationsResourceCountryOptionsDefault?
        public var bj: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified?
        public var bs: Stripe.TaxProductRegistrationsResourceCountryOptionsDefault?
        public var bw: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified?
        public var by: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified?
        public var ca: Stripe.TaxProductRegistrationsResourceCountryOptionsCanada?
        public var cd: Stripe.TaxProductRegistrationsResourceCountryOptionsDefault?
        public var ch: Stripe.TaxProductRegistrationsResourceCountryOptionsDefaultInboundGoods?
        public var ci: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified?
        public var cl: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified?
        public var cm: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified?
        public var co: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified?
        public var cr: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified?
        public var cv: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified?
        public var cy: Stripe.TaxProductRegistrationsResourceCountryOptionsEurope?
        public var cz: Stripe.TaxProductRegistrationsResourceCountryOptionsEurope?
        public var de: Stripe.TaxProductRegistrationsResourceCountryOptionsEurope?
        public var dk: Stripe.TaxProductRegistrationsResourceCountryOptionsEurope?
        public var ec: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified?
        public var ee: Stripe.TaxProductRegistrationsResourceCountryOptionsEurope?
        public var eg: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified?
        public var es: Stripe.TaxProductRegistrationsResourceCountryOptionsSpain?
        public var et: Stripe.TaxProductRegistrationsResourceCountryOptionsDefault?
        public var fi: Stripe.TaxProductRegistrationsResourceCountryOptionsEurope?
        public var fr: Stripe.TaxProductRegistrationsResourceCountryOptionsEurope?
        public var gb: Stripe.TaxProductRegistrationsResourceCountryOptionsDefaultInboundGoods?
        public var ge: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified?
        public var gh: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified?
        public var gn: Stripe.TaxProductRegistrationsResourceCountryOptionsDefault?
        public var gr: Stripe.TaxProductRegistrationsResourceCountryOptionsEurope?
        public var hr: Stripe.TaxProductRegistrationsResourceCountryOptionsEurope?
        public var hu: Stripe.TaxProductRegistrationsResourceCountryOptionsEurope?
        public var id: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified?
        public var ie: Stripe.TaxProductRegistrationsResourceCountryOptionsEurope?
        public var `in`: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified?
        public var `is`: Stripe.TaxProductRegistrationsResourceCountryOptionsDefault?
        public var it: Stripe.TaxProductRegistrationsResourceCountryOptionsEurope?
        public var jp: Stripe.TaxProductRegistrationsResourceCountryOptionsDefaultInboundGoods?
        public var ke: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified?
        public var kg: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified?
        public var kh: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified?
        public var kr: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified?
        public var kz: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified?
        public var la: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified?
        public var lk: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified?
        public var lt: Stripe.TaxProductRegistrationsResourceCountryOptionsEurope?
        public var lu: Stripe.TaxProductRegistrationsResourceCountryOptionsEurope?
        public var lv: Stripe.TaxProductRegistrationsResourceCountryOptionsEurope?
        public var ma: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified?
        public var md: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified?
        public var me: Stripe.TaxProductRegistrationsResourceCountryOptionsDefault?
        public var mk: Stripe.TaxProductRegistrationsResourceCountryOptionsDefault?
        public var mr: Stripe.TaxProductRegistrationsResourceCountryOptionsDefault?
        public var mt: Stripe.TaxProductRegistrationsResourceCountryOptionsEurope?
        public var mu: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified?
        public var mx: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified?
        public var my: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified?
        public var ng: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified?
        public var nl: Stripe.TaxProductRegistrationsResourceCountryOptionsEurope?
        public var no: Stripe.TaxProductRegistrationsResourceCountryOptionsDefaultInboundGoods?
        public var np: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified?
        public var nz: Stripe.TaxProductRegistrationsResourceCountryOptionsDefaultInboundGoods?
        public var om: Stripe.TaxProductRegistrationsResourceCountryOptionsDefault?
        public var pe: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified?
        public var ph: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified?
        public var pl: Stripe.TaxProductRegistrationsResourceCountryOptionsEurope?
        public var pt: Stripe.TaxProductRegistrationsResourceCountryOptionsEurope?
        public var ro: Stripe.TaxProductRegistrationsResourceCountryOptionsEurope?
        public var rs: Stripe.TaxProductRegistrationsResourceCountryOptionsDefault?
        public var ru: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified?
        public var sa: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified?
        public var se: Stripe.TaxProductRegistrationsResourceCountryOptionsEurope?
        public var sg: Stripe.TaxProductRegistrationsResourceCountryOptionsDefaultInboundGoods?
        public var si: Stripe.TaxProductRegistrationsResourceCountryOptionsEurope?
        public var sk: Stripe.TaxProductRegistrationsResourceCountryOptionsEurope?
        public var sn: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified?
        public var sr: Stripe.TaxProductRegistrationsResourceCountryOptionsDefault?
        public var th: Stripe.TaxProductRegistrationsResourceCountryOptionsThailand?
        public var tj: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified?
        public var tr: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified?
        public var tw: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified?
        public var tz: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified?
        public var ua: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified?
        public var ug: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified?
        public var us: Stripe.TaxProductRegistrationsResourceCountryOptionsUnitedStates?
        public var uy: Stripe.TaxProductRegistrationsResourceCountryOptionsDefault?
        public var uz: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified?
        public var vn: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified?
        public var za: Stripe.TaxProductRegistrationsResourceCountryOptionsDefault?
        public var zm: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified?
        public var zw: Stripe.TaxProductRegistrationsResourceCountryOptionsDefault?

        @inline(never)
        public init(
            ae: Stripe.TaxProductRegistrationsResourceCountryOptionsDefaultInboundGoods? = nil,
            al: Stripe.TaxProductRegistrationsResourceCountryOptionsDefault? = nil,
            am: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified? = nil,
            ao: Stripe.TaxProductRegistrationsResourceCountryOptionsDefault? = nil,
            at: Stripe.TaxProductRegistrationsResourceCountryOptionsEurope? = nil,
            au: Stripe.TaxProductRegistrationsResourceCountryOptionsDefaultInboundGoods? = nil,
            aw: Stripe.TaxProductRegistrationsResourceCountryOptionsDefault? = nil,
            az: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified? = nil,
            ba: Stripe.TaxProductRegistrationsResourceCountryOptionsDefault? = nil,
            bb: Stripe.TaxProductRegistrationsResourceCountryOptionsDefault? = nil,
            bd: Stripe.TaxProductRegistrationsResourceCountryOptionsDefault? = nil,
            be: Stripe.TaxProductRegistrationsResourceCountryOptionsEurope? = nil,
            bf: Stripe.TaxProductRegistrationsResourceCountryOptionsDefault? = nil,
            bg: Stripe.TaxProductRegistrationsResourceCountryOptionsEurope? = nil,
            bh: Stripe.TaxProductRegistrationsResourceCountryOptionsDefault? = nil,
            bj: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified? = nil,
            bs: Stripe.TaxProductRegistrationsResourceCountryOptionsDefault? = nil,
            bw: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified? = nil,
            by: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified? = nil,
            ca: Stripe.TaxProductRegistrationsResourceCountryOptionsCanada? = nil,
            cd: Stripe.TaxProductRegistrationsResourceCountryOptionsDefault? = nil,
            ch: Stripe.TaxProductRegistrationsResourceCountryOptionsDefaultInboundGoods? = nil,
            ci: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified? = nil,
            cl: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified? = nil,
            cm: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified? = nil,
            co: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified? = nil,
            cr: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified? = nil,
            cv: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified? = nil,
            cy: Stripe.TaxProductRegistrationsResourceCountryOptionsEurope? = nil,
            cz: Stripe.TaxProductRegistrationsResourceCountryOptionsEurope? = nil,
            de: Stripe.TaxProductRegistrationsResourceCountryOptionsEurope? = nil,
            dk: Stripe.TaxProductRegistrationsResourceCountryOptionsEurope? = nil,
            ec: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified? = nil,
            ee: Stripe.TaxProductRegistrationsResourceCountryOptionsEurope? = nil,
            eg: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified? = nil,
            es: Stripe.TaxProductRegistrationsResourceCountryOptionsSpain? = nil,
            et: Stripe.TaxProductRegistrationsResourceCountryOptionsDefault? = nil,
            fi: Stripe.TaxProductRegistrationsResourceCountryOptionsEurope? = nil,
            fr: Stripe.TaxProductRegistrationsResourceCountryOptionsEurope? = nil,
            gb: Stripe.TaxProductRegistrationsResourceCountryOptionsDefaultInboundGoods? = nil,
            ge: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified? = nil,
            gh: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified? = nil,
            gn: Stripe.TaxProductRegistrationsResourceCountryOptionsDefault? = nil,
            gr: Stripe.TaxProductRegistrationsResourceCountryOptionsEurope? = nil,
            hr: Stripe.TaxProductRegistrationsResourceCountryOptionsEurope? = nil,
            hu: Stripe.TaxProductRegistrationsResourceCountryOptionsEurope? = nil,
            id: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified? = nil,
            ie: Stripe.TaxProductRegistrationsResourceCountryOptionsEurope? = nil,
            in: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified? = nil,
            is: Stripe.TaxProductRegistrationsResourceCountryOptionsDefault? = nil,
            it: Stripe.TaxProductRegistrationsResourceCountryOptionsEurope? = nil,
            jp: Stripe.TaxProductRegistrationsResourceCountryOptionsDefaultInboundGoods? = nil,
            ke: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified? = nil,
            kg: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified? = nil,
            kh: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified? = nil,
            kr: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified? = nil,
            kz: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified? = nil,
            la: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified? = nil,
            lk: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified? = nil,
            lt: Stripe.TaxProductRegistrationsResourceCountryOptionsEurope? = nil,
            lu: Stripe.TaxProductRegistrationsResourceCountryOptionsEurope? = nil,
            lv: Stripe.TaxProductRegistrationsResourceCountryOptionsEurope? = nil,
            ma: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified? = nil,
            md: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified? = nil,
            me: Stripe.TaxProductRegistrationsResourceCountryOptionsDefault? = nil,
            mk: Stripe.TaxProductRegistrationsResourceCountryOptionsDefault? = nil,
            mr: Stripe.TaxProductRegistrationsResourceCountryOptionsDefault? = nil,
            mt: Stripe.TaxProductRegistrationsResourceCountryOptionsEurope? = nil,
            mu: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified? = nil,
            mx: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified? = nil,
            my: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified? = nil,
            ng: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified? = nil,
            nl: Stripe.TaxProductRegistrationsResourceCountryOptionsEurope? = nil,
            no: Stripe.TaxProductRegistrationsResourceCountryOptionsDefaultInboundGoods? = nil,
            np: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified? = nil,
            nz: Stripe.TaxProductRegistrationsResourceCountryOptionsDefaultInboundGoods? = nil,
            om: Stripe.TaxProductRegistrationsResourceCountryOptionsDefault? = nil,
            pe: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified? = nil,
            ph: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified? = nil,
            pl: Stripe.TaxProductRegistrationsResourceCountryOptionsEurope? = nil,
            pt: Stripe.TaxProductRegistrationsResourceCountryOptionsEurope? = nil,
            ro: Stripe.TaxProductRegistrationsResourceCountryOptionsEurope? = nil,
            rs: Stripe.TaxProductRegistrationsResourceCountryOptionsDefault? = nil,
            ru: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified? = nil,
            sa: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified? = nil,
            se: Stripe.TaxProductRegistrationsResourceCountryOptionsEurope? = nil,
            sg: Stripe.TaxProductRegistrationsResourceCountryOptionsDefaultInboundGoods? = nil,
            si: Stripe.TaxProductRegistrationsResourceCountryOptionsEurope? = nil,
            sk: Stripe.TaxProductRegistrationsResourceCountryOptionsEurope? = nil,
            sn: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified? = nil,
            sr: Stripe.TaxProductRegistrationsResourceCountryOptionsDefault? = nil,
            th: Stripe.TaxProductRegistrationsResourceCountryOptionsThailand? = nil,
            tj: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified? = nil,
            tr: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified? = nil,
            tw: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified? = nil,
            tz: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified? = nil,
            ua: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified? = nil,
            ug: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified? = nil,
            us: Stripe.TaxProductRegistrationsResourceCountryOptionsUnitedStates? = nil,
            uy: Stripe.TaxProductRegistrationsResourceCountryOptionsDefault? = nil,
            uz: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified? = nil,
            vn: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified? = nil,
            za: Stripe.TaxProductRegistrationsResourceCountryOptionsDefault? = nil,
            zm: Stripe.TaxProductRegistrationsResourceCountryOptionsSimplified? = nil,
            zw: Stripe.TaxProductRegistrationsResourceCountryOptionsDefault? = nil
        ) {
            self.ae = ae
            self.al = al
            self.am = am
            self.ao = ao
            self.at = at
            self.au = au
            self.aw = aw
            self.az = az
            self.ba = ba
            self.bb = bb
            self.bd = bd
            self.be = be
            self.bf = bf
            self.bg = bg
            self.bh = bh
            self.bj = bj
            self.bs = bs
            self.bw = bw
            self.by = by
            self.ca = ca
            self.cd = cd
            self.ch = ch
            self.ci = ci
            self.cl = cl
            self.cm = cm
            self.co = co
            self.cr = cr
            self.cv = cv
            self.cy = cy
            self.cz = cz
            self.de = de
            self.dk = dk
            self.ec = ec
            self.ee = ee
            self.eg = eg
            self.es = es
            self.et = et
            self.fi = fi
            self.fr = fr
            self.gb = gb
            self.ge = ge
            self.gh = gh
            self.gn = gn
            self.gr = gr
            self.hr = hr
            self.hu = hu
            self.id = id
            self.ie = ie
            self.`in` = `in`
            self.`is` = `is`
            self.it = it
            self.jp = jp
            self.ke = ke
            self.kg = kg
            self.kh = kh
            self.kr = kr
            self.kz = kz
            self.la = la
            self.lk = lk
            self.lt = lt
            self.lu = lu
            self.lv = lv
            self.ma = ma
            self.md = md
            self.me = me
            self.mk = mk
            self.mr = mr
            self.mt = mt
            self.mu = mu
            self.mx = mx
            self.my = my
            self.ng = ng
            self.nl = nl
            self.no = no
            self.np = np
            self.nz = nz
            self.om = om
            self.pe = pe
            self.ph = ph
            self.pl = pl
            self.pt = pt
            self.ro = ro
            self.rs = rs
            self.ru = ru
            self.sa = sa
            self.se = se
            self.sg = sg
            self.si = si
            self.sk = sk
            self.sn = sn
            self.sr = sr
            self.th = th
            self.tj = tj
            self.tr = tr
            self.tw = tw
            self.tz = tz
            self.ua = ua
            self.ug = ug
            self.us = us
            self.uy = uy
            self.uz = uz
            self.vn = vn
            self.za = za
            self.zm = zm
            self.zw = zw
        }
    }
}
