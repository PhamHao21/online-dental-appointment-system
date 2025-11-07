<script>
  import { closeModal, openModal } from '$lib/store';
  import { onDestroy } from 'svelte';
  

  let hoTen = '';
  let soDT = '';
  let matKhau = '';
  let otp = ["", "", "", "", "", ""];
  let errorMessage = '';
  let successMessage = '';
  let currentOtp = '';
  let showPassword = false;
  
  function handleOtpKeydown(event, index) {
    // Nhấn Backspace → quay lại ô trước
    if (event.key === 'Backspace' && !otp[index] && index > 0) {
      const prevInput = event.target.previousElementSibling;
      if (prevInput) {
        prevInput.focus();
      }
    }
  }
  
  //Xu ly diem nguoc 60s
  let countdown = 0;
  let intervalId = null;
  let otpSent = false;
  
  async function handleSendOtp() {
    if (countdown > 0) return; // Đang đếm thì không cho gửi
    
    // Validate số điện thoại
    if (!/^(0|\+84)[3|5|7|8|9][0-9]{8}$/.test(soDT)) {
      errorMessage = 'Số điện thoại không hợp lệ. VD: 0912345678';
      return;
    }
    
    errorMessage = '';
    successMessage = '';
    
    try {
      // Gọi API gửi FAKE OTP
      const res = await fetch('/api/otp/send', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ phoneNumber: soDT })
      });
      
      const result = await res.json();
      
      if (res.ok) {
        currentOtp = result.otpForDemo; // Lấy OTP từ API
        
        // ========== HIỂN THỊ OTP BẰNG ALERT ==========
        alert(`🔐 MÃ OTP CỦA BẠN: ${currentOtp}\n\n\n\nVui lòng nhập vào 6 ô bên dưới.`);
        
        console.log(`OTP cho ${soDT}: ${currentOtp}`);
        otpSent = true;
        
        // Bắt đầu đếm ngược 60s
        countdown = 60;
        intervalId = setInterval(() => {
          countdown--;
          if (countdown <= 0) {
            clearInterval(intervalId);
          }
        }, 1000);
      } else {
        errorMessage = result.error || 'Không thể gửi OTP. Vui lòng thử lại.';
      }
    } catch (err) {
      console.error('❌ Lỗi gửi OTP:', err);
      errorMessage = 'Lỗi kết nối. Vui lòng thử lại.';
    }
  }
  
  onDestroy(() => {
    if (intervalId) clearInterval(intervalId);
  });
  
  // ========== XỬ LÝ ĐĂNG KÝ ==========
  async function handleSubmit(e) {
    e.preventDefault();
    errorMessage = '';
    successMessage = '';
    
    // Validate
    if (!hoTen.trim()) {
      errorMessage = 'Vui lòng nhập họ tên';
      return;
    }
    
    if (!soDT.trim()) {
      errorMessage = 'Vui lòng nhập số điện thoại';
      return;
    }
    
    if (!matKhau.trim()) {
      errorMessage = 'Vui lòng nhập mật khẩu';
      return;
    }
    
    if (matKhau.length < 4) {
      errorMessage = 'Mật khẩu phải có ít nhất 4 ký tự';
      return;
    }
    
    if (!otpSent) {
      errorMessage = 'Vui lòng gửi mã OTP trước';
      return;
    }
    
    const otpValue = otp.join('');
    if (otpValue.length !== 6) {
      errorMessage = 'Vui lòng nhập đầy đủ mã OTP (6 số)';
      return;
    }
    
    try {
      // Bước 1: Verify OTP
      const verifyRes = await fetch('/api/otp/verify', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ phoneNumber: soDT, otp: otpValue })
      });
      
      if (!verifyRes.ok) {
        const verifyResult = await verifyRes.json();
        errorMessage = verifyResult.error || 'Mã OTP không chính xác';
        return;
      }
      
      // Bước 2: Đăng ký user
      const registerRes = await fetch('/api/auth/dangKy', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({
          hoten: hoTen.trim(),
          sodt: soDT.trim(),
          matkhau: matKhau
        })
      });
      
      const registerResult = await registerRes.json();
      
      if (registerRes.ok) {
        successMessage = '✅ Đăng ký thành công! Đang chuyển sang đăng nhập...';
        console.log('✅ Đăng ký OK:', registerResult);
        
        setTimeout(() => {
          openModal('login');
        }, 1200);
      } else {
        errorMessage = registerResult.error || 'Đăng ký thất bại. Vui lòng thử lại.';
      }
      
    } catch (err) {
      console.error('Lỗi đăng ký:', err);
    }
  }
</script>

