<script>
  import BookingPopup from '$lib/components/BookingPopup.svelte';
  import { onMount } from 'svelte';
  import { goto } from '$app/navigation';
  import { modalStore, openModal, closeModal } from '$lib/store';

  let user = null;
  let loading = true;
  let lichTrucList = [];
  let nhaSiList = [];
  let dichVuList = [];
  let nhaSiDichVuList = [];
  let bookingSuccess = null;
  
  let form = {
    dichVuId: '',
    nhaSiId: '',
    ngay: '',
    gio: ''
  };

  let selectedNhaSi = null;
  let selectedSlot = null;
  let selectedDichVu = null;

  onMount(async () => {
    try {
      const authRes = await fetch('/api/auth/check');
      if (!authRes.ok) {
        openModal('login');
        goto('/');
        return;
      }

      user = await authRes.json();

      const [lichTrucRes, nhaSiRes, dichVuRes, nhaSiDichVuRes] = await Promise.all([
        fetch('/api/lich-truc'),
        fetch('/api/nha-si'),
        fetch('/api/dich-vu'),
        fetch('/api/nhasi-dichvu')
      ]);

      if (lichTrucRes.ok) lichTrucList = await lichTrucRes.json();
      if (nhaSiRes.ok) nhaSiList = await nhaSiRes.json();
      if (dichVuRes.ok) dichVuList = await dichVuRes.json();
      if (nhaSiDichVuRes.ok) nhaSiDichVuList = await nhaSiDichVuRes.json();

      loading = false;
    } catch (err) {
      console.error('Lỗi:', err);
      goto('/');
    }
  });

  // Lọc nha sĩ theo dịch vụ
  $: nhaSiByDichVu = form.dichVuId
    ? nhaSiDichVuList
        .filter(nd => nd.dichvuid === Number(form.dichVuId))
        .map(nd => nd.nhasiid)
        .filter((id, idx, arr) => arr.indexOf(id) === idx)
    : [];

  $: nhaSiFiltered = form.dichVuId
    ? nhaSiList.filter(ns => nhaSiByDichVu.includes(ns.nhasiid))
    : [];

  // Lọc dịch vụ theo nha sĩ
  $: dichVuByNhaSi = form.nhaSiId
    ? nhaSiDichVuList
        .filter(nd => nd.nhasiid === Number(form.nhaSiId))
        .map(nd => nd.dichvuid)
    : [];

  $: dichVuFiltered = form.nhaSiId
    ? dichVuList.filter(dv => dichVuByNhaSi.includes(dv.dichvuid))
    : [];

  // Nhóm lịch trực theo ngày
  function groupByNgay(lichList) {
    const grouped = {};
    lichList.forEach(lich => {
      const ngay = new Date(lich.thoigianstart).toISOString().split('T')[0];
      if (!grouped[ngay]) grouped[ngay] = [];
      grouped[ngay].push(lich);
    });
    return grouped;
  }

  $: lichGrouped = groupByNgay(lichTrucList);
  $: ngayList = Object.keys(lichGrouped).sort();

  function getNhaSiInfo(nhasiid) {
    return nhaSiList.find(ns => ns.nhasiid === nhasiid);
  }

  function getDichVuInfo(dichvuid) {
    return dichVuList.find(dv => dv.dichvuid === dichvuid);
  }

  function formatDate(dateStr) {
    const date = new Date(dateStr + 'T00:00:00');
    const days = ['Chủ Nhật', 'Thứ 2', 'Thứ 3', 'Thứ 4', 'Thứ 5', 'Thứ 6', 'Thứ 7'];
    const day = days[date.getDay()];
    return `${day} Ngày ${dateStr.split('-')[2]} Tháng ${dateStr.split('-')[1]}`;
  }

  function formatTime(isoStr) {
    return new Date(isoStr).toTimeString().slice(0, 5);
  }

  function handleSelectSlot(lichTruc, nhaSi) {
    selectedNhaSi = nhaSi;
    selectedSlot = lichTruc;
    selectedDichVu = getDichVuInfo(Number(form.dichVuId));
    openModal('booking_confirm');
  }

  async function handleConfirm() {
  if (!selectedSlot || !selectedDichVu || !selectedNhaSi) return;

  try {
    const res = await fetch('/api/lich-hen', {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({
        id: user.userId,
        nhasiid: selectedNhaSi.nhasiid,
        dichvuid: selectedDichVu.dichvuid,
        thoigian: selectedSlot.thoigianstart,
        trangthai: 'cho_xac_nhan'
      })
    });

    if (res.ok) {
      // Đóng modal confirm
      closeModal();
      
      // Lưu thông tin và mở modal success
      bookingSuccess = {
        dichvu: selectedDichVu.tendichvu,
        nhasi: selectedNhaSi.tennhasi,
        thoigian: selectedSlot.thoigianstart,
        thoigianstart: selectedSlot.thoigianstart,
        thoigianend: selectedSlot.thoigianend
      };
      
      openModal('booking_success');
    } else {
      alert('❌ Đặt lịch thất bại');
    }
  } catch (err) {
    console.error('Lỗi:', err);
    alert('❌ Lỗi kết nối');
  }
}

  const today = new Date().toISOString().split('T')[0];
