export async function load({ params, fetch }) {
  try {
    const res = await fetch(`/api/dich-vu/${params.id}`);

    if (!res.ok) {
      console.error("API lỗi:", res.status);
      return {
        dichVu: null,
        error: `Không thể tải dữ liệu (${res.status})`,
      };
    }
    const dichVu = await res.json();
    return { dichVu };
  } catch (err) {
    console.error("Lỗi khi fetch:", err);
    return {
      dichVu: null,
      error: err.message,
    };
  }
}
