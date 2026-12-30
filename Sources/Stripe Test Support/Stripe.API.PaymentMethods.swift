import Interface
import Interface_Test_Support
public import Stripe

extension Stripe.API.PaymentMethods {
    public static func holding(_ methods: [Stripe.PaymentMethod] = []) -> Self {
        var held = Self(answering: Interface::Interface.Unimplemented.Answer<Self> { _ in })
        held = Self(answering: Interface::Interface.Replaced(held, Get.self) { input throws(Stripe.Failure) in try methods.held(input.paymentMethod, "payment method") })
        held = Self(
            answering: Interface::Interface.Replaced(held, Attach.self) { input throws(Stripe.Failure) in
                var method = try methods.held(input.paymentMethod, "payment method")
                method.customer = input.request.customer.map { .id($0) }
                return method
            }
        )
        return held
    }
}
