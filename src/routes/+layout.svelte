<script>
  import '../app.css';
  import favicon from '$lib/assets/favicon.svg';
  import Header from '../lib/components/Header.svelte';
  import Footer from '../lib/components/Footer.svelte';
  import MenuMobile from '$lib/components/MenuMobile.svelte';
  import LoginPopup from '$lib/components/LoginPopup.svelte';
  import DangKyPopup from '$lib/components/DangKyPopup.svelte';
  import ChuanDoan from '$lib/components/ChuanDoan.svelte';
  import { onMount } from 'svelte';
  import { afterNavigate } from '$app/navigation';
  import { modalStore } from '$lib/store';
  import sal from 'sal.js';
  import 'sal.js/dist/sal.css';

  onMount(() => {
    sal({
      threshold: 0.3, // 30% của element hiện ra thì animation chạy
      once: true, // Chỉ chạy 1 lần (không lặp lại khi scroll lên/xuống)
      duration: 800, // Thời gian animation (ms)
    });
  });

  afterNavigate(() => {
  sal({ threshold: 0.3, once: true });
});

  let { children } = $props();
</script>

<svelte:head>
  <link rel="icon" href={favicon} />
</svelte:head>

<div class="flex flex-col min-h-screen">
  <Header />
  <main class="flex-grow pt-32">
    {@render children?.()}
  </main>
  <Footer />
  {#if $modalStore.active === 'login'}
    <LoginPopup/>
  {:else if $modalStore.active === 'dangky'}
    <DangKyPopup/>
  {/if}
  {#if $modalStore.active === 'chuanDoan'}
    <ChuanDoan/>
  {/if}
  <MenuMobile />
</div>


