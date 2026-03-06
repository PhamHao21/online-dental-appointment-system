// @ts-nocheck
<script>
  import { onMount } from 'svelte';
  import { goto } from '$app/navigation';

  let user = null;
  let loading = true;
  let activeTab = 'users';
  let data = [];
  let message = '';
  let showForm = false;
  let editingId = null;
  let formData = {};
  let isSubmitting = false;
  let loadingData = false;
  let abortController = null;
  let dichVuList = [];
  let selectedDichVu = [];
  let nhaSiList = [];
  let userMap =[];
  let loaiRang = [];
  let tinhTrang = [];
  let chuanDoan = [];
  let nhaSiMap ={};
  let chuanDoanMap ={};

  onMount(async () => {
    try {
      const authRes = await fetch('/api/auth/check');
      if (!authRes.ok) {
        goto('/');
        return;
      }

      user = await authRes.json();

      if (user.role !== 'admin') {
        goto('/nguoi-dung');
        return;
      }

      try {
        const dv = await fetch('/api/dich-vu');
        if(dv.ok){
          dichVuList = await dv.json();
          dichVuList.forEach(dv => {
            chuanDoanMap[dv.dichvuid] = dv.tendichvu;
          });
        }
      }catch(err){
        console.error('Lỗi tải danh sách dịch vụ:', err);
      }

      try {
        const ns = await fetch('/api/nha-si');
        if(ns.ok){
          nhaSiList = await ns.json();
          nhaSiMap = {};
          nhaSiList.forEach(ns => {
            nhaSiMap[ns.nhasiid] = ns.tennhasi;
          });
        }
      }catch(err){
        console.error('Lỗi tải danh sách nha sĩ:', err);
      }



      loading = false;
      await loadData();
    } catch (err) {
      goto('/');
    }
  });

  async function loadData() {
  if (abortController) {
    abortController.abort();
  }
  abortController = new AbortController();
  loadingData = true;
  message = '';

  try {
    let url = '';
    if (activeTab === 'users') url = '/api/nguoi-dung';
    else if (activeTab === 'nhasi') url = '/api/nha-si';
    else if (activeTab === 'dichvu') url = '/api/dich-vu';
    else if (activeTab === 'lichhen') url = '/api/lich-hen';
    else if (activeTab === 'lichtruc') url = '/api/lich-truc';
    else if (activeTab === 'loairang') url = '/api/loai-rang';
    else if (activeTab === 'tinhtrang') url = '/api/tinh-trang-rang';
    else if (activeTab === 'chuandoan') url = '/api/chuan-doan';

    console.log('Fetching:', url);
    const res = await fetch(url, { signal: abortController.signal });
    if (!res.ok) throw new Error(`HTTP ${res.status}`);

    if(activeTab === 'lichhen'){
      await loadUserMap();
    }

    if (activeTab === 'tinhtrang') await loadLoaiRang();
    if (activeTab === 'chuandoan') await loadTinhTrang();


    data = await res.json();
    console.log(' Data loaded:', data.length, 'items');
  } catch (err) {
    if (err.name === 'AbortError') {
      console.warn('⚠️ Request bị hủy vì đổi tab.');
    } else {
      console.error(' Lỗi load data:', err);
      message = ' Lỗi tải dữ liệu';
    }
  } finally {
    // Dù bị abort hay lỗi cũng phải reset
    loadingData = false;
  }
}


  function changeTab(tab) {
    activeTab = tab;
    showForm = false;
    editingId = null;
    data = []; // Clear data cũ ngay
    loadData();
  }

  function openAddForm() {
    editingId = null;
    formData = {};
    
    if (activeTab === 'users') {
      formData = { id: crypto.randomUUID(), hoten: '', sodt: '', matkhau: '', role: 'user' };
    } else if (activeTab === 'nhasi') {
      formData = { tennhasi: '', gioitinh: 'Nam', mota: '', sodt: '', email: '' };
    } else if (activeTab === 'dichvu') {
      formData = { tendichvu: '', mota: '', gia: 'Giá', imgurl: '' };
    } else if (activeTab === 'lichtruc') {
      formData = { nhasiid: '', thoigianstart: '', thoigianend: '' };
    }else if (activeTab === 'loairang') {
    formData = { tenloai: '', mota: '' };
  }else if (activeTab === 'tinhtrang') {
    formData = { loairangid: '', tentinhtrang: '', mota: '' };
  }else if (activeTab === 'chuandoan') {
    formData = { tentinhtrang: '', ketquagoiy: '', dichvuid: '' };
  }
    
    showForm = true;
  }

  function openEditForm(item) {
    editingId = item.id || item.nhasiid || item.dichvuid || item.lichhenid || item.lichtrucid;
    formData = JSON.parse(JSON.stringify(item));
    if(activeTab === 'nhasi' && item.nhasiid){
      loadNhaSiDichVu(item.nhasiid);
    }
    showForm = true;
  }

    async function loadNhaSiDichVu(nhasiid) {
    try {
      const res = await fetch(`/api/nhasi-dichvu?nhasiid=${nhasiid}`);
      if (res.ok) {
        const data = await res.json();
        selectedDichVu = data.map(nd => nd.dichvuid);
      }
    } catch (err) {
      console.error('Lỗi load dịch vụ nha sĩ:', err);
    }
    }

  async function loadUserMap() {
    try {
        const res = await fetch('/api/nguoi-dung');
        if(res.ok){
          const us = await res.json();
          userMap = {};
          us.forEach(us => {
            userMap[us.id] = us.hoten;
          });
        }
        }catch(err){
        console.error('Lỗi tải danh sách người dùng:', err);
      }
  }

  async function handleSave() {
    if (isSubmitting) return;
    isSubmitting = true;

    try {
      // Validate
      if (activeTab === 'users' && (!formData.hoten || !formData.sodt)) {
        message = ' Vui lòng điền đầy đủ họ tên và SĐT';
        isSubmitting = false;
        return;
      }
      if (activeTab === 'nhasi' && (!formData.tennhasi || !formData.sodt)) {
        message = ' Vui lòng điền đầy đủ thông tin';
        isSubmitting = false;
        return;
      }
      if (activeTab === 'dichvu' && (!formData.tendichvu || !formData.gia)) {
        message = ' Vui lòng điền đầy đủ tên và giá dịch vụ';
        isSubmitting = false;
        return;
      }
      if (activeTab === 'lichtruc' && (!formData.nhasiid || !formData.thoigianstart || !formData.thoigianend)) {
        message = ' Vui lòng điền đầy đủ thông tin lịch trực';
        isSubmitting = false;
        return;
      }
      if (activeTab === 'loairang' && (!formData.tenloai)) {
        message = ' Vui lòng điền đầy đủ tên loại răng';
        isSubmitting = false;
        return;
      }
      if (activeTab === 'tinhtrang' && (!formData.loairangid || !formData.tentinhtrang)) {
        message = ' Vui lòng điền đầy đủ thông tin tình trạng răng';
        isSubmitting = false;
        return;
      }
      if (activeTab === 'chuandoan' && (!formData.tinhtrangid || !formData.ketquagoiy || !formData.dichvuid)) {
        message = ' Vui lòng điền đầy đủ thông tin chuẩn đoán';
        isSubmitting = false;
        return;
      }

      let url = '';
      let method = 'POST';
      let body = { ...formData };

      if (activeTab === 'users') {
        url = editingId ? `/api/nguoi-dung/${editingId}` : '/api/nguoi-dung';
        method = editingId ? 'PUT' : 'POST';
        // if (!editingId) delete body.id;
      } else if (activeTab === 'nhasi') {
        url = editingId ? `/api/nha-si/${editingId}` : '/api/nha-si';
        method = editingId ? 'PUT' : 'POST';
        if (!editingId) delete body.nhasiid;
      } else if (activeTab === 'dichvu') {
        url = editingId ? `/api/dich-vu/${editingId}` : '/api/dich-vu';
        method = editingId ? 'PUT' : 'POST';
        if (!editingId) delete body.dichvuid;
        body.gia = Number(body.gia);
      } else if (activeTab === 'lichtruc') {
        url = editingId ? `/api/lich-truc/${editingId}` : '/api/lich-truc';
        method = editingId ? 'PUT' : 'POST';
        if (!editingId) delete body.lichtrucid;
      } else if (activeTab === 'loairang') {
        url = editingId ? `/api/loai-rang/${editingId}` : '/api/loai-rang';
        method = editingId ? 'PUT' : 'POST';
        if (!editingId) delete body.loairangid;
      } else if (activeTab === 'tinhtrang') {
        url = editingId ? `/api/tinh-trang-rang/${editingId}` : '/api/tinh-trang-rang';
        method = editingId ? 'PUT' : 'POST';
        if (!editingId) delete body.tinhtrangid;
        body.loairangid = Number(body.loairangid);
      } else if (activeTab === 'chuandoan') {
        url = editingId ? `/api/chuan-doan/${editingId}` : '/api/chuan-doan';
        method = editingId ? 'PUT' : 'POST';
        if (!editingId) delete body.chuandoanid;
      }

      console.log(`${method} to ${url}:`, body);

      const res = await fetch(url, {
        method,
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify(body)
      });

      if (!res.ok) {
        const error = await res.text();
        throw new Error(`HTTP ${res.status}: ${error}`);
      }

        const result = await res.json();
        const nhasiid = result.nhasiid || editingId;

        
        if (activeTab === 'nhasi' && selectedDichVu.length > 0) {
          await saveDichVuForNhaSi(nhasiid, selectedDichVu);
        }

      message = editingId ? 'Cập nhật thành công' : 'Thêm thành công';
      showForm = false;
      setTimeout(() => message = '', 3000);
      
      loadData();
    } catch (err) {
      console.error(' Lỗi save:', err);
      message = ` Lỗi: ${err.message}`;
    } finally {
      isSubmitting = false;
    }
  }