<div class="fixed inset-0 bg-black/40 backdrop-blur-sm flex items-center justify-center z-[100] animate-fadeIn">
  <div class="bg-white rounded-2xl shadow-xl w-[90%] max-w-md p-6 relative max-h-[90vh] overflow-y-auto">
    <button 
      on:click={closeModal} 
      class="absolute top-3 right-3 text-gray-500 hover:text-gray-700 text-2xl"
      type="button"
    >
      <i class="fa-solid fa-xmark"></i>
    </button>

    <h2 class="text-2xl font-bold text-center mb-6 text-indigo-400">Đăng Ký</h2>

    <!-- Messages -->
    {#if errorMessage}
      <div class="mb-4 p-3 bg-red-100 text-red-700 rounded-lg text-sm flex items-start gap-2">
        <i class="fa-solid fa-circle-exclamation mt-0.5"></i>
        <span>{errorMessage}</span>
      </div>
    {/if}
    
    {#if successMessage}
      <div class="mb-4 p-3 bg-green-100 text-green-700 rounded-lg text-sm flex items-start gap-2">
        <i class="fa-solid fa-circle-check mt-0.5"></i>
        <span>{successMessage}</span>
      </div>
    {/if}

    <form on:submit={handleSubmit} class="flex flex-col gap-4">
      <!-- Họ tên -->
      <div>
        <input 
          type="text" 
          placeholder="Họ và tên *" 
          bind:value={hoTen}
          class="w-full border rounded-lg p-3 focus:outline-none focus:ring-2 focus:ring-indigo-400"
          required
        />
      </div>
      
      <!-- Số điện thoại -->
      <div>
        <input 
          type="tel" 
          placeholder="Số điện thoại * (VD: 0912345678)" 
          bind:value={soDT}
          class="w-full border rounded-lg p-3 focus:outline-none focus:ring-2 focus:ring-indigo-400"
          required
        />
      </div>

      <!-- OTP Input -->
      <div>
        <label class="block text-sm font-medium text-gray-700 mb-2">
          Mã OTP <span class="text-red-500">*</span>
        </label>
        <div class="flex gap-2 items-center">
          <!-- 6 ô nhập OTP -->
          <div class="flex gap-2 flex-1">
            {#each otp as digit, i}
              <input
                bind:value={otp[i]}
                on:input={(e) => handleOtpInput(e, i)}
                on:keydown={(e) => handleOtpKeydown(e, i)}
                maxlength="1"
                type="text"
                inputmode="numeric"
                class="w-10 h-12 border-2 rounded-lg text-center text-lg font-semibold focus:outline-none focus:ring-2 focus:ring-indigo-400 focus:border-indigo-400"
              />
            {/each}
          </div>
          
          <!-- Nút gửi OTP -->
          <button
            type="button"
            on:click={handleSendOtp}
            disabled={countdown > 0 || !soDT}
            class="px-4 py-3 rounded-lg text-sm font-semibold transition whitespace-nowrap {countdown > 0 || !soDT ? 'bg-gray-300 text-gray-500 cursor-not-allowed' : 'bg-indigo-400 text-white hover:bg-indigo-500'}"
          >
            {countdown > 0 ? `${countdown}s` : 'Gửi OTP'}
          </button>
        </div>
        <p class="text-xs text-indigo-600 mt-1 font-semibold">
          OTP sẽ hiện bằng alert
        </p>
      </div>

      <!-- Mật khẩu -->
      <div>
        <input
          type="password"
          placeholder="Mật khẩu * (Tối thiểu 4 ký tự)"
          class="w-full border rounded-lg p-3 focus:outline-none focus:ring-2 focus:ring-indigo-400"
          bind:value={matKhau}
          minlength="4"
          required
        />
      </div>

      <!-- Nút đăng ký -->
      <button 
        type="submit" 
        class="w-full text-white py-3 rounded-lg font-semibold transition btn-dangky hover:opacity-90 disabled:opacity-50 disabled:cursor-not-allowed"
        disabled={!otpSent || !!successMessage}
      >
        {successMessage ? 'Đã đăng ký thành công' : 'Đăng Ký'}
      </button>
    </form>

    <!-- Chuyển sang đăng nhập -->
    <p class="text-center text-sm mt-4 text-gray-600">
      Đã có tài khoản?
      <button
        type="button"
        class="text-indigo-500 hover:underline font-semibold"
        on:click={() => openModal('login')}
      >
        Đăng nhập ngay
      </button>
    </p>
  </div>
</div>

<style>
  .btn-dangky {
    background: linear-gradient(90deg, #efd5ff 0%, #515ada 100%);
  }
  
  @keyframes fadeIn {
    from {
      opacity: 0;
    }
    to {
      opacity: 1;
    }
  }
  
  .animate-fadeIn {
    animation: fadeIn 0.2s ease-out;
  }
</style>