import { json } from "@sveltejs/kit";
import { otpStorage } from "$lib/server/otpStore.js";

export async function POST({ request }) {
  try {
    const { phoneNumber } = await request.json();

    const phoneRegex = /^(0|\+84)[3|5|7|8|9][0-9]{8}$/;
    if (!phoneRegex.test(phoneNumber)) {
      return json(
        {
          error: "Số điện thoại không hợp lệ. VD: 0912345678",
        },
        { status: 400 }
      );
    }

    //random 6 so otp
    const otp = Math.floor(100000 + Math.random() * 900000).toString();

    let normalizedPhone = phoneNumber;
    if (phoneNumber.startsWith("+84")) {
      normalizedPhone = "0" + phoneNumber.slice(3);
    }

    // Lưu OTP vào storage (5 phút)
    otpStorage.set(normalizedPhone, {
      otp,
      expiry: Date.now() + 5 * 60 * 1000,
    });

    // Tự động xóa sau 5 phút
    setTimeout(() => {
      otpStorage.delete(normalizedPhone);
    }, 5 * 60 * 1000);

    console.log(`OTP cho ${normalizedPhone}: ${otp}`);

    return json({
      success: true,
      message: "Mã OTP đã được gửi (kiểm tra console)",
      otpForDemo: otp, // ← Trả về OTP luôn để test
    });
  } catch (error) {
    console.error("Lỗi gửi OTP:", error);
    return json(
      {
        error: "Lỗi hệ thống",
      },
      { status: 500 }
    );
  }
}
