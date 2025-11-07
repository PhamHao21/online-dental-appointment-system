import { db } from "$lib/server/db";
import { TinhTrangRang } from "$lib/server/db/schema";
import { json } from "@sveltejs/kit";
import { eq } from "drizzle-orm";

export async function GET({ url }) {
  const loairangid = url.searchParams.get("loairangid");
  if (!loairangid) {
    return json(await db.select().from(TinhTrangRang)); // load tất cả
  }

  const slots = await db
    .select()
    .from(TinhTrangRang)
    .where(eq(TinhTrangRang.loairangid, Number(loairangid)));

  return json(slots);
}
export async function POST({ request }) {
  const data = await request.json();
  const result = await db
    .insert(TinhTrangRang)
    .values({
      tinhtrangid: data.tinhtrangid,
      loairangid: data.loairangid,
      tentinhtrang: data.tentinhtrang,
      mota: data.mota,
    })
    .returning();
  return json(result[0]);
}
// export async function PUT({ request })

// export async function DELETE({ request })
