<script lang="ts">
  import type { DichVu } from '$lib/server/db/schema.js';
  import favicon from '$lib/assets/favicon.svg';
  import { onMount } from 'svelte';
  import { openModal } from '$lib/store';

  let dvu: DichVu[] = [];
  let daDangNhap = false;
  let userData: any = null;

  onMount(async () => {
    try {
      const res = await fetch('/api/dich-vu');
      if (res.ok) {
        dvu = await res.json();
      }
    } catch (err) {
      console.error('Lỗi fetch dịch vụ:', err);
    }

    try {
      const authRes = await fetch('/api/auth/check');
      if (authRes.ok) {
        userData = await authRes.json();
        daDangNhap = true;
      } else {
        daDangNhap = false;
      }
    } catch (err) {
      console.error('Lỗi kiểm tra auth:', err);
      daDangNhap = false;
    }

    document.addEventListener("click", clickOutside);
    return () => document.removeEventListener("click", clickOutside);
  });

  let navMenu = [
    {title: 'TRANG CHỦ', path: '/', hasDropdown: false},
    {title: 'DỊCH VỤ', path: '/dich-vu', hasDropdown: true},
    {title: 'CHUẨN ĐOÁN', path: '/chuan-doan', hasDropdown: false},
    {title: 'ĐẶT LỊCH', path: '/lich-hen', hasDropdown: false, datLich: true, requireAuth: true}
  ];

  let dropDownOpen = false;
  let userMenuOpen = false;

  function configDropdown(){
    dropDownOpen = !dropDownOpen;
    userMenuOpen = false;
  }

  function toggleUserMenu(){
    userMenuOpen = !userMenuOpen;
    dropDownOpen = false;
  }

  // @ts-ignore
  function clickOutside(event){
    if(!event.target.closest(".dropdown") && !event.target.closest(".user-menu")){
      dropDownOpen = false;
      userMenuOpen = false;
    }
  }

  function toggleMobileMenu() {
    openModal('menu');
  }

  function handleChuanDoanClick(e) {
    e.preventDefault();
    openModal('chuanDoan');
  }

  function handleNavClick(item, event) {
    if (item.requireAuth && !daDangNhap) {
      event.preventDefault();
      openModal('login');
    }
  }

  async function handleLogout() {
    try {
      const res = await fetch('/api/auth/logout', { method: 'POST' });
      if (res.ok) {
        daDangNhap = false;
        userData = null;
        window.location.href = '/';
      }
    } catch (err) {
      console.error('Lỗi logout:', err);
    }
  }
</script>

<header class="fixed top-0 left-0 right-0 z-50 bg-white shadow">
  <div class="max-w-[1400px] mx-auto w-full flex items-center justify-between p-4 py-6">
    <a href="/" class="flex items-center gap-1 ml-8">
      <img src="{favicon}" alt="logo rang" class="flex w-11 h-auto" />
      <h1 class="text-3xl font-bold">HÀO<span class="px-1 text-indigo-400 text-xl font-opensans font-bold">Smile</span></h1>
    </a>

    <button 
      on:click={toggleMobileMenu}
      class="hover:cursor-pointer md:hidden grid place-items-center mr-2 p-2 hover:bg-gray-100 rounded-lg transition-colors"
      aria-label="Toggle menu"
    >
      <i class="fa-solid fa-bars text-xl" style="color: #15243c;"></i>
    </button>

    <nav class="hidden md:flex items-center gap-4 lg:gap-6 mr-6">
      {#each navMenu as item}
        {#if item.hasDropdown}
          <div class="relative dropdown">
            <button 
              class="duration-200 hover:text-indigo-400 cursor-pointer flex items-center gap-1 dropDownMenu" 
              on:click={configDropdown}
            >
              {item.title}
              <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" class="lucide lucide-chevron-down-icon lucide-chevron-down">
                <path d="m6 9 6 6 6-6" />
              </svg>
            </button>
            <ul class="duration-200 dropMenu">
              {#each dvu as dv}
                <li><a href={'/dich-vu/' + dv.dichvuid}>{dv.tendichvu}</a></li>
              {/each}
            </ul>
          </div>
        {:else}
          <a 
            href={item.path}
            on:click={(e) => {
              if (item.title === 'CHUẨN ĐOÁN') handleChuanDoanClick(e);
              else handleNavClick(item, e);
            }}
            class="hover:text-indigo-400 cursor-pointer linknav {item.datLich ? 'btn-datlich' : ''}"
          >
            {item.title}
          </a>
        {/if}
      {/each}

      {#if !daDangNhap}
        <button
          on:click={() => openModal('login')}
          class="ml-2 px-4 py-2 bg-indigo-400 text-white rounded-lg hover:bg-indigo-500 font-semibold"
        >
          Đăng nhập
        </button>
      {/if}

      {#if daDangNhap}
        <div class="relative user-menu">
          <button 
            on:click={toggleUserMenu}
            class="flex items-center gap-2 ml-4 p-1 rounded-full hover:bg-gray-100 transition-colors"
          >
            <div class="w-10 h-10 rounded-full bg-indigo-400 flex items-center justify-center text-white font-semibold">
              {userData?.hoten?.charAt(0) || 'U'}
            </div>
            <i class="fa-solid fa-chevron-down text-xs text-gray-600"></i>
          </button>
          
          {#if userMenuOpen}
            <div class="absolute right-0 top-full mt-2 w-48 bg-white rounded-lg shadow-lg py-2 border z-50">
              <div class="px-4 py-2 border-b">
                <p class="font-semibold text-gray-800">{userData?.hoten || 'User'}</p>
                <p class="text-sm text-gray-600">{userData?.sodt || ''}</p>
              </div>
              <a href="/nguoi-dung" class="block px-4 py-2 hover:bg-gray-100 transition-colors">
                <i class="fa fa-user pr-2"></i>
                Tài khoản
              </a>
              <button 
                on:click={handleLogout}
                class="w-full text-left px-4 py-2 hover:bg-red-50 text-red-600 transition-colors"
              >
                <i class="fa fa-sign-out pr-2"></i>
                Đăng xuất
              </button>
            </div>
          {/if}
        </div>
      {/if}
    </nav>
  </div>
</header>
