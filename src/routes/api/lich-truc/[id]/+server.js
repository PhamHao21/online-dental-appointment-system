import { db } from "$lib/server/db";
import { LichTrucNhaSi } from "$lib/server/db/schema";
import { json } from "@sveltejs/kit";
import { eq } from "drizzle-orm";

export async function GET({ params }) {
  const result = await db
    .select()
    .from(LichTrucNhaSi)
    .where(eq(LichTrucNhaSi.lichtrucid, Number(params.id)));
  return json(result[0]);
}

export async function PUT({ params, request }) {
  const data = await request.json();

  const updated = await db
    .update(LichTrucNhaSi)
    .set({
      nhasiid: Number(data.nhasiid),
      thoigianstart:
        typeof data.thoigianstart === "string"
          ? new Date(data.thoigianstart)
          : data.thoigianstart,
      thoigianend:
        typeof data.thoigianend === "string"
          ? new Date(data.thoigianend)
          : data.thoigianend,
    })
    .where(eq(LichTrucNhaSi.lichtrucid, Number(params.id)))
    .returning();

  return json(updated[0]);
}

export async function DELETE({ params }) {
  await db
    .delete(LichTrucNhaSi)
    .where(eq(LichTrucNhaSi.lichtrucid, Number(params.id)));
  return new Response(null, { status: 204 });
}
