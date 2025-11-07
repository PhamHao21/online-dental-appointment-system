import { writable } from "svelte/store";

export const modalStore = writable({
  active: null,
  data: null,
});

export function openModal(name, data = null) {
  modalStore.set({ active: name, data });
}

export function closeModal() {
  modalStore.set({ active: null, data: null });
}

export const chuanDoanStore = writable({
  step: 1,
  selectedLoaiRang: null,
  selectedTinhTrang: [],
  results: [],
});

export function resetChuanDoan() {
  chuanDoanStore.set({
    step: 1,
    selectedLoaiRang: null,
    selectedTinhTrang: [],
    results: [],
  });
}
