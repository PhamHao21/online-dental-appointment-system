import { Lucia } from "lucia";
import { DrizzlePostgreSQLAdapter } from "@lucia-auth/adapter-drizzle";
import { db } from "$lib/server/db";
import { Session, Users } from "$lib/server/db/schema";

const adapter = new DrizzlePostgreSQLAdapter(db, Session, Users);

export const lucia = new Lucia(adapter, {
  sessionCookie: {
    name: "auth_session",
    attributes: {
      secure: false,
    },
  },

  getUserAttributes: (attributes) => ({
    id: attributes.id,
    hoten: attributes.hoten,
    sodt: attributes.sodt,
    role: attributes.role || "user",
  }),
});

console.log("Session cookie:", lucia.sessionCookieName);
