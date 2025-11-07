<script>
  import favicon from '$lib/assets/favicon.svg';
  import { closeModal, openModal, modalStore } from '$lib/store';
  import { onMount } from 'svelte';
  import { slide } from 'svelte/transition';
  import { quintOut } from 'svelte/easing';

  let dropdownOpen = false;
  let user = null;

  function toggleDropdown() {
    dropdownOpen = !dropdownOpen;
  }

  function reroute(path) {
    window.location.href = path;
    closeModal();
  }

  onMount(async () => {
    try {
      const res = await fetch('/api/auth/check');
      if (res.ok) {
        user = await res.json();
      }
    } catch (err) {
      console.error('Lỗi kiểm tra auth:', err);
    }
  });

  async function handleLogout() {
    try {
      await fetch('/api/auth/logout', { method: 'POST' });
      user = null;
      window.location.href = '/';
      closeModal();
    } catch (err) {
      console.error('Lỗi logout:', err);
    }
  }
</script>

{#if $modalStore.active === 'menu'}
  <div
    class="fixed top-0 left-0 w-screen h-screen bg-white z-50 flex flex-col gap-8 p-5 px-8 md:hidden animate-fadeIn overflow-y-auto"
  >
    <div class="flex items-center justify-between gap-4 border-b pb-2">
      <a href="/" class="flex items-center gap-1 ml-8" on:click={closeModal}>
        <img src={favicon} alt="logo" class="w-11 h-auto" />
        <h1 class="text-3xl font-bold">
          HÀO
          <span class="px-1 text-indigo-400 text-xl font-opensans font-bold">Smile</span>
        </h1>
      </a>
      <button on:click={closeModal} class="outline-none border-none p-2 hover:bg-gray-100 rounded-lg transition-all">
        <i class="fa-solid fa-xmark text-2xl"></i>
      </button>
    </div>

    <div class="flex flex-col gap-4">
      <!-- Dịch vụ với dropdown animation -->
      <div class="overflow-hidden">
        <button
          on:click={toggleDropdown}
          class="w-full border-none outline-none p-3 flex items-center justify-between hover:text-indigo-400 hover:bg-indigo-50 rounded-lg transition-all duration-200 font-medium"
        >
          <span>Dịch Vụ</span>
          <i
            class="fa-solid fa-chevron-down transition-transform duration-300 ease-out"
            class:rotate-180={dropdownOpen}
          ></i>
        </button>

        {#if dropdownOpen}
          <div 
            transition:slide={{ duration: 400, easing: quintOut }}
            class="dropdown-menu"
          >
            <button 
              class="menu-item" 
              on:click={() => reroute('/dich-vu')}
              style="animation-delay: 0.05s"
            >
              <i class="fa-solid fa-tooth text-indigo-400"></i>
              Xem Tất Cả Dịch Vụ
            </button>
            <button 
              class="menu-item" 
              on:click={() => reroute('/dich-vu/1')}
              style="animation-delay: 0.1s"
            >
              <i class="fa-solid fa-tooth text-indigo-400"></i>
              Khám Răng
            </button>
            <button 
              class="menu-item" 
              on:click={() => reroute('/dich-vu/2')}
              style="animation-delay: 0.15s"
            >
              <i class="fa-solid fa-tooth text-indigo-400"></i>
              Cạo Vôi Răng
            </button>
            <button 
              class="menu-item" 
              on:click={() => reroute('/dich-vu/3')}
              style="animation-delay: 0.2s"
            >
              <i class="fa-solid fa-tooth text-indigo-400"></i>
              Tẩy Trắng Răng
            </button>
            <button 
              class="menu-item" 
              on:click={() => reroute('/dich-vu/4')}
              style="animation-delay: 0.25s"
            >
              <i class="fa-solid fa-tooth text-indigo-400"></i>
              Niềng Răng
            </button>
            <button 
              class="menu-item" 
              on:click={() => reroute('/dich-vu/5')}
              style="animation-delay: 0.3s"
            >
              <i class="fa-solid fa-tooth text-indigo-400"></i>
              Trám Răng
            </button>
            <button 
              class="menu-item" 
              on:click={() => reroute('/dich-vu/6')}
              style="animation-delay: 0.35s"
            >
              <i class="fa-solid fa-tooth text-indigo-400"></i>
              Trồng Răng
            </button>
            <button 
              class="menu-item" 
              on:click={() => reroute('/dich-vu/7')}
              style="animation-delay: 0.4s"
            >
              <i class="fa-solid fa-tooth text-indigo-400"></i>
              Nhổ Răng
            </button>
            <button 
              class="menu-item" 
              on:click={() => reroute('/dich-vu/8')}
              style="animation-delay: 0.45s"
            >
              <i class="fa-solid fa-tooth text-indigo-400"></i>
              Răng Bọc Sứ
            </button>
          </div>
        {/if}
      </div>

      <!-- Chuẩn Đoán -->
      <button 
        class="w-full border-none outline-none p-3 flex items-center justify-between hover:text-indigo-400 hover:bg-indigo-50 rounded-lg transition-all duration-200 font-medium" 
        on:click={() => reroute('/chuan-doan')}
      >
        <span>Chuẩn Đoán</span>
        <i class="fa-solid fa-chevron-right text-sm"></i>
      </button>

      <!-- Đặt Lịch -->
      <button 
        class="w-full border-none outline-none p-3 flex items-center justify-between hover:text-indigo-400 hover:bg-indigo-50 rounded-lg transition-all duration-200 font-medium" 
        on:click={() => reroute('/lich-hen')}
      >
        <span>Đặt Lịch</span>
        <i class="fa-solid fa-chevron-right text-sm"></i>
      </button>

      <!-- Đăng Nhập / Tài Khoản -->
      {#if user}
        <button 
          class="w-full border-none outline-none p-3 flex items-center justify-between hover:text-indigo-400 hover:bg-indigo-50 rounded-lg transition-all duration-200 font-medium" 
          on:click={() => reroute('/nguoi-dung')}
        >
          <span>Tài Khoản ({user.hoten})</span>
          <i class="fa-solid fa-chevron-right text-sm"></i>
        </button>

        <button 
          class="w-full border-none outline-none p-3 flex items-center justify-center gap-2 bg-red-500 text-white font-semibold rounded-lg hover:bg-red-600 transition-all duration-200 shadow-lg hover:shadow-xl" 
          on:click={handleLogout}
        >
          <i class="fa-solid fa-sign-out-alt"></i>
          Đăng Xuất
        </button>
      {:else}
        <button 
          class="w-full border-none outline-none p-3 flex items-center justify-center gap-2 bg-gradient-to-r from-indigo-500 to-purple-600 text-white font-semibold rounded-lg hover:from-indigo-600 hover:to-purple-700 transition-all duration-200 shadow-lg hover:shadow-xl mt-2" 
          on:click={() => openModal('login')}
        >
          <i class="fa-solid fa-user"></i>
          Đăng Nhập
        </button>
      {/if}
    </div>
  </div>
{/if}

<style>
  .rotate-180 {
    transform: rotate(180deg);
  }

  /* Fade in animation cho modal */
  @keyframes fadeIn {
    from {
      opacity: 0;
      transform: translateY(-10px);
    }
    to {
      opacity: 1;
      transform: translateY(0);
    }
  }
  .animate-fadeIn {
    animation: fadeIn 0.25s ease-in-out;
  }

  /* Dropdown menu styling */
  .dropdown-menu {
    display: flex;
    flex-direction: column;
    gap: 4px;
    padding-left: 1rem;
    margin-top: 8px;
    border-left: 2px solid #e0e7ff;
  }

  /* Menu item với stagger animation */
  .menu-item {
    width: 100%;
    border: none;
    outline: none;
    padding: 12px 16px;
    display: flex;
    align-items: center;
    gap: 12px;
    color: #4b5563;
    background: white;
    border-radius: 8px;
    transition: all 0.2s ease;
    cursor: pointer;
    font-size: 15px;
    text-align: left;
    animation: slideInFade 0.3s ease-out forwards;
    opacity: 0;
    transform: translateX(-10px);
  }

  .menu-item:hover {
    background: #eef2ff;
    color: #6366f1;
    transform: translateX(4px);
    padding-left: 20px;
  }

  .menu-item i {
    font-size: 14px;
    transition: transform 0.2s ease;
  }

  .menu-item:hover i {
    transform: scale(1.2);
  }

  /* Stagger animation cho từng item */
  @keyframes slideInFade {
    from {
      opacity: 0;
      transform: translateX(-10px) translateY(-5px);
    }
    to {
      opacity: 1;
      transform: translateX(0) translateY(0);
    }
  }
</style>