<script>
  import { onMount } from "svelte";
  let dichVu = [];

  onMount(async () => {
    try {
      const res = await fetch("/api/dich-vu");
      if (res.ok) {
        dichVu = await res.json();
      }
    } catch (err) {
      console.error("Lỗi khi tải danh sách dịch vụ:", err);
    }
  });
</script>

<section class="max-w-7xl mx-auto px-6 py-16">
  <h1 class="text-4xl font-bold text-indigo-400 mb-10 text-center">
    Dịch Vụ Nha Khoa
  </h1>

{#if dichVu.length > 0} <div class="grid gap-8 md:grid-cols-2 lg:grid-cols-3">
{#each dichVu as dv}
<a
href={`/dich-vu/${dv.dichvuid}`}
class="block bg-white rounded-2xl shadow-lg hover:shadow-xl hover:-translate-y-1 transition-transform duration-300 overflow-hidden"
> <img
         src={dv.imgurl}
         alt={dv.tendichvu}
         class="w-full h-56 object-cover"
       /> <div class="p-5 space-y-2"> <h2 class="text-2xl font-semibold text-indigo-500">
{dv.tendichvu} </h2> <p class="text-gray-600 text-sm line-clamp-3">
{dv.mota} </p> <p class="text-indigo-600 font-semibold pt-2">
{dv.gia.toLocaleString()}₫ </p> </div> </a>
{/each} </div>
{:else} <p class="text-center text-gray-500 mt-8">Không có dịch vụ nào để hiển thị.</p>
{/if}

</section>
