import {
  pgTable,
  serial,
  integer,
  text,
  numeric,
  timestamp,
  date,
} from "drizzle-orm/pg-core";

/* ------------------- USERS ------------------- */
export const Users = pgTable("users", {
  id: text("id").primaryKey(),
  hoten: text("hoten").notNull(),
  sodt: text("sodt").notNull(),
  matkhau: text("matkhau").notNull(),
  role: text("role").default("user"),
});

/* ------------------- DICHVU ------------------- */
export const DichVu = pgTable("dichvu", {
  dichvuid: serial("dichvuid").primaryKey(),
  tendichvu: text("tendichvu").notNull(),
  mota: text("mota").notNull(),
  gia: numeric("gia", { precision: 12, scale: 2 }).notNull(),
  imgurl: text("imgurl"),
});

/* ------------------- NHASI ------------------- */
export const NhaSi = pgTable("nhasi", {
  nhasiid: serial("nhasiid").primaryKey(),
  tennhasi: text("tennhasi").notNull(),
  gioitinh: text("gioitinh").notNull(),
  mota: text("mota").notNull(),
  sodt: text("sodt").notNull(),
  email: text("email"),
});

/* ------------------- LICH HEN ------------------- */
export const LichHen = pgTable("lichhen", {
  lichhenid: serial("lichhenid").primaryKey(),
  id: text("id").references(() => Users.id, { onDelete: "cascade" }),
  nhasiid: integer("nhasiid").references(() => NhaSi.nhasiid, {
    onDelete: "cascade",
  }),
  dichvuid: integer("dichvuid").references(() => DichVu.dichvuid, {
    onDelete: "cascade",
  }),
  thoigian: timestamp("thoigian").notNull(),
  trangthai: text("trangthai").default("cho_xac_nhan"),
});

/* ------------------- LICHTRUC NHASI ------------------- */
export const LichTrucNhaSi = pgTable("lichtrucnhasi", {
  lichtrucid: serial("lichtrucid").primaryKey(),
  nhasiid: integer("nhasiid")
    .notNull()
    .references(() => NhaSi.nhasiid, { onDelete: "cascade" }),
  thoigianstart: timestamp("thoigianstart").notNull(),
  thoigianend: timestamp("thoigianend").notNull(),
});

/* ------------------- BANG GIA ------------------- */
export const BangGia = pgTable("banggia", {
  idbanggia: serial("idbanggia").primaryKey(),
  dichvuid: integer("dichvuid")
    .notNull()
    .references(() => DichVu.dichvuid, { onDelete: "cascade" }),
  gia: numeric("gia", { precision: 15, scale: 2 }).notNull(),
  ghichu: text("ghichu"),
});

/* ------------------- LOAI RANG ------------------- */
export const LoaiRang = pgTable("loairang", {
  loairangid: serial("loairangid").primaryKey(),
  tenloai: text("tenloai").notNull(),
  mota: text("mota"),
});

/* ------------------- TINH TRANG RANG ------------------- */
export const TinhTrangRang = pgTable("tinhtrangrang", {
  tinhtrangid: serial("tinhtrangid").primaryKey(),
  loairangid: integer("loairangid")
    .notNull()
    .references(() => LoaiRang.loairangid, { onDelete: "cascade" }),
  tentinhtrang: text("tentinhtrang").notNull(),
  mota: text("mota"),
});

/* ------------------- CHUANDOAN GOIY ------------------- */
export const ChuanDoanGoiY = pgTable("chuandoangoiy", {
  chuandoanid: serial("chuandoanid").primaryKey(),
  tinhtrangid: integer("tinhtrangid")
    .notNull()
    .references(() => TinhTrangRang.tinhtrangid, { onDelete: "cascade" }),
  ketquagoiy: text("ketquagoiy").notNull(),
  dichvuid: integer("dichvuid").references(() => DichVu.dichvuid, {
    onDelete: "set null",
  }),
});

/* ------------------- SESSION ------------------- */
export const Session = pgTable("session", {
  id: text("id").primaryKey(),
  userId: text("user_id")
    .notNull()
    .references(() => Users.id),
  expiresAt: timestamp("expires_at", {
    withTimezone: true,
    mode: "date",
  }).notNull(),
});

/* ------------------- NHASI_DICHVU ------------------- */
export const NhaSiDichVu = pgTable("nhasi_dichvu", {
  id: serial("id").primaryKey(),
  nhasiid: integer("nhasiid")
    .notNull()
    .references(() => NhaSi.nhasiid, { onDelete: "cascade" }),
  dichvuid: integer("dichvuid")
    .notNull()
    .references(() => DichVu.dichvuid, { onDelete: "cascade" }),
});
