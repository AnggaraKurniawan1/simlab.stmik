<script setup>
import AppLayout from '../Layouts/AppLayout.vue'

defineProps({
  totalSertifikasi: Number,
  totalIzin: Number,
  totalPeminjaman: Number,
  totalSurat: Number,
  pendingSertifikasi: Array,
  pendingIzin: Array,
  pendingPeminjaman: Array,
  pendingSurat: Array,
})
</script>

<template>
  <AppLayout title="Dashboard Kepala Lab">
    <p class="page-title">Panel Kepala Laboratorium</p>
    <p class="page-sub">Kelola dan validasi semua permohonan layanan laboratorium.</p>

  </AppLayout>
</template>
