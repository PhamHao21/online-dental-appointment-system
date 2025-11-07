<script>
  import { onMount } from 'svelte';
  import { goto } from '$app/navigation';

  let user = null;
  let loading = true;
  let activeTab = 'profile';
  let allLichHen = [];
  let isEditing = false;
  let editForm = { hoten: '', sodt: '', matkhau: '' };
  let message = '';

onMount(async () => {
  try {
    const authRes = await fetch('/api/auth/check');
    if (!authRes.ok) {
      goto('/');
      return;
    }

    user = await authRes.json();
    editForm = { hoten: user.hoten, sodt: user.sodt, matkhau: user.matkhau };

    if (user.role === 'admin') {
      goto('/admin/dashboard');
      return;
    }

    await loadLichHen();
    loading = false;
  } catch (err) {
    console.error('Lỗi:', err);
    goto('/');
  }
});

async function loadLichHen() {
  try {
    const res = await fetch(`/api/lich-hen?userId=${user.id}`); // ← Đổi user.id thành user.userId
    if (res.ok) {
      allLichHen = await res.json();
      console.log(' Lịch hẹn:', allLichHen);
    }
  } catch (err) {
    console.error('Lỗi load lịch hẹn:', err);
  }
}

async function handleUpdate() {
  try {
    const res = await fetch(`/api/nguoi-dung/${user.id}`, {
      method: 'PUT',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify(editForm)
    });

    if (res.ok) {
      user = { ...user, ...editForm };
      isEditing = false;
      message = ' Cập nhật thành công!';
      setTimeout(() => message = '', 3000);
    } else {
      message = ' Cập nhật thất bại';
    }
  } catch (err) {
    message = ' Lỗi kết nối';
  }
}

$: lichHenCho = allLichHen.filter(l => l.trangthai === 'cho_xac_nhan');
$: lichHenDaXN = allLichHen.filter(l => l.trangthai === 'da_xac_nhan');
$: lichSuKham = allLichHen.filter(l => l.trangthai === 'da_kham');
$: lichHuy = allLichHen.filter(l => l.trangthai === 'huy');


</script>