message = editingId ? 'Cập nhật thành công' : 'Thêm thành công';

  async function handleDelete(id, type) {
    if (!confirm('Xác nhận xóa?')) return;

    try {
      let url = '';
      if (type === 'users') url = `/api/nguoi-dung/${id}`;
      else if (type === 'nhasi') url = `/api/nha-si/${id}`;
      else if (type === 'dichvu') url = `/api/dich-vu/${id}`;
      else if (type === 'lichhen') url = `/api/lich-hen/${id}`;
      else if (type === 'lichtruc') url = `/api/lich-truc/${id}`;
      else if (type === 'loairang') url = `/api/loai-rang/${id}`;
      else if (type === 'tinhtrang') url = `/api/tinh-trang-rang/${id}`;
      else if (type === 'chuandoan') url = `/api/chuan-doan/${id}`;

      const res = await fetch(url, { method: 'DELETE' });
      
      if (!res.ok) throw new Error(`HTTP ${res.status}`);

      message = 'Xóa thành công';
      setTimeout(() => message = '', 3000);
      loadData();
    } catch (err) {
      console.error(' Lỗi xóa:', err);
      message = ' Lỗi xóa';
    }
  }

  async function updateTrangThai(lich, newStatus) {
    try {
      const res = await fetch(`/api/lich-hen/${lich.lichhenid}`, {
        method: 'PUT',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ trangthai: newStatus })
      });

      if (!res.ok) throw new Error(`HTTP ${res.status}`);

      message = ' Cập nhật thành công';
      setTimeout(() => message = '', 3000);
      loadData();
    } catch (err) {
      console.error(' Lỗi cập nhật:', err);
      message = ' Lỗi cập nhật';
    }
  }

  async function saveDichVuForNhaSi(nhasiid, dichvuIds) {
  try {
    // Xóa dịch vụ cũ
    await fetch(`/api/nhasi-dichvu?nhasiid=${nhasiid}`, { 
      method: 'DELETE' 
    }).catch(() => {});

    // Thêm dịch vụ mới
    for (const dichvuid of dichvuIds) {
      await fetch('/api/nhasi-dichvu', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ nhasiid, dichvuid })
      });
    }

    console.log(' Dịch vụ nha sĩ đã lưu');
  } catch (err) {
    console.error(' Lỗi lưu dịch vụ:', err);
  }
}

