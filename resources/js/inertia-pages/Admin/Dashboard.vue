<script setup>
import AppLayout from '../Layouts/AppLayout.vue'

const props = defineProps({
  totalSertifikasi: Number,
  totalIzin: Number,
  totalPeminjaman: Number,
  totalSurat: Number,
  jadwalHariIni: Array
})
</script>

<template>
  <AppLayout title="Dashboard Admin">
    <p class="page-title">Panel Admin SILAB</p>
    <p class="page-sub">Kelola semua permohonan dan data layanan laboratorium.</p>

    <div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(200px,1fr));gap:20px;margin-bottom:24px">
      <div style="background:#fff;border-radius:16px;padding:20px;box-shadow:0 2px 12px rgba(0,0,0,.05);border-bottom:4px solid #4f46e5;display:flex;align-items:center;gap:16px">
        <div style="width:50px;height:50px;border-radius:12px;background:rgba(79,70,229,.1);color:#4f46e5;display:flex;align-items:center;justify-content:center;font-size:24px">
          <i class="fa fa-certificate"></i>
        </div>
        <div>
          <div style="font-size:24px;font-weight:800;color:#0f172a;line-height:1">{{ totalSertifikasi }}</div>
          <div style="font-size:13px;color:#64748b;margin-top:4px;font-weight:600">Sertifikasi Baru</div>
        </div>
      </div>
      
      <div style="background:#fff;border-radius:16px;padding:20px;box-shadow:0 2px 12px rgba(0,0,0,.05);border-bottom:4px solid #06b6d4;display:flex;align-items:center;gap:16px">
        <div style="width:50px;height:50px;border-radius:12px;background:rgba(6,182,212,.1);color:#06b6d4;display:flex;align-items:center;justify-content:center;font-size:24px">
          <i class="fa fa-microscope"></i>
        </div>
        <div>
          <div style="font-size:24px;font-weight:800;color:#0f172a;line-height:1">{{ totalIzin }}</div>
          <div style="font-size:13px;color:#64748b;margin-top:4px;font-weight:600">Izin Penelitian Baru</div>
        </div>
      </div>

      <div style="background:#fff;border-radius:16px;padding:20px;box-shadow:0 2px 12px rgba(0,0,0,.05);border-bottom:4px solid #f59e0b;display:flex;align-items:center;gap:16px">
        <div style="width:50px;height:50px;border-radius:12px;background:rgba(245,158,11,.1);color:#f59e0b;display:flex;align-items:center;justify-content:center;font-size:24px">
          <i class="fa fa-school"></i>
        </div>
        <div>
          <div style="font-size:24px;font-weight:800;color:#0f172a;line-height:1">{{ totalPeminjaman }}</div>
          <div style="font-size:13px;color:#64748b;margin-top:4px;font-weight:600">Peminjaman Lab Baru</div>
        </div>
      </div>

      <div style="background:#fff;border-radius:16px;padding:20px;box-shadow:0 2px 12px rgba(0,0,0,.05);border-bottom:4px solid #ef4444;display:flex;align-items:center;gap:16px">
        <div style="width:50px;height:50px;border-radius:12px;background:rgba(239,68,68,.1);color:#ef4444;display:flex;align-items:center;justify-content:center;font-size:24px">
          <i class="fa fa-file-alt"></i>
        </div>
        <div>
          <div style="font-size:24px;font-weight:800;color:#0f172a;line-height:1">{{ totalSurat }}</div>
          <div style="font-size:13px;color:#64748b;margin-top:4px;font-weight:600">Surat Bebas Lab Baru</div>
        </div>
      </div>
    </div>

  </AppLayout>
</template>
