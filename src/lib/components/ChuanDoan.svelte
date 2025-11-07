<script>
  import { closeModal, chuanDoanStore, resetChuanDoan } from '$lib/store';
  import { onMount } from 'svelte';
  import { get } from 'svelte/store';

  let loaiRangList = [];
  let tinhTrangList = [];
  let loading = false;
  let error = '';

  $: chuanDoan = $chuanDoanStore;

  // Load danh sách loại răng khi popup mở
  onMount(async () => {
    await loadLoaiRang();
  });

  //Hàm load
  async function loadLoaiRang() {
    try {
      loading = true;
      const res = await fetch('/api/loai-rang');
      if (res.ok) loaiRangList = await res.json();
    } catch (err) {
      error = 'Lỗi tải loại răng';
      console.error(err);
    } finally {
      loading = false;
    }
  }

  async function loadTinhTrang(loairangid) {
    try {
      loading = true;
      const res = await fetch(`/api/tinh-trang-rang?loairangid=${loairangid}`);
      if (res.ok) tinhTrangList = await res.json();
    } catch (err) {
      error = 'Lỗi tải tình trạng răng';
      console.error(err);
    } finally {
      loading = false;
    }
  }

  async function loadResults() {
    try {
      loading = true;
      const ids = chuanDoan.selectedTinhTrang.join(',');
      const res = await fetch(`/api/chuan-doan?tinhtrangid=${ids}`);
      if (res.ok) {
        const results = await res.json();
        chuanDoanStore.update(s => ({ ...s, results }));
      }
    } catch (err) {
      error = 'Lỗi tải kết quả chẩn đoán';
      console.error(err);
    } finally {
      loading = false;
    }
  }

  //Xử lý bước
  function selectLoaiRang(id) {
    chuanDoanStore.update(s => ({
      ...s,
      selectedLoaiRang: id,
      selectedTinhTrang: [],
      step: 2
    }));
    loadTinhTrang(id);
  }

  function toggleTinhTrang(id) {
    chuanDoanStore.update(s => {
      const arr = s.selectedTinhTrang;
      return {
        ...s,
        selectedTinhTrang: arr.includes(id)
          ? arr.filter(x => x !== id)
          : [...arr, id]
      };
    });
  }

  async function nextStep() {
    if (chuanDoan.selectedTinhTrang.length === 0) {
      error = 'Vui lòng chọn ít nhất 1 tình trạng';
      return;
    }
    error = '';
    await loadResults();
    chuanDoanStore.update(s => ({ ...s, step: 3 }));
  }

  function goBack() {
    if (chuanDoan.step === 1) {
      closeModal();
      resetChuanDoan();
    } else {
      chuanDoanStore.update(s => ({ ...s, step: s.step - 1 }));
    }
  }

  function close() {
    closeModal();
    resetChuanDoan();
  }
</script>

<!-- Giao diện Popup -->
<div class="fixed inset-0 bg-black/40 backdrop-blur-sm flex items-center justify-center z-[100]">
  <div class="bg-white rounded-2xl shadow-xl w-[90%] max-w-md p-6 max-h-[80vh] overflow-y-auto relative">
    <button on:click={close} class="absolute top-3 right-3 text-gray-500 hover:text-gray-700 text-2xl">
      <i class="fa-solid fa-xmark"></i>
    </button>

    {#if error}
      <div class="mb-4 p-3 bg-red-100 text-red-700 rounded-lg text-sm">
        {error}
      </div>
    {/if}

    <!-- STEP 1: Chọn loại răng -->
    {#if chuanDoan.step === 1}
      <h2 class="text-2xl font-bold text-center mb-6 text-indigo-400">Chọn loại răng</h2>
      {#if loading}
        <p class="text-center text-gray-600">Đang tải...</p>
      {:else}
        <div class="space-y-2">
          {#each loaiRangList as lr}
            <button
              on:click={() => selectLoaiRang(lr.loairangid)}
              class="w-full p-4 border-2 rounded-lg hover:border-indigo-400 hover:bg-indigo-50 transition text-left"
            >
              <p class="font-semibold text-gray-800">{lr.tenloai}</p>
              <p class="text-sm text-gray-600">{lr.mota}</p>
            </button>
          {/each}
        </div>
      {/if}

    <!-- STEP 2: Chọn tình trạng -->
    {:else if chuanDoan.step === 2}
      <h2 class="text-2xl font-bold text-center mb-6 text-indigo-400">Chọn tình trạng</h2>
      <p class="text-sm text-gray-600 mb-4">Có thể chọn nhiều tình trạng</p>
      {#if loading}
        <p class="text-center text-gray-600">Đang tải...</p>
      {:else}
        <div class="space-y-2 mb-6">
          {#each tinhTrangList as tt}
            <label class="flex items-start p-4 border-2 rounded-lg hover:border-indigo-400 hover:bg-indigo-50 cursor-pointer transition">
              <input
                type="checkbox"
                checked={chuanDoan.selectedTinhTrang.includes(tt.tinhtrangid)}
                on:change={() => toggleTinhTrang(tt.tinhtrangid)}
                class="mt-1 w-4 h-4 rounded"
              />
              <div class="ml-3">
                <p class="font-semibold text-gray-800">{tt.tentinhtrang}</p>
                <p class="text-sm text-gray-600">{tt.mota}</p>
              </div>
            </label>
          {/each}
        </div>
      {/if}

      <div class="flex gap-3">
        <button on:click={goBack} class="flex-1 bg-gray-300 text-gray-700 py-2 rounded-lg font-semibold hover:bg-gray-400">
          Quay lại
        </button>
        <button on:click={nextStep} class="flex-1 bg-indigo-400 text-white py-2 rounded-lg font-semibold hover:bg-indigo-500">
          Tiếp theo
        </button>
      </div>

    <!-- STEP 3: Kết quả chẩn đoán -->
    {:else if chuanDoan.step === 3}
      <h2 class="text-2xl font-bold text-center mb-6 text-indigo-400">Gợi ý chẩn đoán</h2>
      {#if loading}
        <p class="text-center text-gray-600">Đang tải...</p>
      {:else if chuanDoan.results.length === 0}
        <p class="text-center text-gray-600">Không có gợi ý nào.</p>
      {:else}
        <div class="space-y-4 mb-6">
          {#each chuanDoan.results as result}
            <div class="p-4 border-l-4 border-indigo-400 bg-indigo-50 rounded-lg">
              <p class="font-semibold text-gray-800">{result.ketquagoiy}</p>
              {#if result.tendichvu}
                <p class="text-sm text-indigo-600 mt-2">
                Dịch vụ: <strong>{result.tendichvu}</strong>
                </p>
              {/if}
              {#if result.gia}
                <p class="text-sm text-gray-600">
                Giá: <strong>{Number(result.gia).toLocaleString()}₫</strong>
                </p>
              {/if}
            </div>
          {/each}
        </div>
      {/if}

      <div class="flex gap-3">
        <button on:click={goBack} class="flex-1 bg-gray-300 text-gray-700 py-2 rounded-lg font-semibold hover:bg-gray-400">
          Quay lại
        </button>
        <button on:click={close} class="flex-1 bg-indigo-400 text-white py-2 rounded-lg font-semibold hover:bg-indigo-500">
          Đóng
        </button>
      </div>
    {/if}
  </div>
</div>
