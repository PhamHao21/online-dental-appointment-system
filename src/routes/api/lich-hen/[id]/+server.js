import { db } from "$lib/server/db";
import { LichHen } from "$lib/server/db/schema";
import { json } from "@sveltejs/kit";
import { eq } from "drizzle-orm";

export async function GET({ params }) {
  const result = await db
    .select()
    .from(LichHen)
    .where(eq(LichHen.lichhenid, Number(params.id)));
  return json(result[0]);
}

export async function PUT({ params, request }) {
  const body = await request.json();
  if (body.trangthai) {
    await db
      .update(LichHen)
      .set({ trangthai: body.trangthai })
      .where(eq(LichHen.lichhenid, Number(params.id)));
    return json({ success: true });
  }

  await db
    .update(LichHen)
    .set({
      id: body.id,
      nhasiid: body.nhasiid,
      dichvuid: body.dichvuid,
      thoigian: body.thoigian,
      trangthai: body.trangthai,
    })
    .where(eq(LichHen.lichhenid, Number(params.id)));

  return json({ success: true });
}

export async function DELETE({ params }) {
  await db.delete(LichHen).where(eq(LichHen.lichhenid, Number(params.id)));
  return new Response(null, { status: 204 });
}
