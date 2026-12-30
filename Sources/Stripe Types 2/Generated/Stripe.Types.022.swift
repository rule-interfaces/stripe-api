public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentPagesCheckoutSessionShippingAddressCollection: Hashable, Sendable, JSON.Coded {
        public var allowedCountries: [Stripe.PaymentPagesCheckoutSessionShippingAddressCollection.AllowedCountries]

        public init(allowedCountries: [Stripe.PaymentPagesCheckoutSessionShippingAddressCollection.AllowedCountries]) {
            self.allowedCountries = allowedCountries
        }
    }
}

extension Stripe.PaymentPagesCheckoutSessionShippingAddressCollection.AllowedCountries {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AC": .ac
            case "AD": .ad
            case "AE": .ae
            case "AF": .af
            case "AG": .ag
            case "AI": .ai
            case "AL": .al
            case "AM": .am
            case "AO": .ao
            case "AQ": .aq
            case "AR": .ar
            case "AT": .at
            case "AU": .au
            case "AW": .aw
            case "AX": .ax
            case "AZ": .az
            case "BA": .ba
            case "BB": .bb
            case "BD": .bd
            case "BE": .be
            case "BF": .bf
            case "BG": .bg
            case "BH": .bh
            case "BI": .bi
            case "BJ": .bj
            case "BL": .bl
            case "BM": .bm
            case "BN": .bn
            case "BO": .bo
            case "BQ": .bq
            case "BR": .br
            case "BS": .bs
            case "BT": .bt
            case "BV": .bv
            case "BW": .bw
            case "BY": .by
            case "BZ": .bz
            case "CA": .ca
            case "CD": .cd
            case "CF": .cf
            case "CG": .cg
            case "CH": .ch
            case "CI": .ci
            case "CK": .ck
            case "CL": .cl
            case "CM": .cm
            case "CN": .cn
            case "CO": .co
            case "CR": .cr
            case "CV": .cv
            case "CW": .cw
            case "CY": .cy
            case "CZ": .cz
            case "DE": .de
            case "DJ": .dj
            case "DK": .dk
            case "DM": .dm
            case "DO": .`do`
            case "DZ": .dz
            case "EC": .ec
            case "EE": .ee
            case "EG": .eg
            case "EH": .eh
            case "ER": .er
            case "ES": .es
            case "ET": .et
            case "FI": .fi
            case "FJ": .fj
            case "FK": .fk
            case "FO": .fo
            case "FR": .fr
            case "GA": .ga
            case "GB": .gb
            case "GD": .gd
            case "GE": .ge
            case "GF": .gf
            case "GG": .gg
            case "GH": .gh
            case "GI": .gi
            case "GL": .gl
            case "GM": .gm
            case "GN": .gn
            case "GP": .gp
            case "GQ": .gq
            case "GR": .gr
            case "GS": .gs
            case "GT": .gt
            case "GU": .gu
            case "GW": .gw
            case "GY": .gy
            case "HK": .hk
            case "HN": .hn
            case "HR": .hr
            case "HT": .ht
            case "HU": .hu
            case "ID": .id
            case "IE": .ie
            case "IL": .il
            case "IM": .im
            case "IN": .`in`
            case "IO": .io
            case "IQ": .iq
            case "IS": .`is`
            case "IT": .it
            case "JE": .je
            case "JM": .jm
            case "JO": .jo
            case "JP": .jp
            case "KE": .ke
            case "KG": .kg
            case "KH": .kh
            case "KI": .ki
            case "KM": .km
            case "KN": .kn
            case "KR": .kr
            case "KW": .kw
            case "KY": .ky
            case "KZ": .kz
            case "LA": .la
            case "LB": .lb
            case "LC": .lc
            case "LI": .li
            case "LK": .lk
            case "LR": .lr
            case "LS": .ls
            case "LT": .lt
            case "LU": .lu
            case "LV": .lv
            case "LY": .ly
            case "MA": .ma
            case "MC": .mc
            case "MD": .md
            case "ME": .me
            case "MF": .mf
            case "MG": .mg
            case "MK": .mk
            case "ML": .ml
            case "MM": .mm
            case "MN": .mn
            case "MO": .mo
            case "MQ": .mq
            case "MR": .mr
            case "MS": .ms
            case "MT": .mt
            case "MU": .mu
            case "MV": .mv
            case "MW": .mw
            case "MX": .mx
            case "MY": .my
            case "MZ": .mz
            case "NA": .na
            case "NC": .nc
            case "NE": .ne
            case "NG": .ng
            case "NI": .ni
            case "NL": .nl
            case "NO": .no
            case "NP": .np
            case "NR": .nr
            case "NU": .nu
            case "NZ": .nz
            case "OM": .om
            case "PA": .pa
            case "PE": .pe
            case "PF": .pf
            case "PG": .pg
            case "PH": .ph
            case "PK": .pk
            case "PL": .pl
            case "PM": .pm
            case "PN": .pn
            case "PR": .pr
            case "PS": .ps
            case "PT": .pt
            case "PY": .py
            case "QA": .qa
            case "RE": .re
            case "RO": .ro
            case "RS": .rs
            case "RU": .ru
            case "RW": .rw
            case "SA": .sa
            case "SB": .sb
            case "SC": .sc
            case "SD": .sd
            case "SE": .se
            case "SG": .sg
            case "SH": .sh
            case "SI": .si
            case "SJ": .sj
            case "SK": .sk
            case "SL": .sl
            case "SM": .sm
            case "SN": .sn
            case "SO": .so
            case "SR": .sr
            case "SS": .ss
            case "ST": .st
            case "SV": .sv
            case "SX": .sx
            case "SZ": .sz
            case "TA": .ta
            case "TC": .tc
            case "TD": .td
            case "TF": .tf
            case "TG": .tg
            case "TH": .th
            case "TJ": .tj
            case "TK": .tk
            case "TL": .tl
            case "TM": .tm
            case "TN": .tn
            case "TO": .to
            case "TR": .tr
            case "TT": .tt
            case "TV": .tv
            case "TW": .tw
            case "TZ": .tz
            case "UA": .ua
            case "UG": .ug
            case "US": .us
            case "UY": .uy
            case "UZ": .uz
            case "VA": .va
            case "VC": .vc
            case "VE": .ve
            case "VG": .vg
            case "VN": .vn
            case "VU": .vu
            case "WF": .wf
            case "WS": .ws
            case "XK": .xk
            case "YE": .ye
            case "YT": .yt
            case "ZA": .za
            case "ZM": .zm
            case "ZW": .zw
            case "ZZ": .zz
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ac: "AC"
        case .ad: "AD"
        case .ae: "AE"
        case .af: "AF"
        case .ag: "AG"
        case .ai: "AI"
        case .al: "AL"
        case .am: "AM"
        case .ao: "AO"
        case .aq: "AQ"
        case .ar: "AR"
        case .at: "AT"
        case .au: "AU"
        case .aw: "AW"
        case .ax: "AX"
        case .az: "AZ"
        case .ba: "BA"
        case .bb: "BB"
        case .bd: "BD"
        case .be: "BE"
        case .bf: "BF"
        case .bg: "BG"
        case .bh: "BH"
        case .bi: "BI"
        case .bj: "BJ"
        case .bl: "BL"
        case .bm: "BM"
        case .bn: "BN"
        case .bo: "BO"
        case .bq: "BQ"
        case .br: "BR"
        case .bs: "BS"
        case .bt: "BT"
        case .bv: "BV"
        case .bw: "BW"
        case .by: "BY"
        case .bz: "BZ"
        case .ca: "CA"
        case .cd: "CD"
        case .cf: "CF"
        case .cg: "CG"
        case .ch: "CH"
        case .ci: "CI"
        case .ck: "CK"
        case .cl: "CL"
        case .cm: "CM"
        case .cn: "CN"
        case .co: "CO"
        case .cr: "CR"
        case .cv: "CV"
        case .cw: "CW"
        case .cy: "CY"
        case .cz: "CZ"
        case .de: "DE"
        case .dj: "DJ"
        case .dk: "DK"
        case .dm: "DM"
        case .`do`: "DO"
        case .dz: "DZ"
        case .ec: "EC"
        case .ee: "EE"
        case .eg: "EG"
        case .eh: "EH"
        case .er: "ER"
        case .es: "ES"
        case .et: "ET"
        case .fi: "FI"
        case .fj: "FJ"
        case .fk: "FK"
        case .fo: "FO"
        case .fr: "FR"
        case .ga: "GA"
        case .gb: "GB"
        case .gd: "GD"
        case .ge: "GE"
        case .gf: "GF"
        case .gg: "GG"
        case .gh: "GH"
        case .gi: "GI"
        case .gl: "GL"
        case .gm: "GM"
        case .gn: "GN"
        case .gp: "GP"
        case .gq: "GQ"
        case .gr: "GR"
        case .gs: "GS"
        case .gt: "GT"
        case .gu: "GU"
        case .gw: "GW"
        case .gy: "GY"
        case .hk: "HK"
        case .hn: "HN"
        case .hr: "HR"
        case .ht: "HT"
        case .hu: "HU"
        case .id: "ID"
        case .ie: "IE"
        case .il: "IL"
        case .im: "IM"
        case .`in`: "IN"
        case .io: "IO"
        case .iq: "IQ"
        case .`is`: "IS"
        case .it: "IT"
        case .je: "JE"
        case .jm: "JM"
        case .jo: "JO"
        case .jp: "JP"
        case .ke: "KE"
        case .kg: "KG"
        case .kh: "KH"
        case .ki: "KI"
        case .km: "KM"
        case .kn: "KN"
        case .kr: "KR"
        case .kw: "KW"
        case .ky: "KY"
        case .kz: "KZ"
        case .la: "LA"
        case .lb: "LB"
        case .lc: "LC"
        case .li: "LI"
        case .lk: "LK"
        case .lr: "LR"
        case .ls: "LS"
        case .lt: "LT"
        case .lu: "LU"
        case .lv: "LV"
        case .ly: "LY"
        case .ma: "MA"
        case .mc: "MC"
        case .md: "MD"
        case .me: "ME"
        case .mf: "MF"
        case .mg: "MG"
        case .mk: "MK"
        case .ml: "ML"
        case .mm: "MM"
        case .mn: "MN"
        case .mo: "MO"
        case .mq: "MQ"
        case .mr: "MR"
        case .ms: "MS"
        case .mt: "MT"
        case .mu: "MU"
        case .mv: "MV"
        case .mw: "MW"
        case .mx: "MX"
        case .my: "MY"
        case .mz: "MZ"
        case .na: "NA"
        case .nc: "NC"
        case .ne: "NE"
        case .ng: "NG"
        case .ni: "NI"
        case .nl: "NL"
        case .no: "NO"
        case .np: "NP"
        case .nr: "NR"
        case .nu: "NU"
        case .nz: "NZ"
        case .om: "OM"
        case .pa: "PA"
        case .pe: "PE"
        case .pf: "PF"
        case .pg: "PG"
        case .ph: "PH"
        case .pk: "PK"
        case .pl: "PL"
        case .pm: "PM"
        case .pn: "PN"
        case .pr: "PR"
        case .ps: "PS"
        case .pt: "PT"
        case .py: "PY"
        case .qa: "QA"
        case .re: "RE"
        case .ro: "RO"
        case .rs: "RS"
        case .ru: "RU"
        case .rw: "RW"
        case .sa: "SA"
        case .sb: "SB"
        case .sc: "SC"
        case .sd: "SD"
        case .se: "SE"
        case .sg: "SG"
        case .sh: "SH"
        case .si: "SI"
        case .sj: "SJ"
        case .sk: "SK"
        case .sl: "SL"
        case .sm: "SM"
        case .sn: "SN"
        case .so: "SO"
        case .sr: "SR"
        case .ss: "SS"
        case .st: "ST"
        case .sv: "SV"
        case .sx: "SX"
        case .sz: "SZ"
        case .ta: "TA"
        case .tc: "TC"
        case .td: "TD"
        case .tf: "TF"
        case .tg: "TG"
        case .th: "TH"
        case .tj: "TJ"
        case .tk: "TK"
        case .tl: "TL"
        case .tm: "TM"
        case .tn: "TN"
        case .to: "TO"
        case .tr: "TR"
        case .tt: "TT"
        case .tv: "TV"
        case .tw: "TW"
        case .tz: "TZ"
        case .ua: "UA"
        case .ug: "UG"
        case .us: "US"
        case .uy: "UY"
        case .uz: "UZ"
        case .va: "VA"
        case .vc: "VC"
        case .ve: "VE"
        case .vg: "VG"
        case .vn: "VN"
        case .vu: "VU"
        case .wf: "WF"
        case .ws: "WS"
        case .xk: "XK"
        case .ye: "YE"
        case .yt: "YT"
        case .za: "ZA"
        case .zm: "ZM"
        case .zw: "ZW"
        case .zz: "ZZ"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentPagesCheckoutSessionShippingAddressCollection {
    public enum AllowedCountries: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ac
        case ad
        case ae
        case af
        case ag
        case ai
        case al
        case am
        case ao
        case aq
        case ar
        case at
        case au
        case aw
        case ax
        case az
        case ba
        case bb
        case bd
        case be
        case bf
        case bg
        case bh
        case bi
        case bj
        case bl
        case bm
        case bn
        case bo
        case bq
        case br
        case bs
        case bt
        case bv
        case bw
        case by
        case bz
        case ca
        case cd
        case cf
        case cg
        case ch
        case ci
        case ck
        case cl
        case cm
        case cn
        case co
        case cr
        case cv
        case cw
        case cy
        case cz
        case de
        case dj
        case dk
        case dm
        case `do`
        case dz
        case ec
        case ee
        case eg
        case eh
        case er
        case es
        case et
        case fi
        case fj
        case fk
        case fo
        case fr
        case ga
        case gb
        case gd
        case ge
        case gf
        case gg
        case gh
        case gi
        case gl
        case gm
        case gn
        case gp
        case gq
        case gr
        case gs
        case gt
        case gu
        case gw
        case gy
        case hk
        case hn
        case hr
        case ht
        case hu
        case id
        case ie
        case il
        case im
        case `in`
        case io
        case iq
        case `is`
        case it
        case je
        case jm
        case jo
        case jp
        case ke
        case kg
        case kh
        case ki
        case km
        case kn
        case kr
        case kw
        case ky
        case kz
        case la
        case lb
        case lc
        case li
        case lk
        case lr
        case ls
        case lt
        case lu
        case lv
        case ly
        case ma
        case mc
        case md
        case me
        case mf
        case mg
        case mk
        case ml
        case mm
        case mn
        case mo
        case mq
        case mr
        case ms
        case mt
        case mu
        case mv
        case mw
        case mx
        case my
        case mz
        case na
        case nc
        case ne
        case ng
        case ni
        case nl
        case no
        case np
        case nr
        case nu
        case nz
        case om
        case pa
        case pe
        case pf
        case pg
        case ph
        case pk
        case pl
        case pm
        case pn
        case pr
        case ps
        case pt
        case py
        case qa
        case re
        case ro
        case rs
        case ru
        case rw
        case sa
        case sb
        case sc
        case sd
        case se
        case sg
        case sh
        case si
        case sj
        case sk
        case sl
        case sm
        case sn
        case so
        case sr
        case ss
        case st
        case sv
        case sx
        case sz
        case ta
        case tc
        case td
        case tf
        case tg
        case th
        case tj
        case tk
        case tl
        case tm
        case tn
        case to
        case tr
        case tt
        case tv
        case tw
        case tz
        case ua
        case ug
        case us
        case uy
        case uz
        case va
        case vc
        case ve
        case vg
        case vn
        case vu
        case wf
        case ws
        case xk
        case ye
        case yt
        case za
        case zm
        case zw
        case zz
        case other(String)
    }
}
