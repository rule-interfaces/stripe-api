public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodDetailsPaymentRecordEps: Hashable, Sendable, JSON.Coded {
        public var bank: Stripe.PaymentMethodDetailsPaymentRecordEps.Bank?
        public var verifiedName: String?

        public init(bank: Stripe.PaymentMethodDetailsPaymentRecordEps.Bank? = nil, verifiedName: String? = nil) {
            self.bank = bank
            self.verifiedName = verifiedName
        }
    }
}

extension Stripe.PaymentMethodDetailsPaymentRecordEps.Bank {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "arzte_und_apotheker_bank": .arzteUndApothekerBank
            case "austrian_anadi_bank_ag": .austrianAnadiBankAg
            case "bank_austria": .bankAustria
            case "bankhaus_carl_spangler": .bankhausCarlSpangler
            case "bankhaus_schelhammer_und_schattera_ag": .bankhausSchelhammerUndSchatteraAg
            case "bawag_psk_ag": .bawagPskAg
            case "bks_bank_ag": .bksBankAg
            case "brull_kallmus_bank_ag": .brullKallmusBankAg
            case "btv_vier_lander_bank": .btvVierLanderBank
            case "capital_bank_grawe_gruppe_ag": .capitalBankGraweGruppeAg
            case "deutsche_bank_ag": .deutscheBankAg
            case "dolomitenbank": .dolomitenbank
            case "easybank_ag": .easybankAg
            case "erste_bank_und_sparkassen": .ersteBankUndSparkassen
            case "hypo_alpeadriabank_international_ag": .hypoAlpeadriabankInternationalAg
            case "hypo_bank_burgenland_aktiengesellschaft": .hypoBankBurgenlandAktiengesellschaft
            case "hypo_noe_lb_fur_niederosterreich_u_wien": .hypoNoeLbFurNiederosterreichUWien
            case "hypo_oberosterreich_salzburg_steiermark": .hypoOberosterreichSalzburgSteiermark
            case "hypo_tirol_bank_ag": .hypoTirolBankAg
            case "hypo_vorarlberg_bank_ag": .hypoVorarlbergBankAg
            case "marchfelder_bank": .marchfelderBank
            case "oberbank_ag": .oberbankAg
            case "raiffeisen_bankengruppe_osterreich": .raiffeisenBankengruppeOsterreich
            case "schoellerbank_ag": .schoellerbankAg
            case "sparda_bank_wien": .spardaBankWien
            case "volksbank_gruppe": .volksbankGruppe
            case "volkskreditbank_ag": .volkskreditbankAg
            case "vr_bank_braunau": .vrBankBraunau
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .arzteUndApothekerBank: "arzte_und_apotheker_bank"
        case .austrianAnadiBankAg: "austrian_anadi_bank_ag"
        case .bankAustria: "bank_austria"
        case .bankhausCarlSpangler: "bankhaus_carl_spangler"
        case .bankhausSchelhammerUndSchatteraAg: "bankhaus_schelhammer_und_schattera_ag"
        case .bawagPskAg: "bawag_psk_ag"
        case .bksBankAg: "bks_bank_ag"
        case .brullKallmusBankAg: "brull_kallmus_bank_ag"
        case .btvVierLanderBank: "btv_vier_lander_bank"
        case .capitalBankGraweGruppeAg: "capital_bank_grawe_gruppe_ag"
        case .deutscheBankAg: "deutsche_bank_ag"
        case .dolomitenbank: "dolomitenbank"
        case .easybankAg: "easybank_ag"
        case .ersteBankUndSparkassen: "erste_bank_und_sparkassen"
        case .hypoAlpeadriabankInternationalAg: "hypo_alpeadriabank_international_ag"
        case .hypoBankBurgenlandAktiengesellschaft: "hypo_bank_burgenland_aktiengesellschaft"
        case .hypoNoeLbFurNiederosterreichUWien: "hypo_noe_lb_fur_niederosterreich_u_wien"
        case .hypoOberosterreichSalzburgSteiermark: "hypo_oberosterreich_salzburg_steiermark"
        case .hypoTirolBankAg: "hypo_tirol_bank_ag"
        case .hypoVorarlbergBankAg: "hypo_vorarlberg_bank_ag"
        case .marchfelderBank: "marchfelder_bank"
        case .oberbankAg: "oberbank_ag"
        case .raiffeisenBankengruppeOsterreich: "raiffeisen_bankengruppe_osterreich"
        case .schoellerbankAg: "schoellerbank_ag"
        case .spardaBankWien: "sparda_bank_wien"
        case .volksbankGruppe: "volksbank_gruppe"
        case .volkskreditbankAg: "volkskreditbank_ag"
        case .vrBankBraunau: "vr_bank_braunau"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentMethodDetailsPaymentRecordEps {
    public enum Bank: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case arzteUndApothekerBank
        case austrianAnadiBankAg
        case bankAustria
        case bankhausCarlSpangler
        case bankhausSchelhammerUndSchatteraAg
        case bawagPskAg
        case bksBankAg
        case brullKallmusBankAg
        case btvVierLanderBank
        case capitalBankGraweGruppeAg
        case deutscheBankAg
        case dolomitenbank
        case easybankAg
        case ersteBankUndSparkassen
        case hypoAlpeadriabankInternationalAg
        case hypoBankBurgenlandAktiengesellschaft
        case hypoNoeLbFurNiederosterreichUWien
        case hypoOberosterreichSalzburgSteiermark
        case hypoTirolBankAg
        case hypoVorarlbergBankAg
        case marchfelderBank
        case oberbankAg
        case raiffeisenBankengruppeOsterreich
        case schoellerbankAg
        case spardaBankWien
        case volksbankGruppe
        case volkskreditbankAg
        case vrBankBraunau
        case other(String)
    }
}
