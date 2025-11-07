<script>
    import favicon from '$lib/assets/favicon.svg';
    // import  { onMount }  from 'svelte';
</script>

<footer class="py-16 sm:py-20 md:py-24 px-4 md:px-8">
    <div class="max-w-[1200px] mx-auto w-full grid grid-cols-1 sm:grid-cols-2 md:grid-cols-5 gap-8 text-base">
        <div class="flex flex-col gap-4 md:col-span-2">
            <a href="/" class="flex items-center gap-1 ml-5">
        <img src="{favicon}" alt="logo rang" class="flex w-11 h-auto">
        <h1 class="text-3xl font-bold">HÀO<span class="px-1 text-indigo-400 text-xl font-opensans font-bold">Smile</span></h1>
        </a>
            <!-- <h1 class="font-semibold"></h1> -->
        <p class="ml-4.5">2025 HAO Smile. All rights reserved.</p>
        </div>
        <div class="flex flex-col gap-4">
        <p class="font-bold poppins text-base sm:text-lg">Hỗ Trợ</p>
        <a href="/dieu-khoan" class="cursor-pointer hover:text-indigo-400 duration-200">
            Điều Khoản Dịch Vụ
        </a>
        <a href="/chinh-sach-bao-hanh" class="cursor-pointer hover:text-indigo-400 duration-200">
            Chính Sách Bảo Hành
        </a>
        </div>

        <div class="flex flex-col gap-4">
        <p class="font-bold poppins text-base sm:text-lg">Liên Hệ</p>
        <a href="mailto:hotro@nhakhoabk.vn" class="cursor-pointer hover:text-indigo-400 duration-200">
        haosmile@gmail.com
        </a>
        <a href="tel:+84901234567" class="cursor-pointer hover:text-indigo-400 duration-200">
        0901 234 567
        </a>
        </div>
        <div class="flex flex-col gap-4">
            <p class="font-bold poppins text-base sm:text-lg">Theo Dõi</p>
            <a href="" target="_blank" class="cursor-pointer hover:text-indigo-400 duration-200"><i class="fa-brands fa-facebook pr-2"></i>Facebook</a>
            <a href="" target="_blank" class="cursor-pointer hover:text-indigo-400 duration-200"><i class="fa-brands fa-instagram pr-2"></i>Instagram</a>
            <a href="" target="_blank" class="cursor-pointer hover:text-indigo-400 duration-200"><i class="fa-brands fa-youtube pr-2"></i>Youtube</a>
        </div>
    </div>

</footer>