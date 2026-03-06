<script>
  import { closeModal } from '$lib/store';
  import { onMount } from 'svelte';

  export let bookingSuccess = null; 

  let showCheck = false;

  onMount(() => {
    setTimeout(() => {
      showCheck = true;
    }, 100);
  });

  function formatDate(dateStr) {
    const date = new Date(dateStr);
    const days = ['Chủ Nhật', 'Thứ 2', 'Thứ 3', 'Thứ 4', 'Thứ 5', 'Thứ 6', 'Thứ 7'];
    const day = days[date.getDay()];
    const d = date.getDate();
    const m = date.getMonth() + 1;
    return `${day}, ${d}/${m}`;
  }

  function formatTime(isoStr) {
    return new Date(isoStr).toTimeString().slice(0, 5);
  }
</script>

<div class="fixed inset-0 bg-black/60 flex items-center justify-center z-50 p-4 animate-fadeIn">
  <div class="bg-white rounded-2xl shadow-2xl p-6 max-w-sm w-full transform animate-scaleIn">
    <!-- Success Icon với Animation -->
    <div class="flex justify-center mb-4">
      <div class="relative">
        <div class="w-20 h-20 bg-indigo-100 rounded-full flex items-center justify-center">
          <div class="w-16 h-16 bg-indigo-400 rounded-full flex items-center justify-center animate-pulse">
            {#if showCheck}
              <svg class="w-10 h-10 text-white animate-checkmark" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="3" d="M5 13l4 4L19 7"></path>
              </svg>
            {/if}
          </div>
        </div>
        <!-- Particles Animation -->
        <div class="absolute inset-0 animate-ping opacity-20">
          <div class="w-20 h-20 bg-indigo-300 rounded-full"></div>
        </div>
      </div>
    </div>

    <!-- Title -->
    <h2 class="text-xl font-bold text-gray-800 mb-1 text-center">
      Đặt lịch thành công!
    </h2>
    <p class="text-gray-600 text-center mb-5 text-sm">
      Lịch hẹn của bạn đã được ghi nhận
    </p>

    <!-- Booking Details -->
    {#if bookingSuccess}
      <div class="space-y-3 mb-5 p-4 bg-gradient-to-br from-indigo-50 to-blue-50 rounded-xl border-2 border-indigo-200">
        <div class="flex items-start gap-3">
          <div class="w-9 h-9 bg-indigo-400 rounded-full flex items-center justify-center text-white flex-shrink-0">
            <i class="fa fa-tooth text-sm"></i>
          </div>
          <div class="flex-1">
            <p class="text-xs text-gray-600">Dịch vụ</p>
            <p class="font-semibold text-gray-800 text-sm">{bookingSuccess.dichvu}</p>
          </div>
        </div>

        <div class="flex items-start gap-3">
          <div class="w-9 h-9 bg-indigo-400 rounded-full flex items-center justify-center text-white flex-shrink-0">
            <i class="fa fa-user-md text-sm"></i>
          </div>
          <div class="flex-1">
            <p class="text-xs text-gray-600">Nha sĩ</p>
            <p class="font-semibold text-gray-800 text-sm">{bookingSuccess.nhasi}</p>
          </div>
        </div>

        <div class="flex items-start gap-3">
          <div class="w-9 h-9 bg-indigo-400 rounded-full flex items-center justify-center text-white flex-shrink-0">
            <i class="fa fa-calendar text-sm"></i>
          </div>
          <div class="flex-1">
            <p class="text-xs text-gray-600">Thời gian</p>
            <p class="font-semibold text-gray-800 text-sm">
              {formatDate(bookingSuccess.thoigian)}
            </p>
            <p class="text-xs text-gray-600 mt-0.5">
              {formatTime(bookingSuccess.thoigianstart)} - {formatTime(bookingSuccess.thoigianend)}
            </p>
          </div>
        </div>
      </div>

      <!-- Status -->
      <div class="mb-5 p-3 bg-yellow-50 border-l-4 border-yellow-400 rounded-lg">
        <p class="text-xs text-yellow-800">
          <i class="fa fa-clock mr-1"></i>
          <strong>Trạng thái:</strong> Chờ xác nhận
        </p>
        <p class="text-xs text-yellow-700 mt-1">
          Phòng khám sẽ liên hệ với bạn sớm nhất
        </p>
      </div>
    {/if}

    <!-- Action Button -->
    <button
      on:click={closeModal}
      class="w-full bg-indigo-400 text-white py-2.5 rounded-lg font-semibold hover:bg-indigo-500 transition flex items-center justify-center gap-2 shadow-lg hover:shadow-xl"
    >
      <i class="fa fa-check"></i>
      Đã hiểu
    </button>
  </div>
</div>

<style>
  @keyframes fadeIn {
    from {
      opacity: 0;
    }
    to {
      opacity: 1;
    }
  }

  @keyframes scaleIn {
    from {
      transform: scale(0.9);
      opacity: 0;
    }
    to {
      transform: scale(1);
      opacity: 1;
    }
  }

  @keyframes checkmark {
    0% {
      stroke-dasharray: 0, 100;
      stroke-dashoffset: 0;
    }
    100% {
      stroke-dasharray: 100, 100;
      stroke-dashoffset: 0;
    }
  }

  .animate-fadeIn {
    animation: fadeIn 0.3s ease-out;
  }

  .animate-scaleIn {
    animation: scaleIn 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
  }

  .animate-checkmark {
    stroke-dasharray: 100;
    stroke-dashoffset: 100;
    animation: checkmark 0.6s ease-out 0.2s forwards;
  }
</style>