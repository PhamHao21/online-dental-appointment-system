import { json } from "@sveltejs/kit";

export async function GET({ locals }) {
  if (locals.user) {
    return json({
      userId: locals.user.id,
      hoten: locals.user.hoten,
      sodt: locals.user.sodt,
      role: locals.user.role,
    });
  }

  return new Response(null, { status: 401 });
}
