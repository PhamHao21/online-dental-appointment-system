import { db } from "$lib/server/db";
import { ChuanDoanGoiY, DichVu } from "$lib/server/db/schema";
import { json } from "@sveltejs/kit";
import { eq, inArray } from "drizzle-orm";

export async function GET({ url }) {
  const tinhtrangid = url.searchParams.get("tinhtrangid");

  const baseQuery = db
    .select({
      chuandoanid: ChuanDoanGoiY.chuandoanid,
      tinhtrangid: ChuanDoanGoiY.tinhtrangid,
      ketquagoiy: ChuanDoanGoiY.ketquagoiy,
      dichvuid: ChuanDoanGoiY.dichvuid,
      tendichvu: DichVu.tendichvu,
      gia: DichVu.gia,
    })
    .from(ChuanDoanGoiY)
    .leftJoin(DichVu, eq(ChuanDoanGoiY.dichvuid, DichVu.dichvuid));

  let items;

  if (tinhtrangid) {
    const ids = tinhtrangid.split(",").map(Number);
    items = await baseQuery.where(inArray(ChuanDoanGoiY.tinhtrangid, ids));
  } else {
    items = await baseQuery;
  }

  return json(items);
}

export async function POST({ request }) {
  const data = await request.json();

  const result = await db
    .insert(ChuanDoanGoiY)
    .values({
      tinhtrangid: data.tinhtrangid,
      ketquagoiy: data.ketquagoiy,
      dichvuid: data.dichvuid,
    })
    .returning();

  return json(result[0]);
}
