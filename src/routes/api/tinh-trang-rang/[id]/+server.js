import { db } from "$lib/server/db";
import { TinhTrangRang } from "$lib/server/db/schema";
import { json } from "@sveltejs/kit";
import { eq } from "drizzle-orm";

export async function GET({ params }) {
  const id = Number(params.id);
  const [item] = await db
    .select()
    .from(TinhTrangRang)
    .where(eq(TinhTrangRang.tinhtrangid, id));
  return json(item);
}

export async function PUT({ params, request }) {
  const id = Number(params.id);
  const data = await request.json();
  const updated = await db
    .update(TinhTrangRang)
    .set(data)
    .where(eq(TinhTrangRang.tinhtrangid, id))
    .returning();
  return json(updated);
}

export async function DELETE({ params }) {
  const id = Number(params.id);
  await db.delete(TinhTrangRang).where(eq(TinhTrangRang.tinhtrangid, id));
  return json({ success: true });
}
