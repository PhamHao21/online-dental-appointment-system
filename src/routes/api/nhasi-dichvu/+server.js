import { db } from "$lib/server/db";
import { NhaSiDichVu } from "$lib/server/db/schema";
import { json } from "@sveltejs/kit";
import { eq } from "drizzle-orm";

export async function GET({ url }) {
  const nhasiid = url.searchParams.get("nhasiid");

  if (nhasiid) {
    const items = await db
      .select()
      .from(NhaSiDichVu)
      .where(eq(NhaSiDichVu.nhasiid, Number(nhasiid)));
    return json(items);
  }

  const items = await db.select().from(NhaSiDichVu);
  return json(items);
}

export async function POST({ request }) {
  const data = await request.json();
  const result = await db
    .insert(NhaSiDichVu)
    .values({
      nhasiid: Number(data.nhasiid),
      dichvuid: Number(data.dichvuid),
    })
    .returning();
  return json(result[0], { status: 201 });
}

export async function DELETE({ url }) {
  const nhasiid = url.searchParams.get("nhasiid");

  if (nhasiid) {
    await db
      .delete(NhaSiDichVu)
      .where(eq(NhaSiDichVu.nhasiid, Number(nhasiid)));
    return json({ success: true });
  }

  return json({ success: false }, { status: 400 });
}
