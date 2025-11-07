<script>
	import { datLich } from '$lib/utils/utils.js';

</script>

<section class="relative w-full min-h-screen flex items-center justify-center pt-10">
  <div class="absolute inset-0 overflow-hidden pointer-events-none">
    <div class="absolute top-20 right-10 w-72 h-72 bg-indigo-200 rounded-full mix-blend-multiply filter blur-xl opacity-30 animate-blob"></div>
    <div class="absolute top-40 left-10 w-72 h-72 bg-purple-200 rounded-full mix-blend-multiply filter blur-xl opacity-30 animate-blob animation-delay-2000"></div>
    <div class="absolute bottom-20 left-1/2 w-72 h-72 bg-pink-200 rounded-full mix-blend-multiply filter blur-xl opacity-30 animate-blob animation-delay-4000"></div>
  </div>

  <!-- Content -->
  <div class="relative z-10 max-w-6xl mx-auto px-4 text-center">
    <div class="flex flex-col gap-8 items-center justify-center">
      <!-- Badge -->
      <div class="inline-flex items-center gap-2 bg-indigo-100 text-indigo-600 px-4 py-2 rounded-full text-sm font-semibold"
      data-sal="slide-right"
      data-sal-duration="700">
        <i class="fa-solid fa-star"></i>
        <span>Nha khoa uy tín #1 tại Cần Thơ</span>
      </div>

      <!-- Main heading -->
      <h1 class="text-4xl sm:text-5xl md:text-6xl lg:text-7xl font-bold leading-tight animate-fadeInUp"
      data-sal="slide-up" 
      data-sal-duration="700" >
        Chào Mừng Đến Với
        <br/>
        <span class="font-opensans font-bold text-gray-800">HÀO</span>
        <span class="px-2 text-indigo-400 font-opensans font-bold">Smile</span>
        <br/>
        <span class="text-3xl sm:text-4xl md:text-5xl text-gray-600 font-normal">
          Nơi Yêu Thương Hàm Răng Của Bạn
        </span>
      </h1>

      <!-- Description -->
      <p class="text-lg md:text-xl text-gray-600 max-w-2xl animate-fadeInUp animation-delay-200"
      data-sal="slide-up" 
      data-sal-duration="700"
      data-sal-delay="20"
      >
        Mang đến nụ cười rạng rỡ với dịch vụ nha khoa chuyên nghiệp, 
        tận tâm và công nghệ hiện đại nhất
      </p>

      <!-- CTA Buttons -->
      <div class="flex flex-col sm:flex-row gap-4 animate-fadeInUp animation-delay-400"
      data-sal="slide-up" 
      data-sal-duration="700" >
        <button
    on:click={datLich}
    class="inline-flex items-center justify-center gap-2 bg-indigo-400 hover:bg-indigo-500 text-white px-8 py-4 rounded-full font-semibold text-lg transition-all transform hover:scale-105 shadow-lg hover:shadow-xl"
  >
    <i class="fa-solid fa-calendar-check"></i>
    Đặt lịch ngay
  </button>
        <button
  on:click={() => window.location.href = '/dich-vu'}
  class="inline-flex items-center justify-center gap-2 bg-white hover:bg-gray-50 text-indigo-400 border-2 border-indigo-400 px-8 py-4 rounded-full font-semibold text-lg transition-all transform hover:scale-105 shadow-lg hover:shadow-xl"
  data-sal="slide-up" 
  data-sal-duration="700" 
>
  <i class="fa-solid fa-tooth"></i>
  Xem dịch vụ
</button>
      </div>

      <!-- Trust indicators -->
      <div class="grid grid-cols-3 gap-8 mt-8 animate-fadeInUp animation-delay-600">
        <div class="text-center">
          <p class="text-3xl md:text-4xl font-bold text-indigo-400">UY TÍN</p>
          <!-- <p class="text-sm text-gray-600">Năm kinh nghiệm</p> -->
        </div>
        <div class="text-center">
          <p class="text-3xl md:text-4xl font-bold text-indigo-400">CHẤT LƯỢNG</p>
          <!-- <p class="text-sm text-gray-600">Khách hàng</p> -->
        </div>
        <div class="text-center">
          <p class="text-3xl md:text-4xl font-bold text-indigo-400">HIỆN ĐẠI</p>
          <!-- <p class="text-sm text-gray-600">Bác sĩ</p> -->
        </div>
      </div>
    </div>
  </div>

  <!-- Scroll down indicator -->
  <!-- <div class="absolute bottom-8 left-1/2 -translate-x-1/2 animate-bounce">
    <i class="fa-solid fa-chevron-down text-2xl text-indigo-400"></i>
  </div> -->
</section>

<style>
  @keyframes fadeIn {
    from {
      opacity: 0;
    }
    to {
      opacity: 1;
    }
  }

  @keyframes fadeInUp {
    from {
      opacity: 0;
      transform: translateY(30px);
    }
    to {
      opacity: 1;
      transform: translateY(0);
    }
  }

  @keyframes blob {
    0%, 100% {
      transform: translate(0, 0) scale(1);
    }
    33% {
      transform: translate(30px, -50px) scale(1.1);
    }
    66% {
      transform: translate(-20px, 20px) scale(0.9);
    }
  }

  .animate-fadeIn {
    animation: fadeIn 1s ease-out;
  }

  .animate-fadeInUp {
    animation: fadeInUp 1s ease-out;
  }

  .animate-blob {
    animation: blob 7s infinite;
  }

  .animation-delay-200 {
    animation-delay: 0.2s;
  }

  .animation-delay-400 {
    animation-delay: 0.4s;
  }

  .animation-delay-600 {
    animation-delay: 0.6s;
  }

  .animation-delay-2000 {
    animation-delay: 2s;
  }

  .animation-delay-4000 {
    animation-delay: 4s;
  }
</style>