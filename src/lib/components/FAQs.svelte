<script>
  import { datLich } from '$lib/utils/utils.js'; // ← IMPORT HÀM datLich
  
  const faqs = [
    {
      id: 1,
      question: 'Làm thế nào để đặt lịch hẹn tại Hào Smile?',
      answer: 'Bạn có thể đặt lịch dễ dàng qua website bằng cách nhấn nút "Đặt lịch" ở menu, hoặc gọi điện trực tiếp đến hotline của chúng tôi. Hệ thống sẽ tự động gợi ý khung giờ phù hợp.'
    },
    {
      id: 2,
      question: 'Có cần phải chuẩn bị gì trước khi đến khám không?',
      answer: 'Bạn chỉ cần mang theo CMND/CCCD và đến đúng giờ hẹn. Nếu có các kết quả khám nha khoa trước đó, hãy mang theo để bác sĩ tham khảo và đưa ra phương án điều trị tốt nhất.'
    },
    {
      id: 3,
      question: 'Thời gian điều trị một dịch vụ nha khoa mất bao lâu?',
      answer: 'Thời gian điều trị phụ thuộc vào từng dịch vụ cụ thể. Ví dụ: lấy cao răng mất khoảng 30-45 phút, trám răng 45-60 phút, còn bọc răng sứ có thể cần 2-3 lần hẹn. Bác sĩ sẽ tư vấn chi tiết khi khám.'
    },
    {
      id: 4,
      question: 'Chi phí điều trị có đắt không?',
      answer: 'Hào Smile cam kết giá cả minh bạch và hợp lý. Chúng tôi có nhiều gói dịch vụ và combo ưu đãi. Bạn có thể xem bảng giá chi tiết trên website hoặc liên hệ để được tư vấn phù hợp với nhu cầu và ngân sách.'
    },
    {
      id: 5,
      question: 'Có được bảo hành sau khi điều trị không?',
      answer: 'Có. Tất cả dịch vụ tại Hào Smile đều được bảo hành theo quy định. Thời gian bảo hành tùy thuộc vào từng loại dịch vụ, từ 6 tháng đến 10 năm. Chúng tôi cũng có chế độ tái khám miễn phí định kỳ.'
    },
    {
      id: 6,
      question: 'Phòng khám có đảm bảo vệ sinh an toàn không?',
      answer: 'Tuyệt đối. Chúng tôi tuân thủ nghiêm ngặt quy trình vô trùng khử khuẩn theo tiêu chuẩn Bộ Y tế. Tất cả dụng cụ đều được thanh trùng bằng máy Autoclave và sử dụng dụng cụ một lần cho từng bệnh nhân.'
    },
    {
      id: 7,
      question: 'Có dịch vụ khám cấp cứu nha khoa không?',
      answer: 'Có. Hào Smile nhận khám cấp cứu các trường hợp đau răng cấp, chảy máu, gãy răng, sưng mặt. Vui lòng gọi hotline để được hướng dẫn đến ngay hoặc đặt lịch ưu tiên trong ngày.'
    },
    {
      id: 8,
      question: 'Trẻ em có thể khám tại Hào Smile không?',
      answer: 'Có. Chúng tôi có bác sĩ chuyên khoa nha khoa trẻ em, không gian thân thiện và phương pháp điều trị nhẹ nhàng để các bé không sợ nha sĩ. Phụ huynh có thể đồng hành trong suốt quá trình khám.'
    }
  ];


  let openIndex = null;

  function toggleFaq(index) {
    openIndex = openIndex === index ? null : index;
  }
</script>


<section class="py-16">
  <div class="max-w-4xl mx-auto px-4">
    <div 
      data-sal="fade"
      data-sal-duration="600"
      class="text-center mb-12">
      <h2 class="text-4xl font-bold text-gray-800 mb-4">
        Câu hỏi <span class="text-indigo-400">thường gặp</span>
      </h2>
      <p class="text-gray-600 text-lg">
        Những câu hỏi khách hàng quan tâm nhiều nhất về dịch vụ của chúng tôi
      </p>
    </div>

    <div class="space-y-4">
      {#each faqs as faq, index}
        <div 
          data-sal="slide-up"
          data-sal-delay={index * 50}
          data-sal-duration="600"
          class="bg-white rounded-xl shadow-sm overflow-hidden transition-all hover:shadow-md">
          <!-- Câu hỏi -->
          <button
            on:click={() => toggleFaq(index)}
            class="w-full text-left p-6 flex items-center justify-between gap-4 hover:bg-gray-50 transition-colors"
          >
            <div class="flex items-start gap-4 flex-1">
              <div class="flex-shrink-0 w-8 h-8 bg-indigo-100 rounded-full flex items-center justify-center mt-1">
                <i class="fa-solid fa-question text-indigo-400"></i>
              </div>
              <h3 class="font-semibold text-lg text-gray-800 flex-1">
                {faq.question}
              </h3>
            </div>
            <div class="flex-shrink-0 w-8 h-8 rounded-full bg-indigo-50 flex items-center justify-center transition-transform {openIndex === index ? 'rotate-180' : ''}">
              <i class="fa-solid fa-chevron-down text-indigo-400"></i>
            </div>
          </button>

          <!-- Câu trả lời -->
          {#if openIndex === index}
            <div class="px-6 pb-6 animate-slideDown">
              <div class="pl-12 text-gray-600 leading-relaxed">
                {faq.answer}
              </div>
            </div>
          {/if}
        </div>
      {/each}
    </div>

    <div 
      data-sal="zoom-in"
      data-sal-duration="800"
      class="mt-12 text-center bg-white rounded-xl p-8 shadow-sm">
      <h3 class="text-2xl font-bold text-gray-800 mb-3">
        Vẫn còn thắc mắc?
      </h3>
      <p class="text-gray-600 mb-6">
        Đừng ngại liên hệ với chúng tôi. Đội ngũ tư vấn luôn sẵn sàng hỗ trợ bạn!
      </p>
      <div class="flex flex-col sm:flex-row gap-4 justify-center">
        <a
          href="tel:0123456789"
          class="inline-flex items-center justify-center gap-2 bg-indigo-400 hover:bg-indigo-500 text-white px-8 py-3 rounded-lg font-semibold transition-all transform hover:scale-105"
        >
          <i class="fa-solid fa-phone"></i>
          Gọi ngay: 0123 456 789
        </a>
        <button
          on:click={datLich}
          class="inline-flex items-center justify-center gap-2 border-2 border-indigo-400 text-indigo-400 hover:bg-indigo-400 hover:text-white px-8 py-3 rounded-lg font-semibold transition-all"
        >
          <i class="fa-solid fa-calendar-check"></i>
          Đặt lịch tư vấn
        </button>
      </div>
    </div>
  </div>
</section>

<style>
  @keyframes slideDown {
    from {
      opacity: 0;
      max-height: 0;
    }
    to {
      opacity: 1;
      max-height: 500px;
    }
  }

  .animate-slideDown {
    animation: slideDown 0.3s ease-out;
  }
</style>