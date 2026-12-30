import Interface
import Interface_Test_Support
public import Stripe

extension Stripe.API.Coupons {
    public static func holding(_ coupons: [Stripe.Coupon] = []) -> Self {
        var held = Self(answering: Interface::Interface.Unimplemented.Answer<Self> { _ in })
        held = Self(answering: Interface::Interface.Replaced(held, Get.self) { input throws(Stripe.Failure) in try coupons.held(input.coupon, "coupon") })
        return held
    }
}
