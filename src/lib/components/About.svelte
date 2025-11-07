<script>
	import { datLich } from '$lib/utils/utils.js';

  const highlights = [
    {
      icon: 'fa-solid fa-user-doctor',
      title: 'Đội ngũ bác sĩ',
      description: 'Bác sĩ giàu kinh nghiệm, tận tâm với nghề'
    },
    {
      icon: 'fa-solid fa-tooth',
      title: 'Công nghệ hiện đại',
      description: 'Thiết bị y tế tiên tiến, đảm bảo chất lượng'
    },
    {
      icon: 'fa-solid fa-shield-heart',
      title: 'An toàn vệ sinh',
      description: 'Tuân thủ nghiêm ngặt quy trình khử trùng'
    },
    {
      icon: 'fa-solid fa-clock',
      title: 'Linh hoạt thời gian',
      description: 'Đặt lịch dễ dàng, phù hợp lịch trình của bạn'
    }
  ];

  const stats = [
    { number: '10+', label: 'Năm kinh nghiệm' },
    { number: '5000+', label: 'Khách hàng hài lòng' },
    { number: '10+', label: 'Bác sĩ chuyên khoa' },
    { number: '8+', label: 'Dịch vụ nha khoa' }
  ];
</script>


<section class="py-16">
  <div class="max-w-7xl mx-auto px-4">
    <div 
      class="text-center mb-12"
      data-sal="slide-up" 
      data-sal-duration="700" >
      <h2 class="text-4xl font-bold text-gray-800 mb-4">
        Về Hào <span class="text-indigo-400"> Smile</span>
      </h2>
      <p class="text-gray-600 text-lg max-w-3xl mx-auto"
      data-sal="slide-up" 
      data-sal-duration="700">
        Hào Smile là phòng khám nha khoa uy tín với hơn 10 năm kinh nghiệm trong lĩnh vực chăm sóc 
        sức khỏe răng miệng. Chúng tôi cam kết mang đến dịch vụ chất lượng cao với đội ngũ bác sĩ 
        chuyên nghiệp và trang thiết bị hiện đại.
      </p>
    </div>

    <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6 mb-16">
      {#each highlights as item, index}
        <div 
          data-sal="zoom-in"
          data-sal-delay={index * 100}
          data-sal-duration="600"
          class="text-center p-6 rounded-xl hover:shadow-lg transition-all duration-300 group bg-white/80 backdrop-blur-sm">
          <div class="w-16 h-16 bg-indigo-100 rounded-full flex items-center justify-center mx-auto mb-4 group-hover:bg-indigo-400 transition-colors">
            <i class="{item.icon} text-3xl text-indigo-400 group-hover:text-white transition-colors"></i>
          </div>
          <h3 class="font-bold text-xl mb-2 text-gray-800">{item.title}</h3>
          <p class="text-gray-600">{item.description}</p>
        </div>
      {/each}
    </div>

    <div class="grid md:grid-cols-2 gap-12 items-center mb-16">
      <!-- Hình ảnh -->
      <div 
        data-sal="slide-right"
        data-sal-duration="800"
        class="relative">
        <img
          src="https://images.unsplash.com/photo-1629909615184-74f495363b67?w=800&h=600&fit=crop"
          alt="Phòng khám Hào Smile"
          class="rounded-2xl shadow-xl w-full"
        />
        <div class="absolute -bottom-6 -right-6 bg-indigo-400 text-white p-6 rounded-xl shadow-lg"
          data-sal="slide-left" 
          data-sal-duration="700"
          data-sal-delay="10">
          <p class="text-3xl font-bold"
          data-sal="slide-left" 
          data-sal-duration="700"
          data-sal-delay="20" >100%</p>
          <p class="text-sm"
          data-sal="slide-left" 
          data-sal-duration="700"
          data-sal-delay="20">Khách hàng hài lòng</p>
        </div>
      </div>

      <!-- Nội dung -->
      <div 
        data-sal="slide-left"
        data-sal-duration="800"
        class="bg-white/80 backdrop-blur-sm rounded-2xl p-8 shadow-lg">
        <h3 class="text-3xl font-bold text-gray-800 mb-6">
          Tại sao chọn Hào
          <span class="text-indigo-400">Smile</span>
        </h3>
        <div class="space-y-4">
          <div class="flex gap-4">
            <div class="flex-shrink-0">
              <i class="fa-solid fa-check-circle text-2xl text-indigo-400"></i>
            </div>
            <div>
              <h4 class="font-semibold text-lg mb-1">Đội ngũ chuyên gia hàng đầu</h4>
              <p class="text-gray-600">Bác sĩ được đào tạo bài bản, có nhiều năm kinh nghiệm trong và ngoài nước.</p>
            </div>
          </div>

          <div class="flex gap-4">
            <div class="flex-shrink-0">
              <i class="fa-solid fa-check-circle text-2xl text-indigo-400"></i>
            </div>
            <div>
              <h4 class="font-semibold text-lg mb-1">Công nghệ tiên tiến</h4>
              <p class="text-gray-600">Trang bị máy móc hiện đại, áp dụng kỹ thuật điều trị mới nhất.</p>
            </div>
          </div>

          <div class="flex gap-4">
            <div class="flex-shrink-0">
              <i class="fa-solid fa-check-circle text-2xl text-indigo-400"></i>
            </div>
            <div>
              <h4 class="font-semibold text-lg mb-1">Dịch vụ tận tâm</h4>
              <p class="text-gray-600">Chăm sóc khách hàng chu đáo, tư vấn nhiệt tình trước và sau điều trị.</p>
            </div>
          </div>

          <div class="flex gap-4">
            <div class="flex-shrink-0">
              <i class="fa-solid fa-check-circle text-2xl text-indigo-400"></i>
            </div>
            <div>
              <h4 class="font-semibold text-lg mb-1">Giá cả hợp lý</h4>
              <p class="text-gray-600">Chi phí minh bạch, nhiều gói ưu đãi và chương trình khuyến mãi.</p>
            </div>
          </div>
        </div>

        <!-- <a
          href="/dich-vu"
          class="inline-block mx-2 mt-8 bg-indigo-400 hover:bg-indigo-500 text-white px-4 py-3 rounded-lg font-semibold transition-all transform hover:scale-105"
          data-sal="slide-left" 
          data-sal-duration="700"
          data-sal-delay="20"
        >
          Xem dịch vụ
        </a> -->
        <div class="flex justify-between gap-4">
          <!-- <a
          href="/goi-combo"
          class="inline-block mt-8 bg-indigo-400 hover:bg-indigo-500 text-white px-4 py-3 rounded-lg font-semibold transition-all transform hover:scale-105"
          data-sal="slide-left" 
          data-sal-duration="700"
          data-sal-delay="20"
        >
          Xem Gói Combo
        </a> -->
        <a
          href="/bang-gia"
          class="inline-block ml-auto mt-8 bg-indigo-400 hover:bg-indigo-500 text-white px-4 py-3 rounded-lg font-semibold transition-all transform hover:scale-105"
          data-sal="slide-left" 
          data-sal-duration="700"
          data-sal-delay="20"
        >
          Xem Dịch Vụ
        </a>
        </div>
      </div>
    </div>

    <div 
      data-sal="slide-up"
      data-sal-duration="800"
      class="bg-gradient-to-r from-indigo-400 to-purple-400 rounded-2xl p-8 md:p-12">
      <div class="grid grid-cols-2 md:grid-cols-4 gap-8 text-center text-white">
        {#each stats as stat}
          <div>
            <p class="text-4xl md:text-5xl font-bold mb-2">{stat.number}</p>
            <p class="text-sm md:text-base opacity-90">{stat.label}</p>
          </div>
        {/each}
      </div>
    </div>
  </div>
</section>