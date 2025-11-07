import { db } from "$lib/server/db";
import { Users } from "$lib/server/db/schema";
import { json } from "@sveltejs/kit";

export async function GET() {
  const data = await db.select().from(Users);
  return json(data);
}

export async function POST({ request }) {
  const data = await request.json();

  const result = await db
    .insert(Users)
    .values({
      id: data.id,
      hoten: data.hoten,
      sodt: data.sodt,
      matkhau: data.matkhau,
      role: data.role || "user",
    })
    .returning();

  return json(result[0]);
}
