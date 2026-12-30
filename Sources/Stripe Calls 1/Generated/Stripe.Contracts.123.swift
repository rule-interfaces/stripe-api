public import Stripe_Contracts_6
public import Stripe_Types
public import Stripe_Types_5

extension Stripe.Path {
    public struct PaymentMethodConfigurations: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var paymentMethodConfigurations: Stripe.Path.PaymentMethodConfigurations { .init(contract: contract) }
}

extension Stripe.Path.PaymentMethodConfigurations {
    public func list(
        active: Bool? = nil,
        application: Stripe.Change<String>? = nil,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts6.PaymentMethodConfigurations.Reply.List {
        try await self.contract.paymentMethodConfigurations.list(
            StripeContracts6.PaymentMethodConfigurations.Request.ListQuery(
                active: active,
                application: application,
                endingBefore: endingBefore,
                expand: expand,
                limit: limit,
                startingAfter: startingAfter
            )
        )
    }

    public func create(
        acssDebit: StripeContracts6.PaymentMethodConfigurations.Request.Create.AcssDebit? = nil,
        affirm: StripeContracts6.PaymentMethodConfigurations.Request.Create.Affirm? = nil,
        afterpayClearpay: StripeContracts6.PaymentMethodConfigurations.Request.Create.AfterpayClearpay? = nil,
        alipay: StripeContracts6.PaymentMethodConfigurations.Request.Create.Alipay? = nil,
        alma: StripeContracts6.PaymentMethodConfigurations.Request.Create.Alma? = nil,
        amazonPay: StripeContracts6.PaymentMethodConfigurations.Request.Create.AmazonPay? = nil,
        applePay: StripeContracts6.PaymentMethodConfigurations.Request.Create.ApplePay? = nil,
        applePayLater: StripeContracts6.PaymentMethodConfigurations.Request.Create.ApplePayLater? = nil,
        auBecsDebit: StripeContracts6.PaymentMethodConfigurations.Request.Create.AuBecsDebit? = nil,
        bacsDebit: StripeContracts6.PaymentMethodConfigurations.Request.Create.BacsDebit? = nil,
        bancontact: StripeContracts6.PaymentMethodConfigurations.Request.Create.Bancontact? = nil,
        billie: StripeContracts6.PaymentMethodConfigurations.Request.Create.Billie? = nil,
        bizum: StripeContracts6.PaymentMethodConfigurations.Request.Create.Bizum? = nil,
        blik: StripeContracts6.PaymentMethodConfigurations.Request.Create.Blik? = nil,
        boleto: StripeContracts6.PaymentMethodConfigurations.Request.Create.Boleto? = nil,
        card: StripeContracts6.PaymentMethodConfigurations.Request.Create.Card? = nil,
        cartesBancaires: StripeContracts6.PaymentMethodConfigurations.Request.Create.CartesBancaires? = nil,
        cashapp: StripeContracts6.PaymentMethodConfigurations.Request.Create.Cashapp? = nil,
        crypto: StripeContracts6.PaymentMethodConfigurations.Request.Create.Crypto? = nil,
        customerBalance: StripeContracts6.PaymentMethodConfigurations.Request.Create.CustomerBalance? = nil,
        eps: StripeContracts6.PaymentMethodConfigurations.Request.Create.Eps? = nil,
        expand: [String]? = nil,
        fpx: StripeContracts6.PaymentMethodConfigurations.Request.Create.Fpx? = nil,
        frMealVoucherConecs: StripeContracts6.PaymentMethodConfigurations.Request.Create.FrMealVoucherConecs? = nil,
        giropay: StripeContracts6.PaymentMethodConfigurations.Request.Create.Giropay? = nil,
        googlePay: StripeContracts6.PaymentMethodConfigurations.Request.Create.GooglePay? = nil,
        grabpay: StripeContracts6.PaymentMethodConfigurations.Request.Create.Grabpay? = nil,
        ideal: StripeContracts6.PaymentMethodConfigurations.Request.Create.Ideal? = nil,
        jcb: StripeContracts6.PaymentMethodConfigurations.Request.Create.Jcb? = nil,
        kakaoPay: StripeContracts6.PaymentMethodConfigurations.Request.Create.KakaoPay? = nil,
        klarna: StripeContracts6.PaymentMethodConfigurations.Request.Create.Klarna? = nil,
        konbini: StripeContracts6.PaymentMethodConfigurations.Request.Create.Konbini? = nil,
        krCard: StripeContracts6.PaymentMethodConfigurations.Request.Create.KrCard? = nil,
        link: StripeContracts6.PaymentMethodConfigurations.Request.Create.Link? = nil,
        mbWay: StripeContracts6.PaymentMethodConfigurations.Request.Create.MbWay? = nil,
        mobilepay: StripeContracts6.PaymentMethodConfigurations.Request.Create.Mobilepay? = nil,
        multibanco: StripeContracts6.PaymentMethodConfigurations.Request.Create.Multibanco? = nil,
        name: String? = nil,
        naverPay: StripeContracts6.PaymentMethodConfigurations.Request.Create.NaverPay? = nil,
        nzBankAccount: StripeContracts6.PaymentMethodConfigurations.Request.Create.NzBankAccount? = nil,
        oxxo: StripeContracts6.PaymentMethodConfigurations.Request.Create.Oxxo? = nil,
        p24: StripeContracts6.PaymentMethodConfigurations.Request.Create.P24? = nil,
        parent: String? = nil,
        payByBank: StripeContracts6.PaymentMethodConfigurations.Request.Create.PayByBank? = nil,
        payco: StripeContracts6.PaymentMethodConfigurations.Request.Create.Payco? = nil,
        paynow: StripeContracts6.PaymentMethodConfigurations.Request.Create.Paynow? = nil,
        paypal: StripeContracts6.PaymentMethodConfigurations.Request.Create.Paypal? = nil,
        paypay: StripeContracts6.PaymentMethodConfigurations.Request.Create.Paypay? = nil,
        payto: StripeContracts6.PaymentMethodConfigurations.Request.Create.Payto? = nil,
        pix: StripeContracts6.PaymentMethodConfigurations.Request.Create.Pix? = nil,
        promptpay: StripeContracts6.PaymentMethodConfigurations.Request.Create.Promptpay? = nil,
        revolutPay: StripeContracts6.PaymentMethodConfigurations.Request.Create.RevolutPay? = nil,
        samsungPay: StripeContracts6.PaymentMethodConfigurations.Request.Create.SamsungPay? = nil,
        satispay: StripeContracts6.PaymentMethodConfigurations.Request.Create.Satispay? = nil,
        scalapay: StripeContracts6.PaymentMethodConfigurations.Request.Create.Scalapay? = nil,
        sepaDebit: StripeContracts6.PaymentMethodConfigurations.Request.Create.SepaDebit? = nil,
        sequra: StripeContracts6.PaymentMethodConfigurations.Request.Create.Sequra? = nil,
        sofort: StripeContracts6.PaymentMethodConfigurations.Request.Create.Sofort? = nil,
        sunbit: StripeContracts6.PaymentMethodConfigurations.Request.Create.Sunbit? = nil,
        swish: StripeContracts6.PaymentMethodConfigurations.Request.Create.Swish? = nil,
        twint: StripeContracts6.PaymentMethodConfigurations.Request.Create.Twint? = nil,
        upi: StripeContracts6.PaymentMethodConfigurations.Request.Create.Upi? = nil,
        usBankAccount: StripeContracts6.PaymentMethodConfigurations.Request.Create.UsBankAccount? = nil,
        wechatPay: StripeContracts6.PaymentMethodConfigurations.Request.Create.WechatPay? = nil,
        wero: StripeContracts6.PaymentMethodConfigurations.Request.Create.Wero? = nil,
        zip: StripeContracts6.PaymentMethodConfigurations.Request.Create.Zip? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.PaymentMethodConfiguration {
        try await self.contract.paymentMethodConfigurations.create(
            StripeContracts6.PaymentMethodConfigurations.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts6.PaymentMethodConfigurations.Request.Create(
                acssDebit: acssDebit,
                affirm: affirm,
                afterpayClearpay: afterpayClearpay,
                alipay: alipay,
                alma: alma,
                amazonPay: amazonPay,
                applePay: applePay,
                applePayLater: applePayLater,
                auBecsDebit: auBecsDebit,
                bacsDebit: bacsDebit,
                bancontact: bancontact,
                billie: billie,
                bizum: bizum,
                blik: blik,
                boleto: boleto,
                card: card,
                cartesBancaires: cartesBancaires,
                cashapp: cashapp,
                crypto: crypto,
                customerBalance: customerBalance,
                eps: eps,
                expand: expand,
                fpx: fpx,
                frMealVoucherConecs: frMealVoucherConecs,
                giropay: giropay,
                googlePay: googlePay,
                grabpay: grabpay,
                ideal: ideal,
                jcb: jcb,
                kakaoPay: kakaoPay,
                klarna: klarna,
                konbini: konbini,
                krCard: krCard,
                link: link,
                mbWay: mbWay,
                mobilepay: mobilepay,
                multibanco: multibanco,
                name: name,
                naverPay: naverPay,
                nzBankAccount: nzBankAccount,
                oxxo: oxxo,
                p24: p24,
                parent: parent,
                payByBank: payByBank,
                payco: payco,
                paynow: paynow,
                paypal: paypal,
                paypay: paypay,
                payto: payto,
                pix: pix,
                promptpay: promptpay,
                revolutPay: revolutPay,
                samsungPay: samsungPay,
                satispay: satispay,
                scalapay: scalapay,
                sepaDebit: sepaDebit,
                sequra: sequra,
                sofort: sofort,
                sunbit: sunbit,
                swish: swish,
                twint: twint,
                upi: upi,
                usBankAccount: usBankAccount,
                wechatPay: wechatPay,
                wero: wero,
                zip: zip
            )
        )
    }
}
