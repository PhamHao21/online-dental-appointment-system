<script>
  import { datLich } from '$lib/utils/utils.js';

  let { data } = $props();
</script>

{#if data.dichVu}
  <div class="container mt-24 px-4 max-w-4xl mx-auto">
    <h1 class="text-3xl font-bold mb-4">{data.dichVu.tendichvu}</h1>
    
    {#if data.dichVu.imgurl}
      <img 
        src={data.dichVu.imgurl} 
        alt={data.dichVu.tendichvu} 
        class="w-full max-w-md mb-6 rounded-lg shadow-lg"
      />
    {/if}
    
    <div class="prose max-w-none mb-6 text-xl">
      <p>{data.dichVu.mota}</p>
    </div>
    
    <div class="bg-indigo-50 p-4 rounded-lg">
      <p class="text-2xl font-bold text-indigo-500">
        Giá: {Number(data.dichVu.gia).toLocaleString('vi-VN')}₫
      </p>
    </div>
    
    <button on:click={datLich} class="mt-4 bg-indigo-400 hover:bg-indigo-500 text-white px-8 py-3 rounded-lg">Đặt lịch ngay</button>

  </div>
{:else}
  <div class="container mt-24 px-4 text-center">
    <p class="text-red-500 text-xl">Không tìm thấy dịch vụ.</p>
    {#if data.error}
      <p class="text-gray-600 mt-2">{data.error}</p>
    {/if}
    <a href="/dich-vu" class="mt-4 inline-block text-indigo-600 hover:underline">
      ← Quay lại danh sách dịch vụ
    </a>
  </div>
{/if}

<style>
  @reference "tailwindcss";
</style>
