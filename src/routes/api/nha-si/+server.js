import { db } from "$lib/server/db";
import { NhaSi } from "$lib/server/db/schema";
import { json } from "@sveltejs/kit";

export async function GET() {
  const slots = await db.select().from(NhaSi);
  return json(slots);
}

export async function POST({ request }) {
  try {
    const data = await request.json();

    if (!data.tennhasi || !data.gioitinh || !data.sodt) {
      return json(
        { message: "Error: tennhasi, gioitinh, sodt" },
        { status: 400 }
      );
    }

    const newItem = await db
      .insert(NhaSi)
      .values({
        tennhasi: data.tennhasi,
        gioitinh: data.gioitinh,
        mota: data.mota || "",
        sodt: data.sodt,
        email: data.email || null,
      })
      .returning();

    console.log("NhaSi created:", newItem[0]);
    return json(newItem[0], { status: 201 });
  } catch (err) {
    console.error("Error:", err);
    return json({ message: err.message }, { status: 500 });
  }
}