async function loadLoaiRang() {
    const res = await fetch('/api/loai-rang');
    loaiRang = await res.json();
  }

  async function loadTinhTrang() {
    const res = await fetch('/api/tinh-trang-rang');
    tinhTrang = await res.json();
  }

  async function loadChuanDoan() {
    const res = await fetch('/api/chuan-doan');
    chuanDoan = await res.json();
  }
</script>

{#if loading}
  <div class="min-h-screen flex items-center justify-center pt-20">
    <p class="text-gray-600">Đang tải...</p>
  </div>
{:else}
  <div class="min-h-screen pt-32 px-4 pb-8 ">
    <div class="max-w-7xl mx-auto">
      
      <!-- Header -->
      <div class="bg-white/80 backdrop-blur-sm rounded-xl shadow-lg p-6 mb-6">
        <h1 class="flex items-center text-3xl font-bold text-gray-800">
          <i class="fa fa-dashboard mr-3 text-indigo-400"></i>
          <p class="text-gray-600 mt-1">Xin chào, Master {user.hoten}</p>
        </h1>
      </div>

      {#if message}
        <div class="mb-6 p-4 {message.includes('') ? 'bg-green-100 text-green-700' : 'bg-red-100 text-red-700'} rounded-lg">
          {message}
        </div>
      {/if}

      <!-- Tabs -->
      <div class="bg-white/80 backdrop-blur-sm rounded-xl shadow-lg mb-6">
        <div class="flex border-b overflow-x-auto">
          <button
            on:click={() => changeTab('users')}
            disabled={loadingData}
            class="px-6 py-4 font-semibold whitespace-nowrap transition {activeTab === 'users' ? 'text-indigo-400 border-b-2 border-indigo-400' : 'text-gray-600 hover:text-indigo-400'} disabled:opacity-50"
          >
            <i class="fa fa-users mr-2"></i>Người dùng
          </button>
          <button
            on:click={() => changeTab('nhasi')}
            disabled={loadingData}
            class="px-6 py-4 font-semibold whitespace-nowrap transition {activeTab === 'nhasi' ? 'text-indigo-400 border-b-2 border-indigo-400' : 'text-gray-600 hover:text-indigo-400'} disabled:opacity-50"
          >
            <i class="fa fa-user-md mr-2"></i>Nha sĩ
          </button>
          <button
            on:click={() => changeTab('dichvu')}
            disabled={loadingData}
            class="px-6 py-4 font-semibold whitespace-nowrap transition {activeTab === 'dichvu' ? 'text-indigo-400 border-b-2 border-indigo-400' : 'text-gray-600 hover:text-indigo-400'} disabled:opacity-50"
          >
            <i class="fa fa-tooth mr-2"></i>Dịch vụ
          </button>
          <button
            on:click={() => changeTab('lichhen')}
            disabled={loadingData}
            class="px-6 py-4 font-semibold whitespace-nowrap transition {activeTab === 'lichhen' ? 'text-indigo-400 border-b-2 border-indigo-400' : 'text-gray-600 hover:text-indigo-400'} disabled:opacity-50"
          >
            <i class="fa fa-calendar mr-2"></i>Lịch hẹn
          </button>
          <button
            on:click={() => changeTab('lichtruc')}
            disabled={loadingData}
            class="px-6 py-4 font-semibold whitespace-nowrap transition {activeTab === 'lichtruc' ? 'text-indigo-400 border-b-2 border-indigo-400' : 'text-gray-600 hover:text-indigo-400'} disabled:opacity-50"
          >
            <i class="fa fa-clock mr-2"></i>Lịch trực
          </button>
          <button
            on:click={() => changeTab('loairang')}
            disabled={loadingData}
            class="px-6 py-4 font-semibold whitespace-nowrap transition {activeTab === 'loairang' ? 'text-indigo-400 border-b-2 border-indigo-400' : 'text-gray-600 hover:text-indigo-400'} disabled:opacity-50"
          >
            <i class="fa-solid fa-teeth mr-2"></i>Loại Răng
          </button>
          <button
            on:click={() => changeTab('tinhtrang')}
            disabled={loadingData}
            class="px-6 py-4 font-semibold whitespace-nowrap transition {activeTab === 'tinhtrang' ? 'text-indigo-400 border-b-2 border-indigo-400' : 'text-gray-600 hover:text-indigo-400'} disabled:opacity-50"
          >
            <i class="fa fa-notes-medical mr-2"></i>Tình Trạng
          </button>
          <button
            on:click={() => changeTab('chuandoan')}
            disabled={loadingData}
            class="px-6 py-4 font-semibold whitespace-nowrap transition {activeTab === 'chuandoan' ? 'text-indigo-400 border-b-2 border-indigo-400' : 'text-gray-600 hover:text-indigo-400'} disabled:opacity-50"
          >
            <i class="fa fa-stethoscope mr-2"></i>Chuẩn Đoán
          </button>
        </div>

        <!-- Add Button -->
        {#if (activeTab !== 'lichhen') && !showForm}
          <div class="p-4 border-b">
            <button
              on:click={openAddForm}
              class="bg-indigo-400 text-white px-4 py-2 rounded-lg font-semibold hover:bg-indigo-500 transition"
            >
              <i class="fa fa-plus mr-2"></i>Thêm mới
            </button>
          </div>
        {/if}

        <!-- Form -->
        {#if showForm}
          <div class="p-6 bg-indigo-50 border-b">
            <h3 class="font-bold text-lg mb-4 text-gray-800">
              {editingId ? 'Chỉnh sửa' : 'Thêm mới'}
            </h3>
            <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
              {#if activeTab === 'users'}
                <input 
                  bind:value={formData.hoten} 
                  placeholder="Họ tên" 
                  class="border-2 border-gray-300 rounded p-2 focus:border-indigo-400 focus:outline-none" 
                />
                <input 
                  bind:value={formData.sodt} 
                  placeholder="SĐT" 
                  class="border-2 border-gray-300 rounded p-2 focus:border-indigo-400 focus:outline-none" 
                />
                {#if !editingId}
                  <input 
                    bind:value={formData.matkhau} 
                    placeholder="Mật khẩu" 
                    type="password" 
                    class="border-2 border-gray-300 rounded p-2 focus:border-indigo-400 focus:outline-none" 
                  />
                {/if}
                <select 
                  bind:value={formData.role} 
                  class="border-2 border-gray-300 rounded p-2 focus:border-indigo-400 focus:outline-none"
                >
                  <option value="user">User</option>
                  <option value="admin">Admin</option>
                </select>

              {:else if activeTab === 'nhasi'}
                <input 
                  bind:value={formData.tennhasi} 
                  placeholder="Tên nha sĩ" 
                  class="border-2 border-gray-300 rounded p-2 focus:border-indigo-400 focus:outline-none" 
                />
                <select 
                  bind:value={formData.gioitinh} 
                  class="border-2 border-gray-300 rounded p-2 focus:border-indigo-400 focus:outline-none"
                >
                  <option value="Nam">Nam</option>
                  <option value="Nữ">Nữ</option>
                </select>
                <input 
                  bind:value={formData.sodt} 
                  placeholder="SĐT" 
                  class="border-2 border-gray-300 rounded p-2 focus:border-indigo-400 focus:outline-none" 
                />
                <input 
                  bind:value={formData.email} 
                  placeholder="Email" 
                  class="border-2 border-gray-300 rounded p-2 focus:border-indigo-400 focus:outline-none" 
                />
                <textarea 
                  bind:value={formData.mota} 
                  placeholder="Mô tả" 
                  class="border-2 border-gray-300 rounded p-2 focus:border-indigo-400 focus:outline-none md:col-span-2"
                ></textarea>
              <div class="md:col-span-2">
                <label class="block text-sm font-semibold text-gray-700 mb-2">Chọn dịch vụ</label>
                <div class="border-2 border-gray-300 rounded p-3 bg-white max-h-48 overflow-y-auto">
                  {#each dichVuList as dv}
                    <label class="flex items-center gap-2 py-2">
                      <input 
                        type="checkbox" 
                        value={dv.dichvuid}
                        bind:group={selectedDichVu}
                        class="w-4 h-4 rounded"
                      />
                      <span class="text-sm">{dv.tendichvu} - {Number(dv.gia).toLocaleString()}₫</span>
                    </label>
                  {/each}
                </div>
              </div>

              {:else if activeTab === 'dichvu'}
                <input 
                  bind:value={formData.tendichvu} 
                  placeholder="Tên dịch vụ" 
                  class="border-2 border-gray-300 rounded p-2 focus:border-indigo-400 focus:outline-none" 
                />
                <input 
                  bind:value={formData.gia} 
                  placeholder="Giá" 
                  type="number" 
                  class="border-2 border-gray-300 rounded p-2 focus:border-indigo-400 focus:outline-none" 
                />
                <input 
                  bind:value={formData.imgurl} 
                  placeholder="URL ảnh" 
                  class="border-2 border-gray-300 rounded p-2 focus:border-indigo-400 focus:outline-none md:col-span-2" 
                />
                <textarea 
                  bind:value={formData.mota} 
                  placeholder="Mô tả" 
                  class="border-2 border-gray-300 rounded p-2 focus:border-indigo-400 focus:outline-none md:col-span-2"
                ></textarea>

              {:else if activeTab === 'lichtruc'}
              <select 
                bind:value={formData.nhasiid} 
                class="border-2 border-gray-300 rounded p-2 focus:border-indigo-400 focus:outline-none md:col-span-2"
                required
              >
                <option value="">-- Chọn nha sĩ --</option>
                {#each nhaSiList as ns}
                  <option value={ns.nhasiid}>
                    {ns.tennhasi} ({ns.gioitinh})
                  </option>
                {/each}
              </select>
              
              <div class="md:col-span-2 space-y-3 mt-2">
                <div class="flex gap-3">
                  <div class="flex-1">
                    <label class="block text-sm font-semibold text-gray-700 mb-1">Từ</label>
                    <input 
                      bind:value={formData.thoigianstart} 
                      placeholder="Chọn thời gian bắt đầu" 
                      type="datetime-local"
                      class="w-full border-2 border-gray-300 rounded p-2 focus:border-indigo-400 focus:outline-none"
                      required
                    />
                  </div>
                  <div class="flex-1">
                    <label class="block text-sm font-semibold text-gray-700 mb-1">Đến</label>
                    <input 
                      bind:value={formData.thoigianend} 
                      placeholder="Chọn thời gian kết thúc" 
                      type="datetime-local"
                      class="w-full border-2 border-gray-300 rounded p-2 focus:border-indigo-400 focus:outline-none"
                      required
                    />
                  </div>
                </div>
              </div>
              {:else if activeTab === 'loairang'}
              <input 
                bind:value={formData.tenloai}
                placeholder="Tên loại răng"
                class="border-2 border-gray-300 rounded p-2 focus:border-indigo-400 focus:outline-none md:col-span-2"
              />
              <textarea 
                bind:value={formData.mota} 
                placeholder="Mô tả" 
                class="border-2 border-gray-300 rounded p-2 focus:border-indigo-400 focus:outline-none md:col-span-2"/>
              {:else if activeTab === 'tinhtrang'}
                <select 
                  bind:value={formData.loairangid}
                  class="border-2 border-gray-300 rounded p-2 focus:border-indigo-400 focus:outline-none md:col-span-2"
                >
                  <option value="">-- Chọn loại răng --</option>
                  {#each loaiRang as lr}
                    <option value={lr.loairangid}>{lr.tenloai}</option>
                  {/each}
                </select>
                <input 
                  bind:value={formData.tentinhtrang}
                  placeholder="Tên tình trạng"
                  class="border-2 border-gray-300 rounded p-2 focus:border-indigo-400 focus:outline-none md:col-span-2"
                />
                <textarea 
                  bind:value={formData.mota} 
                  placeholder="Mô tả" 
                  class="border-2 border-gray-300 rounded p-2 focus:border-indigo-400 focus:outline-none md:col-span-2"/>
                {:else if activeTab === 'chuandoan'}
                  <select 
                    bind:value={formData.tinhtrangid}
                    class="border-2 border-gray-300 rounded p-2 focus:border-indigo-400 focus:outline-none md:col-span-2"
                  >
                    <option value="">-- Chọn tình trạng --</option>
                    {#each tinhTrang as tt}
                      <option value={tt.tinhtrangid}>{tt.tentinhtrang}</option>
                    {/each}
                  </select>
                  <input 
                    bind:value={formData.ketquagoiy}
                    placeholder="Tên kết quả gợi ý"
                    class="border-2 border-gray-300 rounded p-2 focus:border-indigo-400 focus:outline-none md:col-span-2"
                  />
                  <select 
                    bind:value={formData.dichvuid}
                    class="border-2 border-gray-300 rounded p-2 focus:border-indigo-400 focus:outline-none md:col-span-2"
                  >
                    <option value="">-- Chọn dịch vụ --</option>
                    {#each dichVuList as dv}
                      <option value={dv.dichvuid}>{dv.tendichvu}</option>
                    {/each}
                  </select>
            {/if}
            </div>
            <div class="flex gap-3 mt-4">
              <button 
                on:click={handleSave}
                disabled={isSubmitting}
                class="bg-indigo-400 text-white px-4 py-2 rounded hover:bg-indigo-500 transition disabled:opacity-50 disabled:cursor-not-allowed font-semibold"
              >
                {isSubmitting ? 'Đang lưu...' : 'Lưu'}
              </button>
              <button 
                on:click={() => showForm = false}
                class="bg-gray-300 text-gray-700 px-4 py-2 rounded hover:bg-gray-400 transition font-semibold"
              >
                Hủy
              </button>
            </div>
          </div>
        {/if}

        <!-- Loading indicator -->
        {#if loadingData}
          <div class="p-4 bg-blue-50 text-blue-600 text-center">
            <i class="fa fa-spinner fa-spin mr-2"></i>
            Đang tải dữ liệu...
          </div>
        {/if}

        <!-- Table -->
        {#if !loadingData}
          <div class="p-6 overflow-x-auto">
            <table class="w-full text-sm">
              <thead>
                <tr class="border-b bg-gray-50">
                  {#if activeTab === 'users'}
                    <th class="text-left p-3">ID</th>
                    <th class="text-left p-3">Họ tên</th>
                    <th class="text-left p-3">SĐT</th>
                    <th class="text-left p-3">Role</th>
                    
                  {:else if activeTab === 'nhasi'}
                    <th class="text-left p-3">ID</th>
                    <th class="text-left p-3">Tên nha sĩ</th>
                    <th class="text-left p-3">GT</th>
                    <th class="text-left p-3">SĐT</th>
                    <th class="text-left p-3">Email</th>
                    
                  {:else if activeTab === 'dichvu'}
                    <th class="text-left p-3">ID</th>
                    <th class="text-left p-3">Tên dịch vụ</th>
                    <th class="text-left p-3">Giá</th>
                    
                  {:else if activeTab === 'lichhen'}
                    <th class="text-left p-3">ID</th>
                    <th class="text-left p-3">User</th>
                    <th class="text-left p-3">Nha sĩ</th>
                    <th class="text-left p-3">Dịch vụ</th>
                    <th class="text-left p-3">Thời gian</th>
                    <th class="text-left p-3">Trạng thái</th>
                    
                  {:else if activeTab === 'lichtruc'}
                    <th class="text-left p-3">ID</th>
                    <th class="text-left p-3">Nha sĩ ID</th>
                    <th class="text-left p-3">Từ</th>
                    <th class="text-left p-3">Đến</th>
                  
                  {:else if activeTab === 'loairang'}
                    <th class="text-left p-3">ID</th>
                    <th class="text-left p-3">Tên loại răng</th>
                    <th class="text-left p-3">Mô tả</th>
                  
                  {:else if activeTab === 'tinhtrang'}
                    <th class="text-left p-3">ID</th>
                    <th class="text-left p-3">Loại răng</th>
                    <th class="text-left p-3">Tên tình trạng</th>

                  {:else if activeTab === 'chuandoan'}
                    <th class="text-left p-3">ID</th>
                    <th class="text-left p-3">Tình trạng</th>
                    <th class="text-left p-3">Kết quả gợi ý</th>
                    <th class="text-left p-3">Dịch vụ</th>
                  {/if}
                </tr>
              </thead>
              <tbody>
                {#if data.length === 0}
                  <tr>
                    <td colspan="10" class="text-center p-8 text-gray-500">
                      Không có dữ liệu
                    </td>
                  </tr>
                {:else}
                  {#each data as item}
                    <tr class="border-b hover:bg-gray-50">
                      {#if activeTab === 'users'}
                        <td class="p-3 text-xs">{item.id.slice(0, 8)}...</td>
                        <td class="p-3">{item.hoten}</td>
                        <td class="p-3">{item.sodt}</td>
                        <td class="p-3"><span class="px-2 py-1 bg-indigo-100 text-indigo-600 rounded text-xs font-semibold">{item.role}</span></td>
                        <td class="p-3 text-right space-x-2">
                          <button on:click={() => openEditForm(item)} class="text-indigo-600 hover:text-indigo-800 font-semibold text-xs">Sửa</button>
                          <button on:click={() => handleDelete(item.id, 'users')} class="text-red-600 hover:text-red-800 font-semibold text-xs">Xóa</button>
                        </td>

                      {:else if activeTab === 'nhasi'}
                        <td class="p-3">{item.nhasiid}</td>
                        <td class="p-3">{item.tennhasi}</td>
                        <td class="p-3">{item.gioitinh}</td>
                        <td class="p-3">{item.sodt}</td>
                        <td class="p-3">{item.email || '-'}</td>
                        <td class="p-3 text-right space-x-2">
                          <button on:click={() => openEditForm(item)} class="text-indigo-600 hover:text-indigo-800 font-semibold text-xs">Sửa</button>
                          <button on:click={() => handleDelete(item.nhasiid, 'nhasi')} class="text-red-600 hover:text-red-800 font-semibold text-xs">Xóa</button>
                        </td>

                      {:else if activeTab === 'dichvu'}
                        <td class="p-3">{item.dichvuid}</td>
                        <td class="p-3">{item.tendichvu}</td>
                        <td class="p-3">{Number(item.gia).toLocaleString()}₫</td>
                        <td class="p-3 text-right space-x-2">
                          <button on:click={() => openEditForm(item)} class="text-indigo-600 hover:text-indigo-800 font-semibold text-xs">Sửa</button>
                          <button on:click={() => handleDelete(item.dichvuid, 'dichvu')} class="text-red-600 hover:text-red-800 font-semibold text-xs">Xóa</button>
                        </td>

                      {:else if activeTab === 'lichhen'}
                        <td class="p-3 text-xs">{item.lichhenid}</td>
                        <td class="p-3">{userMap[item.id] || 'Không tìm thấy'}</td>
                        <td class="p-3">{item.nhasiid}</td>
                        <td class="p-3">{item.dichvuid}</td>
                        <td class="p-3 text-xs">{new Date(item.thoigian).toLocaleString('vi-VN')}</td>
                        <td class="p-3">
                          <select
                            value={item.trangthai}
                            on:change={(e) => updateTrangThai(item, e.target.value)}
                            class="border-2 border-gray-300 rounded px-2 py-1 text-xs focus:border-indigo-400 focus:outline-none"
                          >
                            <option value="cho_xac_nhan">Chờ xác nhận</option>
                            <option value="da_xac_nhan">Đã xác nhận</option>
                            <option value="da_kham">Đã khám</option>
                            <option value="huy">Hủy</option>
                          </select>
                        </td>
                        <td class="p-3 text-right">
                          <button on:click={() => handleDelete(item.lichhenid, 'lichhen')} class="text-red-600 hover:text-red-800 font-semibold text-xs">Xóa</button>
                        </td>

                      {:else if activeTab === 'lichtruc'}
                        <td class="p-3">{item.lichtrucid}</td>
                        <td class="p-3">{nhaSiMap[item.nhasiid] || item.nhasiid}</td>
                        <td class="p-3 text-xs">{new Date(item.thoigianstart).toLocaleString('vi-VN')}</td>
                        <td class="p-3 text-xs">{new Date(item.thoigianend).toLocaleString('vi-VN')}</td>
                        <td class="p-3 text-right space-x-2">
                          <button on:click={() => openEditForm(item)} class="text-indigo-600 hover:text-indigo-800 font-semibold text-xs">Sửa</button>
                          <button on:click={() => handleDelete(item.lichtrucid, 'lichtruc')} class="text-red-600 hover:text-red-800 font-semibold text-xs">Xóa</button>
                        </td>

                      {:else if activeTab === 'loairang'}
                        <td class="p-3">{item.loairangid}</td>
                        <td class="p-3">{item.tenloai}</td>
                        <td class="p-3">{item.mota || '-'}</td>
                        <td class="p-3 text-right space-x-2">
                          <button on:click={() => openEditForm(item)} class="text-indigo-600 hover:text-indigo-800 font-semibold text-xs">Sửa</button>
                          <button on:click={() => handleDelete(item.loairangid, 'loairang')} class="text-red-600 hover:text-red-800 font-semibold text-xs">Xóa</button>
                        </td>

                      {:else if activeTab === 'tinhtrang'}
                        <td class="p-3">{item.tinhtrangid}</td>
                        <td class="p-3">{loaiRang.find(lr => lr.loairangid === item.loairangid)?.tenloai || '-'}</td>
                        <td class="p-3">{item.tentinhtrang}</td>
                        <td class="p-3 text-right space-x-2">
                          <button on:click={() => openEditForm(item)} class="text-indigo-600 hover:text-indigo-800 font-semibold text-xs">Sửa</button>
                          <button on:click={() => handleDelete(item.tinhtrangid, 'tinhtrang')} class="text-red-600 hover:text-red-800 font-semibold text-xs">Xóa</button>
                        </td>

                      {:else if activeTab === 'chuandoan'}
                        <td class="p-3">{item.chuandoanid}</td>
                        <td class="p-3">{tinhTrang.find(tt => tt.tinhtrangid === item.tinhtrangid)?.tentinhtrang || '-'}</td>
                        <td class="p-3">{item.ketquagoiy}</td>
                        <td class="p-3">{chuanDoanMap[item.dichvuid] || '-'}</td>
                        <td class="p-3 text-right space-x-2">
                          <button on:click={() => openEditForm(item)} class="text-indigo-600 hover:text-indigo-800 font-semibold text-xs">Sửa</button>
                          <button on:click={() => handleDelete(item.chuandoanid, 'chuandoan')} class="text-red-600 hover:text-red-800 font-semibold text-xs">Xóa</button>
                        </td>
                      {/if}
                    </tr>
                  {/each}
                {/if}
              </tbody>
            </table>
          </div>
        {/if}
      </div>
    </div>
  </div>
{/if}