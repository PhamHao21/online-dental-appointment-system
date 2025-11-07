import { db } from "$lib/server/db";
import { LoaiRang } from "$lib/server/db/schema";
import { json } from "@sveltejs/kit";

export async function GET() {
  const slots = await db.select().from(LoaiRang);
  return json(slots);
}

export async function POST({ request }) {
  const data = await request.json();
  const result = await db
    .insert(LoaiRang)
    .values({
      loairangid: data.loairangid,
      tenloai: data.tenloai,
      mota: data.mota,
    })
    .returning();

  return json(result[0]);
}
