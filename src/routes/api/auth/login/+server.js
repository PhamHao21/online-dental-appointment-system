import { json } from "@sveltejs/kit";
import { db } from "$lib/server/db";
import { Users } from "$lib/server/db/schema";
import { lucia } from "$lib/server/auth";
import { eq } from "drizzle-orm";

export async function POST({ request, cookies }) {
  try {
    const { sodt, matkhau } = await request.json();

    if (!sodt || !matkhau) {
      return json({ error: "Vui lòng nhập đầy đủ thông tin" }, { status: 400 });
    }

    const [user] = await db
      .select()
      .from(Users)
      .where(eq(Users.sodt, sodt))
      .limit(1);

    if (!user)
      return json(
        { error: "Số điện thoại chưa được đăng ký" },
        { status: 400 }
      );
    if (user.matkhau !== matkhau)
      return json({ error: "Sai mật khẩu" }, { status: 400 });

    const session = await lucia.createSession(user.id.toString(), {});
    const sessionCookie = lucia.createSessionCookie(session.id);

    cookies.set(sessionCookie.name, sessionCookie.value, {
      path: "/",
      ...sessionCookie.attributes,
    });

    return json({
      success: true,
      message: "Đăng nhập thành công",
      user: {
        id: user.id,
        hoten: user.hoten,
        sodt: user.sodt,
        role: user.role,
      },
    });
  } catch (error) {
    console.error("Lỗi đăng nhập:", error);
    return json({ error: "Lỗi hệ thống" }, { status: 500 });
  }
}
