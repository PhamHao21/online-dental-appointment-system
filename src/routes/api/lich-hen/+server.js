import { db } from "$lib/server/db";
import { LichHen } from "$lib/server/db/schema";
import { json } from "@sveltejs/kit";
import { eq } from "drizzle-orm";

export async function GET({ locals }) {
  if (!locals.user) {
    return new Response("Unauthorized", { status: 401 });
  }
  console.log("Current user:", locals.user);

  let items;

  if (locals.user.role === "admin") {
    items = await db.select().from(LichHen);
  } else {
    items = await db
      .select()
      .from(LichHen)
      .where(eq(LichHen.id, locals.user.id));
  }

  return json(items);
}

export async function POST({ request, locals }) {
  if (!locals.user) {
    return new Response("Unauthorized", { status: 401 });
  }
  const data = await request.json();
  const result = await db
    .insert(LichHen)
    .values({
      id: locals.user.id, // <-- dùng id của user đang đăng nhập
      nhasiid: Number(data.nhasiid),
      dichvuid: Number(data.dichvuid),
      thoigian:
        typeof data.thoigian === "string"
          ? new Date(data.thoigian)
          : data.thoigian,
      trangthai: data.trangthai || "cho_xac_nhan",
    })
    .returning();

  return json(result[0]);
}
