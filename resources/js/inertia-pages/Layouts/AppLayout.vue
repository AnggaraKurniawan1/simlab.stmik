<script setup>
/**
 * AppLayout.vue - Inertia Version
 * Menggunakan usePage().props untuk akses data (auth, siteSetting),
 * Link dari inertiajs menggantikan RouterLink,
 * dan useForm/router untuk logout.
 */
import { ref, computed, onMounted, onUnmounted } from 'vue'
import { Link, router, usePage } from '@inertiajs/vue3'

const props = defineProps({
  title: {
    type: String,
    default: 'Dashboard'
  }
})

const page = usePage()
const auth = computed(() => page.props.auth)
const user = computed(() => auth.value.user)
const siteSetting = computed(() => page.props.siteSetting || {})
const currentPath = computed(() => page.url)

const pendingCounts = computed(() => page.props.pendingCounts || {})
const totalPending = computed(() => {
  return (pendingCounts.value.sertifikasi || 0) +
         (pendingCounts.value.peminjaman_lab || 0) +
         (pendingCounts.value.izin_penelitian || 0) +
         (pendingCounts.value.surat_bebas_lab || 0)
})

const isNotificationOpen = ref(false)

function toggleNotification() {
  isNotificationOpen.value = !isNotificationOpen.value
}

function closeNotificationDropdown(e) {
  if (!e.target.closest('.notification-wrapper')) {
    isNotificationOpen.value = false
  }
}

const isSidebarOpen = ref(false)

const isMahasiswa = computed(() => user.value?.role === 'mahasiswa')
const isDosen = computed(() => user.value?.role === 'dosen')
const isAdmin = computed(() => user.value?.role === 'admin')
const isKepalaLab = computed(() => user.value?.role === 'kepala_lab')

const isNotificationEnabled = computed(() => isAdmin.value || isKepalaLab.value || isMahasiswa.value || isDosen.value)

const getNotificationSubtitle = (count) => {
    if (isAdmin.value || isKepalaLab.value) {
        return `${count} pengajuan menunggu`
    }
    return `${count} pembaruan status`
}

const getNotificationUrl = (type) => {
    if (isAdmin.value) return `/admin/${type}`
    if (isKepalaLab.value) return `/kepala_lab/${type}`
    if (isDosen.value) return `/dosen/${type}`
    return `/mahasiswa/${type}`
}

onMounted(() => {
  if (siteSetting.value.tema_warna === 'merah') {
    document.body.classList.add('theme-merah')
  } else {
    document.body.classList.remove('theme-merah')
  }
  document.addEventListener('click', closeNotificationDropdown)
})

onUnmounted(() => {
  document.removeEventListener('click', closeNotificationDropdown)
})

function toggleSidebar() {
  isSidebarOpen.value = !isSidebarOpen.value
}

function closeSidebar() {
  isSidebarOpen.value = false
}

function handleLogout() {
  router.post('/logout')
}

// Helpers for active links
const isActive = (path) => currentPath.value.startsWith(path)
const isExactActive = (path) => currentPath.value === path

const openSidebarMenus = ref({})

const dashboardMenu = computed(() => {
  if (isMahasiswa.value) return { label: 'Dashboard', href: '/mahasiswa/dashboard', icon: 'fa-th-large' }
  if (isDosen.value) return { label: 'Dashboard', href: '/dosen/dashboard', icon: 'fa-th-large' }
  if (isAdmin.value) return { label: 'Dashboard', href: '/admin/dashboard', icon: 'fa-th-large' }
  if (isKepalaLab.value) return { label: 'Dashboard', href: '/kepala_lab/dashboard', icon: 'fa-th-large' }
  return null
})

const serviceMenus = computed(() => {
  if (isMahasiswa.value) {
    return [
      { label: 'Daftar Sertifikasi', href: '/mahasiswa/sertifikasi', icon: 'fa-certificate', excludePaths: ['/mahasiswa/sertifikasi/riwayat'] },
      { label: 'Riwayat Sertifikasi', href: '/mahasiswa/sertifikasi/riwayat', icon: 'fa-list-alt' },
      { label: 'Peminjaman Lab', href: '/mahasiswa/peminjaman-lab', icon: 'fa-door-open' },
      { label: 'Izin Penelitian', href: '/mahasiswa/izin-penelitian', icon: 'fa-flask' },
      { label: 'Surat Bebas Lab', href: '/mahasiswa/surat-bebas-lab', icon: 'fa-file-alt' }
    ]
  }

  if (isDosen.value) {
    return [
      { label: 'Peminjaman Lab', href: '/dosen/peminjaman-lab', icon: 'fa-door-open' },
      { label: 'Izin Penelitian', href: '/dosen/izin-penelitian', icon: 'fa-flask' },
      { label: 'Modul Praktikum', href: '/dosen/modul', icon: 'fa-book' }
    ]
  }

  if (isAdmin.value) {
    return [
      { label: 'Peserta Sertifikasi', href: '/admin/sertifikasi', icon: 'fa-certificate' },
      { label: 'Daftar Sertifikasi', href: '/admin/skema', icon: 'fa-list-alt' },
      { label: 'Jadwal Sertifikasi', href: '/admin/jadwal', icon: 'fa-calendar-alt' },
      { label: 'Peminjaman Lab', href: '/admin/peminjaman-lab', icon: 'fa-door-open' },
      { label: 'Izin Penelitian', href: '/admin/izin-penelitian', icon: 'fa-flask' },
      { label: 'Surat Bebas Lab', href: '/admin/surat-bebas-lab', icon: 'fa-file-alt' }
    ]
  }

  if (isKepalaLab.value) {
    return [
      { label: 'Validasi Sertifikasi', href: '/kepala_lab/sertifikasi', icon: 'fa-clipboard-check' },
      { label: 'Peminjaman Lab', href: '/kepala_lab/peminjaman-lab', icon: 'fa-door-open' },
      { label: 'Izin Penelitian', href: '/kepala_lab/izin-penelitian', icon: 'fa-flask' },
      { label: 'Surat Bebas Lab', href: '/kepala_lab/surat-bebas-lab', icon: 'fa-file-alt' }
    ]
  }

  return []
})

