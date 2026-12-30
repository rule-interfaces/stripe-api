import JSON
public import Stripe

extension Stripe.Example {
    public enum Kind: String, Hashable, Sendable {
        case account
        case balanceTransaction = "balance_transaction"
        case billingPortalSession = "billing_portal.session"
        case charge
        case checkoutSession = "checkout.session"
        case coupon
        case customer
        case discount
        case dispute
        case event
        case invoice
        case invoicePayment = "invoice_payment"
        case lineItem = "line_item"
        case paymentIntent = "payment_intent"
        case paymentMethod = "payment_method"
        case paymentMethodCard = "payment_method_card"
        case payout
        case price
        case recurring
        case refund
        case subscription
        case subscriptionItem = "subscription_item"
        case transfer
        case list
    }
}

extension Stripe.Example.Kind {

    // SOURCE: https://github.com/stripe/openapi, latest/openapi.spec3.json at 900f92c: the required members of each schema
    var sample: String {
        switch self {
        case .account:
            #"{"object":"account","id":""}"#

        case .balanceTransaction:
            #"{"object":"balance_transaction","amount":0,"available_on":0,"balance_type":"issuing","created":0,"currency":"eur","fee":0,"fee_details":[],"id":"","net":0,"reporting_category":"","status":"","type":"adjustment"}"#

        case .billingPortalSession:
            #"{"object":"billing_portal.session","configuration":"","created":0,"customer":"","id":"","livemode":false,"url":""}"#

        case .charge:
            #"{"object":"charge","amount":0,"amount_captured":0,"amount_refunded":0,"billing_details":{},"captured":false,"created":0,"currency":"eur","disputed":false,"id":"","livemode":false,"metadata":{},"paid":false,"refunded":false,"status":"failed"}"#

        case .checkoutSession:
            #"{"object":"checkout.session","automatic_tax":{"enabled":false},"created":0,"custom_fields":[],"custom_text":{},"expires_at":0,"id":"","livemode":false,"mode":"payment","payment_method_types":[],"payment_status":"no_payment_required","shipping_options":[]}"#

        case .coupon:
            #"{"object":"coupon","created":0,"duration":"forever","id":"","livemode":false,"times_redeemed":0,"valid":false}"#

        case .customer:
            #"{"object":"customer","created":0,"id":"","livemode":false}"#

        case .discount:
            #"{"object":"discount","id":"","source":{"type":"coupon"},"start":0}"#

        case .dispute:
            #"{"object":"dispute","amount":0,"balance_transactions":[],"charge":"","created":0,"currency":"eur","enhanced_eligibility_types":[],"evidence":{"enhanced_evidence":{}},"evidence_details":{"enhanced_eligibility":{},"has_evidence":false,"past_due":false,"submission_count":0,"submission_method":"manual"},"id":"","is_charge_refundable":false,"livemode":false,"metadata":{},"reason":"","status":"appeal_needs_response"}"#

        case .event:
            #"{"object":"event","created":0,"data":{"object":{}},"id":"","livemode":false,"pending_webhooks":0,"type":""}"#

        case .invoice:
            #"{"object":"invoice","amount_due":0,"amount_overpaid":0,"amount_paid":0,"amount_paid_off_stripe":0,"amount_remaining":0,"amount_shipping":0,"attempt_count":0,"attempted":false,"auto_advance":false,"automatic_tax":{"enabled":false},"collection_method":"charge_automatically","created":0,"currency":"eur","customer":"","default_tax_rates":[],"discounts":[],"id":"","issuer":{"type":"account"},"lines":{"data":[],"has_more":false,"object":"list","url":""},"livemode":false,"payment_settings":{},"period_end":0,"period_start":0,"post_payment_credit_notes_amount":0,"pre_payment_credit_notes_amount":0,"starting_balance":0,"status_transitions":{},"subtotal":0,"total":0}"#

        case .invoicePayment:
            #"{"object":"invoice_payment","amount_requested":0,"created":0,"currency":"","id":"","invoice":"","is_default":false,"livemode":false,"payment":{"type":"charge"},"status":"","status_transitions":{}}"#

        case .lineItem:
            #"{"object":"line_item","amount":0,"currency":"eur","discountable":false,"discounts":[],"id":"","livemode":false,"metadata":{},"period":{"end":0,"start":0},"subtotal":0}"#

        case .paymentIntent:
            #"{"object":"payment_intent","created":0,"id":"","livemode":false,"status":"canceled"}"#

        case .paymentMethod:
            #"{"object":"payment_method","billing_details":{},"created":0,"id":"","livemode":false,"type":"acss_debit"}"#

        case .paymentMethodCard:
            #"{"brand":"","exp_month":0,"exp_year":0,"funding":"","last4":""}"#

        case .payout:
            #"{"object":"payout","amount":0,"arrival_date":0,"automatic":false,"created":0,"currency":"eur","id":"","livemode":false,"method":"","reconciliation_status":"completed","source_type":"","status":"","type":"bank_account"}"#

        case .price:
            #"{"object":"price","active":false,"billing_scheme":"per_unit","created":0,"currency":"eur","id":"","livemode":false,"metadata":{},"product":"","type":"one_time"}"#

        case .recurring:
            #"{"interval":"day","interval_count":0,"usage_type":"licensed"}"#

        case .refund:
            #"{"object":"refund","amount":0,"created":0,"currency":"eur","id":""}"#

        case .subscription:
            #"{"object":"subscription","automatic_tax":{"enabled":false},"billing_cycle_anchor":0,"billing_mode":{"type":"classic"},"billing_schedules":[],"cancel_at_period_end":false,"collection_method":"charge_automatically","created":0,"currency":"eur","customer":"","discounts":[],"id":"","invoice_settings":{"issuer":{"type":"account"}},"items":{"data":[],"has_more":false,"object":"list","url":""},"livemode":false,"metadata":{},"start_date":0,"status":"active"}"#

        case .subscriptionItem:
            #"{"object":"subscription_item","created":0,"current_period_end":0,"current_period_start":0,"discounts":[],"id":"","metadata":{},"price":{"active":false,"billing_scheme":"per_unit","created":0,"currency":"eur","id":"","livemode":false,"metadata":{},"object":"price","product":"","type":"one_time"},"subscription":""}"#

        case .transfer:
            #"{"object":"transfer","amount":0,"amount_reversed":0,"created":0,"currency":"eur","id":"","livemode":false,"metadata":{},"reversals":{"data":[],"has_more":false,"object":"list","url":""},"reversed":false}"#

        case .list:
            #"{"object":"list","data":[],"has_more":false,"url":""}"#
        }
    }
}

