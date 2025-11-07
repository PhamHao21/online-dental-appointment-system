<script>
	import { goto } from '$app/navigation';
	import { closeModal, openModal } from '$lib/store';

	let soDT = '';
	let matKhau = '';
	let errorMsg = '';
	let loading = false;
	let showPassword = false;

	async function handleLogin(e) {
		e.preventDefault();
		loading = true;
		errorMsg = '';

		try {
			const res = await fetch('/api/auth/login', {
				method: 'POST',
				headers: { 'Content-Type': 'application/json' },
				body: JSON.stringify({
					sodt: soDT.trim(),
					matkhau: matKhau.trim()
				})
			});

			const data = await res.json();

			if (!res.ok) {
				errorMsg = data.error || 'Đăng nhập thất bại';
			} else {
				console.log('Đăng nhập OK:', data);
				closeModal();

				// 🔹 Lấy đường dẫn redirect nếu có (được set ở Header khi nhấn vào Đặt lịch)
				const redirect = sessionStorage.getItem('loginRedirect');
				if (redirect) {
					sessionStorage.removeItem('loginRedirect');
					goto(redirect);
				} else {
					// 🔹 Nếu login bình thường từ header -> ở lại trang hiện tại
					location.reload();
				}
			}
		} catch (err) {
			console.error('Lỗi đăng nhập:', err);
			errorMsg = 'Lỗi kết nối server';
		} finally {
			loading = false;
		}
	}
</script>

<div class="fixed inset-0 bg-black/40 backdrop-blur-sm flex items-center justify-center z-[100] animate-fadeIn">
	<div class="bg-white rounded-2xl shadow-xl w-[90%] max-w-md p-6 relative">
		<button
			on:click={closeModal}
			class="absolute top-3 right-3 text-gray-500 hover:text-gray-700 text-2xl"
			type="button"
		>
			<i class="fa-solid fa-xmark"></i>
		</button>

		<h2 class="text-2xl font-bold text-center mb-6 text-indigo-400">Đăng Nhập</h2>

		<form on:submit={handleLogin} class="flex flex-col gap-4">
			<input
				type="text"
				placeholder="Số điện thoại"
				class="border rounded-lg p-3 focus:outline-none focus:ring-2 focus:ring-indigo-400"
				bind:value={soDT}
				required
			/>

			<input
				type="password"
				placeholder="Mật khẩu"
				class="border rounded-lg p-3 focus:outline-none focus:ring-2 focus:ring-indigo-400"
				bind:value={matKhau}
				required
			/>

			{#if errorMsg}
				<p class="text-red-500 text-sm text-center flex items-center justify-center gap-2">
					<i class="fa-solid fa-circle-exclamation"></i>
					{errorMsg}
				</p>
			{/if}

			<button
				type="submit"
				class="duration-200 transition btn-dangnhap disabled:opacity-50 py-3"
				disabled={loading}
			>
				{loading ? 'Đang đăng nhập...' : 'Đăng Nhập'}
			</button>
		</form>

		<div class="text-center mt-4">
			<p class="text-sm mt-2 text-gray-600">
				Chưa có tài khoản?
				<button
					type="button"
					class="text-indigo-500 hover:underline font-semibold"
					on:click={() => openModal('dangky')}
				>
					Đăng ký ngay
				</button>
			</p>
		</div>
	</div>
</div>

<style>
	.btn-dangnhap {
		background: linear-gradient(90deg, #efd5ff 0%, #515ada 100%);
		color: white;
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