{#if loading}
  <div class="min-h-screen flex items-center justify-center pt-20 ">
    <p class="text-gray-600">Đang tải...</p>
  </div>
{:else}
  <div class="min-h-screen pt-32 px-4 ">
    <div class="max-w-5xl mx-auto">
      
      <!-- Header User Info -->
      <div class="bg-white/80 backdrop-blur-sm rounded-xl shadow-lg p-8 mb-6">
        <div class="flex items-center gap-4">
          <div class="w-20 h-20 rounded-full bg-indigo-400 flex items-center justify-center text-white text-3xl font-bold">
            {user.hoten.charAt(0)}
          </div>
          <div>
            <h1 class="text-3xl font-bold text-gray-800">{user.hoten}</h1>
            <p class="text-gray-600">{user.sodt}</p>
            <span class="inline-block mt-2 px-3 py-1 bg-blue-100 text-blue-600 rounded-full text-sm font-semibold">
              Người dùng
            </span>
          </div>
        </div>
      </div>

      <!-- Tabs Navigation -->
      <div class="bg-white/80 backdrop-blur-sm rounded-xl shadow-lg mb-6">
        <div class="flex border-b overflow-x-auto">
          <button
            on:click={() => activeTab = 'profile'}
            class="px-6 py-4 font-semibold whitespace-nowrap {activeTab === 'profile' ? 'text-indigo-400 border-b-2 border-indigo-400' : 'text-gray-600 hover:text-indigo-400'}"
          >
            <i class="fa fa-user mr-2"></i>
            Thông tin
          </button>
          <button
            on:click={() => activeTab = 'cho'}
            class="px-6 py-4 font-semibold whitespace-nowrap {activeTab === 'cho' ? 'text-indigo-400 border-b-2 border-indigo-400' : 'text-gray-600 hover:text-indigo-400'}"
          >
            <i class="fa fa-clock mr-2"></i>
            Chờ xác nhận ({lichHenCho.length})
          </button>
          <button
            on:click={() => activeTab = 'daxn'}
            class="px-6 py-4 font-semibold whitespace-nowrap {activeTab === 'daxn' ? 'text-indigo-400 border-b-2 border-indigo-400' : 'text-gray-600 hover:text-indigo-400'}"
          >
            <i class="fa fa-check-circle mr-2"></i>
            Đã xác nhận ({lichHenDaXN.length})
          </button>
          <button
            on:click={() => activeTab = 'dakham'}
            class="px-6 py-4 font-semibold whitespace-nowrap {activeTab === 'dakham' ? 'text-indigo-400 border-b-2 border-indigo-400' : 'text-gray-600 hover:text-indigo-400'}"
          >
            <i class="fa fa-history mr-2"></i>
            Đã khám ({lichSuKham.length})
          </button>
          <button
            on:click={() => activeTab = 'huy'}
            class="px-6 py-4 font-semibold whitespace-nowrap {activeTab === 'huy' ? 'text-indigo-400 border-b-2 border-indigo-400' : 'text-gray-600 hover:text-indigo-400'}"
          >
            <i class="fa fa-times-circle mr-2"></i>
            Đã hủy ({lichHuy.length})
          </button>
        </div>

        <div class="p-6">          
          <!-- Tab: Thông tin cá nhân -->
          {#if activeTab === 'profile'}
            {#if message}
              <div class="mb-4 p-3 bg-green-100 text-green-700 rounded-lg">{message}</div>
            {/if}

            {#if isEditing}
              <form on:submit|preventDefault={handleUpdate} class="space-y-4">
                <div>
                  <label class="block text-sm font-medium mb-2">Họ tên</label>
                  <input 
                    type="text" 
                    bind:value={editForm.hoten} 
                    class="w-full border rounded-lg p-3 focus:outline-none focus:ring-2 focus:ring-indigo-400" 
                    required 
                  />
                </div>
                <div>
                  <label class="block text-sm font-medium mb-2">Số điện thoại</label>
                  <input 
                    type="tel" 
                    bind:value={editForm.sodt} 
                    class="w-full border rounded-lg p-3 focus:outline-none focus:ring-2 focus:ring-indigo-400" 
                    required 
                  />
                </div>
                <div>
                  <label class="block text-sm font-medium mb-2">Mật khẩu</label>
                  <input 
                    type="password" 
                    bind:value={editForm.matkhau} 
                    class="w-full border rounded-lg p-3 focus:outline-none focus:ring-2 focus:ring-indigo-400" 
                    required 
                  />
                </div>
                <div class="flex gap-3">
                  <button 
                    type="submit" 
                    class="flex-1 bg-indigo-400 text-white py-3 rounded-lg font-semibold hover:bg-indigo-500 transition"
                  >
                    Lưu thay đổi
                  </button>
                  <button 
                    type="button" 
                    on:click={() => isEditing = false} 
                    class="flex-1 bg-gray-300 text-gray-700 py-3 rounded-lg font-semibold hover:bg-gray-400 transition"
                  >
                    Hủy
                  </button>
                </div>
              </form>
            {:else}
              <button 
                on:click={() => isEditing = true} 
                class="w-full bg-indigo-400 text-white py-3 rounded-lg font-semibold hover:bg-indigo-500 transition"
              >
                <i class="fa fa-edit mr-2"></i>
                Chỉnh sửa thông tin
              </button>
            {/if}

          <!-- Tab: Chờ xác nhận -->
          {:else if activeTab === 'cho'}
            {#if lichHenCho.length === 0}
              <p class="text-gray-600 text-center py-8">Không có lịch hẹn nào đang chờ xác nhận.</p>
            {:else}
              <div class="space-y-4">
                {#each lichHenCho as lich}
                  <div class="border-2 border-yellow-200 rounded-lg p-4 bg-yellow-50 hover:shadow-md transition">
                    <div class="flex justify-between items-start">
                      <div>
                        <p class="font-semibold text-lg">Lịch hẹn #{lich.lichhenid}</p>
                        <p class="text-sm text-gray-600 mt-1">
                          <i class="fa fa-calendar mr-2"></i>
                          {new Date(lich.thoigian).toLocaleString('vi-VN')}
                        </p>
                        <p class="text-sm text-gray-600">
                          <i class="fa fa-tooth mr-2"></i>
                          Dịch vụ ID: {lich.dichvuid}
                        </p>
                      </div>
                      <span class="px-3 py-1 bg-yellow-400 text-yellow-900 rounded-full text-sm font-semibold">
                        Chờ xác nhận
                      </span>
                    </div>
                  </div>
                {/each}
              </div>
            {/if}

          <!-- Tab: Đã xác nhận -->
          {:else if activeTab === 'daxn'}
            {#if lichHenDaXN.length === 0}
              <p class="text-gray-600 text-center py-8">Không có lịch hẹn nào đã xác nhận.</p>
            {:else}
              <div class="space-y-4">
                {#each lichHenDaXN as lich}
                  <div class="border-2 border-green-200 rounded-lg p-4 bg-green-50 hover:shadow-md transition">
                    <div class="flex justify-between items-start">
                      <div>
                        <p class="font-semibold text-lg">Lịch hẹn #{lich.lichhenid}</p>
                        <p class="text-sm text-gray-600 mt-1">
                          <i class="fa fa-calendar mr-2"></i>
                          {new Date(lich.thoigian).toLocaleString('vi-VN')}
                        </p>
                        <p class="text-sm text-gray-600">
                          <i class="fa fa-tooth mr-2"></i>
                          Dịch vụ ID: {lich.dichvuid}
                        </p>
                      </div>
                      <span class="px-3 py-1 bg-green-400 text-green-900 rounded-full text-sm font-semibold">
                        ✓ Đã xác nhận
                      </span>
                    </div>
                  </div>
                {/each}
              </div>
            {/if}

          <!-- Tab: Đã khám -->
          {:else if activeTab === 'dakham'}
            {#if lichSuKham.length === 0}
              <p class="text-gray-600 text-center py-8">Bạn chưa có lịch sử khám nào.</p>
            {:else}
              <div class="space-y-4">
                {#each lichSuKham as lich}
                  <div class="border-2 border-blue-200 rounded-lg p-4 bg-blue-50 hover:shadow-md transition">
                    <div class="flex justify-between items-start">
                      <div>
                        <p class="font-semibold text-lg">Lịch khám #{lich.lichhenid}</p>
                        <p class="text-sm text-gray-600 mt-1">
                          <i class="fa fa-calendar-check mr-2"></i>
                          Đã khám: {new Date(lich.thoigian).toLocaleString('vi-VN')}
                        </p>
                        <p class="text-sm text-gray-600">
                          <i class="fa fa-tooth mr-2"></i>
                          Dịch vụ ID: {lich.dichvuid}
                        </p>
                      </div>
                      <span class="px-3 py-1 bg-blue-400 text-blue-900 rounded-full text-sm font-semibold">
                        ✓ Hoàn thành
                      </span>
                    </div>
                  </div>
                {/each}
              </div>
            {/if}

          <!-- Tab: Đã hủy -->
          {:else if activeTab === 'huy'}
            {#if lichHuy.length === 0}
              <p class="text-gray-600 text-center py-8">Không có lịch hẹn nào bị hủy.</p>
            {:else}
              <div class="space-y-4">
                {#each lichHuy as lich}
                  <div class="border-2 border-red-200 rounded-lg p-4 bg-red-50 hover:shadow-md transition">
                    <div class="flex justify-between items-start">
                      <div>
                        <p class="font-semibold text-lg">Lịch hẹn #{lich.lichhenid}</p>
                        <p class="text-sm text-gray-600 mt-1">
                          <i class="fa fa-calendar-times mr-2"></i>
                          {new Date(lich.thoigian).toLocaleString('vi-VN')}
                        </p>
                        <p class="text-sm text-gray-600">
                          <i class="fa fa-tooth mr-2"></i>
                          Dịch vụ ID: {lich.dichvuid}
                        </p>
                      </div>
                      <span class="px-3 py-1 bg-red-400 text-red-900 rounded-full text-sm font-semibold">
                        ✗ Đã hủy
                      </span>
                    </div>
                  </div>
                {/each}
              </div>
            {/if}

          {/if}
        </div>
      </div>

      <!-- CTA Đặt lịch -->
      {#if activeTab !== 'profile'}
        <div class="bg-white/80 backdrop-blur-sm rounded-xl shadow-lg p-6 text-center">
          <p class="text-gray-600 mb-4">Bạn muốn đặt lịch khám mới?</p> 
        <a
          href="/lich-hen"
          class="inline-block bg-indigo-400 text-white px-8 py-3 rounded-lg font-semibold hover:bg-indigo-500 transition"
          >
          <i class="fa fa-plus-circle mr-2"></i>
          Đặt lịch ngay
        </a>

        </div>
      {/if}
    </div>
  </div>
{/if}