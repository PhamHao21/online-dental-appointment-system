import { db } from "$lib/server/db";
import { Users } from "$lib/server/db/schema";
import { json } from "@sveltejs/kit";
import { eq } from "drizzle-orm";

export async function GET({ params }) {
  const user = await db.select().from(Users).where(eq(Users.id, params.id));
  return json(user[0]);
}

export async function PUT({ params, request }) {
  const data = await request.json();
  const updated = await db
    .update(Users)
    .set({
      hoten: data.hoten,
      sodt: data.sodt,
      matkhau: data.matkhau,
      role: data.role,
    })
    .where(eq(Users.id, params.id))
    .returning();

  return json(updated[0]);
}

export async function DELETE({ params }) {
  await db.delete(Users).where(eq(Users.id, params.id));
  return new Response(null, { status: 204 });
}