const companyProfileMenus = computed(() => {
  if (isAdmin.value) {
    return [
      { label: 'Profil Website', href: '/admin/site-setting', icon: 'fa-globe' },
      { label: 'Berita & Pengumuman', href: '/admin/berita', icon: 'fa-newspaper' },
      { label: 'Struktur Organisasi', href: '/kepala_lab/struktur', icon: 'fa-sitemap' }
    ]
  }

  if (isKepalaLab.value) {
    return [
      { label: 'Berita & Pengumuman', href: '/admin/berita', icon: 'fa-newspaper' },
      { label: 'Struktur Organisasi', href: '/kepala_lab/struktur', icon: 'fa-sitemap' }
    ]
  }

  return []
})

const settingProfileMenus = computed(() => {
  if (isAdmin.value) {
    return [
      { label: 'Manajemen Ruangan', href: '/admin/ruangan', icon: 'fa-door-open' },
      { label: 'Program Studi', href: '/admin/program-studi', icon: 'fa-graduation-cap' },
      { label: 'Manajemen User', href: '/admin/users', icon: 'fa-users' },
      { label: 'Profil Saya', href: '/profile', icon: 'fa-user-cog' }
    ]
  }

  return [
    { label: 'Profil Saya', href: '/profile', icon: 'fa-user-cog' }
  ]
})

const sidebarGroups = computed(() => {
  return [
    { key: 'layanan', label: 'Layanan', icon: 'fa-layer-group', items: serviceMenus.value },
    { key: 'company-profile', label: 'Company Profile', icon: 'fa-building', items: companyProfileMenus.value },
    { key: 'setting-profile', label: 'Setting Profile', icon: 'fa-user-cog', items: settingProfileMenus.value }
  ].filter(group => group.items.length > 0)
})

function isMenuItemActive(item) {
  if (item.excludePaths?.some(path => isActive(path))) return false
  if (item.exact) return isExactActive(item.href)
  return (item.activePaths || [item.href]).some(path => isActive(path))
}

function isMenuActive(items) {
  return items.some(item => isMenuItemActive(item))
}

function isMenuOpen(key, items) {
  return openSidebarMenus.value[key] ?? isMenuActive(items)
}

function toggleSidebarMenu(key, items) {
  openSidebarMenus.value = {
    ...openSidebarMenus.value,
    [key]: !isMenuOpen(key, items)
  }
}
</script>

