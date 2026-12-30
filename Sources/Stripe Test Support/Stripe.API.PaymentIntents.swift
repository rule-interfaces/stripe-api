import Interface
import Interface_Test_Support
public import Stripe

extension Stripe.API.PaymentIntents {
    public static func holding(_ intents: [Stripe.PaymentIntent] = []) -> Self {
        var held = Self(answering: Interface::Interface.Unimplemented.Answer<Self> { _ in })
        held = Self(answering: Interface::Interface.Replaced(held, Get.self) { input throws(Stripe.Failure) in try intents.held(input.intent, "payment intent") })
        held = Self(
            answering: Interface::Interface.Replaced(held, Create.self) { input throws(Stripe.Failure) in
                let create = input.request
                guard create.amount > 0 else { throw .refused(.invalid("amount"), .badRequest) }
                var intent = Stripe.PaymentIntent.invented(
                    "pi_test_" + (input.headers.idempotencyKey ?? "1"),
                    status: create.confirm == true && create.paymentMethod != nil ? .succeeded : .requiresPaymentMethod
                )
                intent.clientSecret = intent.id + "_secret_test"
                intent.amount = create.amount
                intent.currency = create.currency
                intent.customer = create.customer.map { .text($0) }
                intent.description = create.description
                intent.metadata = create.metadata
                intent.paymentMethod = create.paymentMethod.map { .id($0) }
                intent.receiptEmail = create.receiptEmail
                intent.statementDescriptorSuffix = create.statementDescriptorSuffix
                return intent
            }
        )
        held = Self(
            answering: Interface::Interface.Replaced(held, Confirm.self) { input throws(Stripe.Failure) in
                var intent = try intents.held(input.intent, "payment intent")
                if let method = input.request.paymentMethod { intent.paymentMethod = .id(method) }
                guard intent.paymentMethod != nil else { throw .refused(.invalid("payment_method"), .badRequest) }
                intent.status = .succeeded
                return intent
            }
        )
        return held
    }
}
