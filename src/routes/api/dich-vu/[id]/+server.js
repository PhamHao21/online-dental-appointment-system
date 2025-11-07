import { db } from "$lib/server/db";
import { DichVu } from "$lib/server/db/schema";
import { json } from "@sveltejs/kit";
import { eq } from "drizzle-orm";

export async function GET({ params }) {
  const dichvu = await db
    .select()
    .from(DichVu)
    .where(eq(DichVu.dichvuid, Number(params.id)));

  if (dichvu[0]) {
    let imgurl = dichvu[0].imgurl || "";
    imgurl = imgurl.replace(/^static\//, "");
    if (imgurl && !imgurl.startsWith("/")) {
      imgurl = "/" + imgurl;
    }
    return json({
      ...dichvu[0],
      imgurl: imgurl,
    });
  }
  return json(dichvu[0]);
}

export async function PUT({ params, request }) {
  const data = await request.json();
  const updated = await db
    .update(DichVu)
    .set({
      tendichvu: data.tendichvu,
      mota: data.mota,
      gia: data.gia,
      imgurl: data.imgurl,
    })
    .where(eq(DichVu.dichvuid, Number(params.id)))
    .returning();

  return json(updated[0]);
}

export async function DELETE({ params }) {
  await db.delete(DichVu).where(eq(DichVu.dichvuid, Number(params.id)));
  return json({ success: true });
}
