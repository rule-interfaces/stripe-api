public import Stripe

extension Stripe.Webhook {
    public enum Laws {}
}

extension Stripe.Webhook.Laws {
    public static func reads(_ call: Stripe.Webhook.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Stripe.Webhook.router)
    }
}
