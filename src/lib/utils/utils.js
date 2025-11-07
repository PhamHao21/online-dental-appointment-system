import { openModal } from "$lib/store";

export async function checkLogin() {
  try {
    const res = await fetch("/api/auth/check");
    return res.ok;
  } catch (err) {
    console.error("Lỗi kiểm tra đăng nhập:", err);
    return false;
  }
}

export async function datLich() {
  const daDangNhap = await checkLogin();
  if (!daDangNhap) {
    openModal("login");
    return;
  }
  window.location.href = "/lich-hen";
}
