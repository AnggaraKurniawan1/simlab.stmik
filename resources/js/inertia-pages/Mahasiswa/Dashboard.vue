<script setup>
import { computed } from 'vue'
import { Link, usePage } from '@inertiajs/vue3'
import AppLayout from '../Layouts/AppLayout.vue'

const props = defineProps({
  pendingSertifikasi: Number,
  pendingIzin: Number,
  pendingPeminjaman: Number,
  pendingSurat: Number,
  logAktivitas: Array,
  profileCheck: Object,
})

const page = usePage()
const auth = computed(() => page.props.auth)

const cardsLocked = computed(() => !props.profileCheck?.can_access)
</script>

<template>
  <AppLayout title="Dashboard Mahasiswa">
    <p class="page-title">Halo, {{ auth.user?.name }}!</p>
    <p class="page-sub">Selamat datang di SILAB - akses semua layanan laboratorium di bawah ini.</p>

    <div
      v-if="cardsLocked"
      class="dashboard-warning"
      style="background:#fef3c7;border:1.5px solid #fcd34d;border-radius:12px;padding:16px;margin-bottom:24px;display:flex;align-items:flex-start;gap:12px"
    >
      <div style="flex-shrink:0">
        <i class="fa fa-exclamation-circle" style="font-size:24px;color:#f59e0b"></i>
      </div>
      <div style="flex:1">
        <h4 style="margin:0 0 6px;color:#92400e;font-weight:700">Profil Belum Lengkap</h4>
        <p style="margin:0 0 12px;font-size:13px;color:#b45309;line-height:1.5">
          Untuk mengakses Sertifikasi Kompetensi, Izin Penelitian, Peminjaman Lab, dan Surat Bebas Lab,
          Anda harus melengkapi profil terlebih dahulu. Data yang masih kosong:
          <br><strong>{{ profileCheck.missing_fields.join(', ') }}</strong>
        </p>
        <Link
          href="/profile"
          style="display:inline-block;padding:8px 16px;background:#f59e0b;color:#fff;border-radius:8px;text-decoration:none;font-size:13px;font-weight:600;cursor:pointer"
        >
          <i class="fa fa-arrow-right" style="margin-right:5px"></i>Lengkapi Profil Sekarang
        </Link>
      </div>
    </div>

    <div
      class="stats-row"
      style="display:grid;grid-template-columns:repeat(auto-fit,minmax(200px,1fr));gap:20px;margin-bottom:28px"
    >
      <div class="stat-card" style="background:#fff;border-radius:16px;padding:22px;border:1px solid #e2e8f0;display:flex;align-items:center;gap:16px">
        <div class="stat-card-icon" style="background:rgba(79,70,229,.1);color:#4f46e5;width:52px;height:52px;border-radius:14px;display:flex;align-items:center;justify-content:center;font-size:22px">
          <i class="fa fa-award"></i>
        </div>
        <div class="stat-card-body">
          <strong style="display:block;font-size:22px;font-weight:800;color:#0f172a">{{ pendingSertifikasi }}</strong>
          <span style="font-size:12px;color:#64748b;font-weight:500">Sertifikasi Menunggu</span>
        </div>
      </div>

      <div class="stat-card" style="background:#fff;border-radius:16px;padding:22px;border:1px solid #e2e8f0;display:flex;align-items:center;gap:16px">
        <div class="stat-card-icon" style="background:rgba(16,185,129,.1);color:#10b981;width:52px;height:52px;border-radius:14px;display:flex;align-items:center;justify-content:center;font-size:22px">
          <i class="fa fa-flask"></i>
        </div>
        <div class="stat-card-body">
          <strong style="display:block;font-size:22px;font-weight:800;color:#0f172a">{{ pendingIzin }}</strong>
          <span style="font-size:12px;color:#64748b;font-weight:500">Izin Menunggu</span>
        </div>
      </div>

      <div class="stat-card" style="background:#fff;border-radius:16px;padding:22px;border:1px solid #e2e8f0;display:flex;align-items:center;gap:16px">
        <div class="stat-card-icon" style="background:rgba(245,158,11,.1);color:#d97706;width:52px;height:52px;border-radius:14px;display:flex;align-items:center;justify-content:center;font-size:22px">
          <i class="fa fa-building"></i>
        </div>
        <div class="stat-card-body">
          <strong style="display:block;font-size:22px;font-weight:800;color:#0f172a">{{ pendingPeminjaman }}</strong>
          <span style="font-size:12px;color:#64748b;font-weight:500">Peminjaman Menunggu</span>
        </div>
      </div>

      <div class="stat-card" style="background:#fff;border-radius:16px;padding:22px;border:1px solid #e2e8f0;display:flex;align-items:center;gap:16px">
        <div class="stat-card-icon" style="background:rgba(239,68,68,.1);color:#ef4444;width:52px;height:52px;border-radius:14px;display:flex;align-items:center;justify-content:center;font-size:22px">
          <i class="fa fa-file-lines"></i>
        </div>
        <div class="stat-card-body">
          <strong style="display:block;font-size:22px;font-weight:800;color:#0f172a">{{ pendingSurat }}</strong>
          <span style="font-size:12px;color:#64748b;font-weight:500">Surat Bebas Menunggu</span>
        </div>
      </div>
    </div>

  </AppLayout>
</template>
