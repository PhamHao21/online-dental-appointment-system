import { json } from "@sveltejs/kit";
import { otpStorage } from "$lib/server/otpStore.js";

export async function POST({ request }) {
  try {
    const { phoneNumber, otp } = await request.json();

    let normalizedPhone = phoneNumber;
    if (phoneNumber.startsWith("+84")) {
      normalizedPhone = "0" + phoneNumber.slice(3);
    }

    // Lấy OTP đã lưu
    const storedData = otpStorage.get(normalizedPhone);

    if (!storedData) {
      return json(
        {
          error: "Mã OTP không tồn tại hoặc đã hết hạn",
        },
        { status: 400 }
      );
    }

    // Kiểm tra thời hạn
    if (Date.now() > storedData.expiry) {
      otpStorage.delete(normalizedPhone);
      return json(
        {
          error: "Mã OTP đã hết hạn. Vui lòng gửi lại.",
        },
        { status: 400 }
      );
    }

    // Kiểm tra mã OTP
    if (storedData.otp !== otp) {
      return json(
        {
          error: "Mã OTP không chính xác",
        },
        { status: 400 }
      );
    }

    // OTP đúng → Xóa khỏi storage
    otpStorage.delete(normalizedPhone);

    console.log("OTP verify:", normalizedPhone);

    return json({
      success: true,
      message: "Xác thực thành công",
    });
  } catch (error) {
    console.error("Lỗi verify OTP:", error);
    return json(
      {
        error: "Lỗi hệ thống",
      },
      { status: 500 }
    );
  }
}