<template>
  <div class="overlay" :class="{ show: isSidebarOpen }" @click="closeSidebar"></div>

  <!-- SIDEBAR -->
  <aside class="sidebar" :class="{ open: isSidebarOpen }">
      <div class="sidebar-brand">
          <Link href="/" class="sidebar-logo">
              <img v-if="siteSetting.logo" :src="`/storage-public/${siteSetting.logo}`" alt="Logo" style="width:40px;height:40px;border-radius:10px;object-fit:contain;background:#fff;padding:3px;flex-shrink:0">
              <div v-else class="sidebar-logo-icon">
                SL
              </div>
              <div class="sidebar-logo-text">
                  <strong>{{ siteSetting.nama_website || 'SIMLAB STMIK' }}</strong>
                  <span>{{ siteSetting.nama_kampus || 'Samarinda' }}</span>
              </div>
          </Link>
      </div>

      <nav class="sidebar-nav">
          <div class="sidebar-section">
              <div class="sidebar-section-title">Menu Utama</div>

              <Link
                v-if="dashboardMenu"
                :href="dashboardMenu.href"
                class="sidebar-link"
                :class="{ active: isMenuItemActive(dashboardMenu) }"
              >
                  <i class="fa" :class="dashboardMenu.icon"></i>
                  <span>{{ dashboardMenu.label }}</span>
              </Link>

              <div
                v-for="group in sidebarGroups"
                :key="group.key"
                class="sidebar-dropdown"
                :class="{ open: isMenuOpen(group.key, group.items), active: isMenuActive(group.items) }"
              >
                  <button
                    type="button"
                    class="sidebar-dropdown-trigger"
                    @click="toggleSidebarMenu(group.key, group.items)"
                  >
                      <span class="sidebar-dropdown-label">
                          <i class="fa" :class="group.icon"></i>
                          <span>{{ group.label }}</span>
                      </span>
                      <i class="fa fa-chevron-down sidebar-dropdown-chevron"></i>
                  </button>

                  <div v-show="isMenuOpen(group.key, group.items)" class="sidebar-submenu">
                      <Link
                        v-for="item in group.items"
                        :key="item.href"
                        :href="item.href"
                        class="sidebar-sublink"
                        :class="{ active: isMenuItemActive(item) }"
                      >
                          <i class="fa" :class="item.icon"></i>
                          <span>{{ item.label }}</span>
                      </Link>
                  </div>
              </div>
          </div>
      </nav>

      <div class="sidebar-footer">
          <div class="sidebar-user" v-if="user">
              <img v-if="user.foto_profil" :src="`/files/${user.foto_profil}`" alt="Foto" style="width:34px;height:34px;border-radius:50%;object-fit:cover;flex-shrink:0;border:2px solid rgba(255,255,255,.3)">
              <div v-else class="sidebar-avatar">{{ user.name.substring(0, 1).toUpperCase() }}</div>
              <div class="sidebar-user-info">
                  <strong>{{ user.name }}</strong>
                  <span>{{ user.role }}</span>
              </div>
          </div>
      </div>
  </aside>

  <!-- MAIN CONTENT -->
  <div class="main-wrap">
      <header class="topbar">
          <div style="display:flex;align-items:center;gap:14px">
              <button class="hamburger" @click="toggleSidebar"><i class="fa fa-bars"></i></button>
              <span class="topbar-title">{{ title }}</span>
          </div>
          <div class="topbar-right">
              <!-- NOTIFICATION -->
              <div class="notification-wrapper" v-if="isNotificationEnabled">
                  <button @click="toggleNotification" class="btn-notification">
                      <i class="fa fa-bell"></i>
                      <span class="notification-badge" v-if="totalPending > 0">{{ totalPending }}</span>
                  </button>
                  <div class="notification-dropdown" :class="{ show: isNotificationOpen }">
                      <div class="notification-header">
                          Notifikasi
                      </div>
                      <div class="notification-list" v-if="totalPending > 0">
                          <Link :href="getNotificationUrl('sertifikasi')" class="notification-item" v-if="pendingCounts.sertifikasi > 0">
                              <div class="notification-icon" style="background:#eff6ff;color:#3b82f6"><i class="fa fa-certificate"></i></div>
                              <div class="notification-text">
                                  <strong>Sertifikasi</strong>
                                  <span>{{ getNotificationSubtitle(pendingCounts.sertifikasi) }}</span>
                              </div>
                          </Link>
                          <Link :href="getNotificationUrl('peminjaman-lab')" class="notification-item" v-if="pendingCounts.peminjaman_lab > 0">
                              <div class="notification-icon" style="background:#fef3c7;color:#d97706"><i class="fa fa-door-open"></i></div>
                              <div class="notification-text">
                                  <strong>Peminjaman Lab</strong>
                                  <span>{{ getNotificationSubtitle(pendingCounts.peminjaman_lab) }}</span>
                              </div>
                          </Link>
                          <Link :href="getNotificationUrl('izin-penelitian')" class="notification-item" v-if="pendingCounts.izin_penelitian > 0">
                              <div class="notification-icon" style="background:#dcfce7;color:#16a34a"><i class="fa fa-flask"></i></div>
                              <div class="notification-text">
                                  <strong>Izin Penelitian</strong>
                                  <span>{{ getNotificationSubtitle(pendingCounts.izin_penelitian) }}</span>
                              </div>
                          </Link>
                          <Link :href="getNotificationUrl('surat-bebas-lab')" class="notification-item" v-if="pendingCounts.surat_bebas_lab > 0">
                              <div class="notification-icon" style="background:#f3e8ff;color:#9333ea"><i class="fa fa-file-alt"></i></div>
                              <div class="notification-text">
                                  <strong>Surat Bebas Lab</strong>
                                  <span>{{ getNotificationSubtitle(pendingCounts.surat_bebas_lab) }}</span>
                              </div>
                          </Link>
                      </div>
                      <div class="notification-empty" v-else>
                          Belum ada notifikasi baru
                      </div>
                  </div>
              </div>

              <button @click="handleLogout" class="topbar-btn btn-logout">
                  <i class="fa fa-sign-out-alt"></i> Keluar
              </button>
          </div>
      </header>

      <main class="content">
          <slot></slot>
      </main>
  </div>
</template>