extension Stripe.Example.Kind {
    var shape: JSON.Shape {
        switch self {
        case .account: Stripe.Account.shape
        case .balanceTransaction: Stripe.BalanceTransaction.shape
        case .billingPortalSession: Stripe.BillingPortalSession.shape
        case .charge: Stripe.Charge.shape
        case .checkoutSession: Stripe.CheckoutSession.shape
        case .coupon: Stripe.Coupon.shape
        case .customer: Stripe.Customer.shape
        case .discount: Stripe.Discount.shape
        case .dispute: Stripe.Dispute.shape
        case .event: Stripe.Event.shape
        case .invoice: Stripe.Invoice.shape
        case .invoicePayment: Stripe.InvoicePayment.shape
        case .lineItem: Stripe.LineItem.shape
        case .paymentIntent: Stripe.PaymentIntent.shape
        case .paymentMethod: Stripe.PaymentMethod.shape
        case .paymentMethodCard: Stripe.PaymentMethodCard.shape
        case .payout: Stripe.Payout.shape
        case .price: Stripe.Price.shape
        case .recurring: Stripe.Recurring.shape
        case .refund: Stripe.Refund.shape
        case .subscription: Stripe.Subscription.shape
        case .subscriptionItem: Stripe.SubscriptionItem.shape
        case .transfer: Stripe.Transfer.shape
        case .list: .any
        }
    }
}