</script>

{#if loading}
  <div class="min-h-screen flex items-center justify-center pt-20 ">
    <p class="text-gray-600">Đang tải...</p>
  </div>
{:else}
  <div class="min-h-screen pt-32 px-4 pb-8 ">
    <div class="max-w-6xl mx-auto">
      <div class="bg-white/80 backdrop-blur-sm rounded-xl shadow-lg p-8">
        <h1 class="text-3xl font-bold text-gray-800 mb-2 text-center">
          <i class="fa fa-calendar-plus mr-3 text-indigo-400"></i>
          Đặt lịch khám
        </h1>
        <p class="text-center text-gray-600 mb-8">Chọn dịch vụ, nha sĩ và thời gian phù hợp</p>

        <!-- <div class="mb-8 p-4 bg-indigo-50 border border-indigo-200 rounded-lg">
          <p class="text-sm text-gray-700">
            <i class="fa fa-user mr-2 text-indigo-400"></i>
            Đăng nhập: <strong>{user.hoten}</strong> ({user.sodt})
          </p>
        </div> -->

        <!-- Form chọn dịch vụ và nha sĩ -->
        <div class="grid grid-cols-1 md:grid-cols-2 gap-6 mb-8">
          <!-- Chọn dịch vụ -->
          <div>
            <label class="block text-sm font-semibold text-gray-700 mb-2">
              <i class="fa fa-tooth mr-2 text-indigo-400"></i>
              Chọn dịch vụ *
            </label>
            <select 
              bind:value={form.dichVuId}
              class="w-full border-2 border-gray-200 rounded-lg p-3 focus:outline-none focus:border-indigo-400 focus:ring-2 focus:ring-indigo-100"
            >
              <option value="">-- Chọn dịch vụ --</option>
              {#each dichVuList as dv}
                <option value={dv.dichvuid}>
                  {dv.tendichvu} - {Number(dv.gia).toLocaleString()}₫
                </option>
              {/each}
            </select>
          </div>

          <!-- Chọn nha sĩ -->
          <div>
            <label class="block text-sm font-semibold text-gray-700 mb-2">
              <i class="fa fa-user-md mr-2 text-indigo-400"></i>
              Chọn nha sĩ *
            </label>
            <select 
              bind:value={form.nhaSiId}
              disabled={!form.dichVuId}
              class="w-full border-2 border-gray-200 rounded-lg p-3 focus:outline-none focus:border-indigo-400 focus:ring-2 focus:ring-indigo-100 disabled:bg-gray-100 disabled:cursor-not-allowed"
            >
              <option value="">
                {form.dichVuId ? '-- Chọn nha sĩ --' : 'Chọn dịch vụ trước'}
              </option>
              {#each nhaSiFiltered as ns}
                <option value={ns.nhasiid}>
                  {ns.tennhasi}
                </option>
              {/each}
            </select>
          </div>
        </div>

        <!-- Lịch trực nha sĩ -->
        {#if form.dichVuId && form.nhaSiId}
          <div class="mb-8">
            <h2 class="text-lg font-bold text-gray-800 mb-4">
              <i class="fa fa-calendar mr-2 text-indigo-400"></i>
              Lịch trực của nha sĩ
            </h2>

            <div class="overflow-x-auto rounded-lg border-2 border-gray-200">
              <table class="w-full">
                <thead>
                  <tr class="bg-indigo-400 text-white">
                    <th class="p-4 text-left">Ngày</th>
                    <th class="p-4 text-left">Khung giờ</th>
                    <th class="p-4 text-center">Chọn</th>
                  </tr>
                </thead>
                <tbody>
                  {#each lichTrucList.filter(lt => lt.nhasiid === Number(form.nhaSiId)) as lich}
                    <tr class="border-b hover:bg-indigo-50 transition">
                      <td class="p-4 font-semibold text-gray-700">
                        {formatDate(new Date(lich.thoigianstart).toISOString().split('T')[0])}
                      </td>
                      <td class="p-4 text-gray-700">
                        {formatTime(lich.thoigianstart)} - {formatTime(lich.thoigianend)}
                      </td>
                      <td class="p-4 text-center">
                        <button
                          on:click={() => handleSelectSlot(lich, getNhaSiInfo(Number(form.nhaSiId)))}
                          class="bg-indigo-400 text-white px-4 py-2 rounded-lg font-semibold hover:bg-indigo-500 transition"
                        >
                          <i class="fa fa-check mr-2"></i>
                          Chọn
                        </button>
                      </td>
                    </tr>
                  {/each}
                </tbody>
              </table>
            </div>

            {#if lichTrucList.filter(lt => lt.nhasiid === Number(form.nhaSiId)).length === 0}
              <div class="mt-4 p-4 bg-yellow-50 border border-yellow-200 rounded-lg text-yellow-700 text-center">
                <i class="fa fa-info-circle mr-2"></i>
                Nha sĩ này hiện không có lịch trực
              </div>
            {/if}
          </div>
        {/if}

        <!-- Hướng dẫn -->
        {#if !form.dichVuId || !form.nhaSiId}
          <div class="p-4 bg-indigo-100 border-l-4 border-indigo-400 rounded-lg text-indigo-700 text-sm">
            <i class="fa fa-lightbulb mr-2"></i>
            Vui lòng chọn dịch vụ và nha sĩ để xem lịch trực
          </div>
        {/if}
      </div>
    </div>
  </div>

  <!-- Popup Confirm -->
  {#if $modalStore.active === 'booking_confirm'}
    <div class="fixed inset-0 bg-black/50 flex items-center justify-center z-50 p-4">
      <div class="bg-white rounded-2xl shadow-2xl p-8 max-w-md w-full">
        <h2 class="text-2xl font-bold text-gray-800 mb-6 text-center">
          <i class="fa fa-question-circle mr-2 text-indigo-400"></i>
          Xác nhận đặt lịch
        </h2>

        {#if selectedNhaSi && selectedSlot && selectedDichVu}
          <div class="space-y-4 mb-8 p-5 bg-gradient-to-br from-indigo-50 to-blue-50 rounded-xl border-2 border-indigo-200">
            <div class="flex items-center gap-3">
              <div class="w-10 h-10 bg-indigo-400 rounded-full flex items-center justify-center text-white">
                <i class="fa fa-tooth"></i>
              </div>
              <div>
                <p class="text-xs text-gray-600">Dịch vụ</p>
                <p class="font-semibold text-gray-800">{selectedDichVu.tendichvu}</p>
              </div>
            </div>

            <div class="flex items-center gap-3">
              <div class="w-10 h-10 bg-indigo-400 rounded-full flex items-center justify-center text-white">
                <i class="fa fa-user-md"></i>
              </div>
              <div>
                <p class="text-xs text-gray-600">Nha sĩ</p>
                <p class="font-semibold text-gray-800">{selectedNhaSi.tennhasi}</p>
              </div>
            </div>

            <div class="flex items-center gap-3">
              <div class="w-10 h-10 bg-indigo-400 rounded-full flex items-center justify-center text-white">
                <i class="fa fa-calendar"></i>
              </div>
              <div>
                <p class="text-xs text-gray-600">Thời gian</p>
                <p class="font-semibold text-gray-800">
                  {formatDate(new Date(selectedSlot.thoigianstart).toISOString().split('T')[0])} 
                  {formatTime(selectedSlot.thoigianstart)} - {formatTime(selectedSlot.thoigianend)}
                </p>
              </div>
            </div>
          </div>

          <div class="space-y-3">
            <p class="text-sm text-gray-600 text-center">Bạn có chắc chắn muốn đặt lịch này?</p>
            <div class="flex gap-3">
              <button
                on:click={handleConfirm}
                class="flex-1 bg-indigo-400 text-white py-3 rounded-lg font-semibold hover:bg-indigo-500 transition flex items-center justify-center gap-2"
              >
                <i class="fa fa-check"></i>
                Đồng ý
              </button>
              <button
                on:click={closeModal}
                class="flex-1 bg-gray-200 text-gray-700 py-3 rounded-lg font-semibold hover:bg-gray-300 transition flex items-center justify-center gap-2"
              >
                <i class="fa fa-times"></i>
                Từ chối
              </button>
            </div>
          </div>
        {/if}
      </div>
    </div>
  {/if}
  <!-- Popup Success -->
  {#if $modalStore.active === 'booking_success' && bookingSuccess}
    <BookingPopup {bookingSuccess} />
  {/if}
{/if}