import { json } from "@sveltejs/kit";
import { db } from "$lib/server/db";
import { Users } from "$lib/server/db/schema";
import { eq } from "drizzle-orm";
import { randomUUID } from "crypto";

export async function POST({ request }) {
  try {
    const { hoten, sodt, matkhau } = await request.json();

    if (!hoten || !sodt || !matkhau) {
      return json({ error: "Vui lòng điền đầy đủ thông tin" }, { status: 400 });
    }

    const existingUser = await db
      .select()
      .from(Users)
      .where(eq(Users.sodt, sodt))
      .limit(1);
    if (existingUser.length > 0) {
      return json({ error: "Số điện thoại đã được đăng ký" }, { status: 400 });
    }

    const [newUser] = await db
      .insert(Users)
      .values({
        id: randomUUID(),
        hoten,
        sodt,
        matkhau,
        role: "user",
      })
      .returning();

    return json({
      success: true,
      message: "Đăng ký thành công",
      id: newUser.id,
    });
  } catch (error) {
    console.error("Lỗi đăng ký:", error);
    return json({ error: "Lỗi hệ thống" }, { status: 500 });
  }
}
