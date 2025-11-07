import { db } from "$lib/server/db";
import { LichTrucNhaSi } from "$lib/server/db/schema";
import { json } from "@sveltejs/kit";

export async function GET() {
  const slots = await db.select().from(LichTrucNhaSi);
  return json(slots);
}

export async function POST({ request }) {
  const data = await request.json();

  const result = await db
    .insert(LichTrucNhaSi)
    .values({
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
    .returning();

  return json(result[0]);
}
