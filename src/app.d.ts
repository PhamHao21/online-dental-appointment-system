// See https://svelte.dev/docs/kit/types#app.d.ts
// for information about these interfaces
declare global {
  namespace App {
    // interface Error {}
    interface Locals {
      user?: {
        userId: string;
        hoTen: string;
        soDT: string;
        role: string;
      } | null;
    }
    // interface PageData {}
    // interface PageState {}
    // interface Platform {}
  }
}

// declare namespace App {
//   interface Locals {
//     user?: {
//       userId: string;
//       hoTen: string;
//       soDT: string;
//       role: string;
//       // Thêm các trường bạn muốn theo kiểu dữ liệu đúng
//     } | null;
//   }
// }

export {};
