import { db } from "$lib/server/db";
import { DichVu } from "$lib/server/db/schema";
import { json } from "@sveltejs/kit";

export async function GET() {
  const data = await db.select().from(DichVu);
  return json(data);
}

export async function POST({ request }) {
  const data = await request.json();
  const result = await db
    .insert(DichVu)
    .values({
      tendichvu: data.tendichvu,
      mota: data.mota,
      gia: data.gia,
      imgurl: data.imgurl,
    })
    .returning();

  return json(result[0]);
}
