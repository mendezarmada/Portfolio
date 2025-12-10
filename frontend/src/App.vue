<script setup>
import { ref, onMounted, onUnmounted, computed } from 'vue'
import axios from 'axios'
import PhotoCard from './components/PhotoCard.vue'
import PhotoModal from './components/PhotoModal.vue'

const photos = ref([])
const selectedPhoto = ref(null)
const loading = ref(true)
const error = ref(null)

// Determine API base URL based on environment
// In development, we might point to localhost:5000 explicitly if not proxying
// In production (served by Flask), it's relative
const API_BASE_URL = import.meta.env.DEV ? 'http://localhost:5000' : ''

const fetchPhotos = async (isBackground = false) => {
  try {
    if (!isBackground) loading.value = true
    const response = await axios.get(`${API_BASE_URL}/api/photos`)
    // Prepend API_BASE_URL to photo URLs if they are relative and we are in dev mode
    // However, if we configure Flask to serve static files correctly or use a proxy, this might vary.
    // For simplicity here:
    photos.value = response.data.map(photo => ({
      ...photo,
      url: `${API_BASE_URL}${photo.url}`
    }))
  } catch (err) {
    console.error('Error fetching photos:', err)
    error.value = 'Failed to load photos. Please try again later.'
  } finally {
    loading.value = false
  }
}

const openModal = (photo) => {
  selectedPhoto.value = photo
}

const closeModal = () => {
  selectedPhoto.value = null
}

let pollingInterval

onMounted(() => {
  fetchPhotos()
  // Poll for new photos every 5 seconds
  pollingInterval = setInterval(() => fetchPhotos(true), 5000)
})

onUnmounted(() => {
  if (pollingInterval) clearInterval(pollingInterval)
})
</script>

<template>
  <header>
    <div class="container">
      <h1>My Portfolio</h1>
    </div>
  </header>

  <main class="container">
    <div v-if="loading" class="loading">Loading photos...</div>
    <div v-else-if="error" class="error">{{ error }}</div>
    
    <div v-else class="gallery-grid">
      <PhotoCard 
        v-for="photo in photos" 
        :key="photo.filename" 
        :photo="photo" 
        @click="openModal"
      />
    </div>
  </main>

  <Transition name="fade">
    <PhotoModal 
      v-if="selectedPhoto" 
      :photo="selectedPhoto" 
      @close="closeModal" 
    />
  </Transition>
</template>

<style scoped>
.container {
  max-width: 1200px;
  margin: 0 auto;
  padding: 0 20px;
}

header {
  padding: 40px 0;
  text-align: center;
}

h1 {
  font-size: 2.5rem;
  font-weight: 700;
  color: var(--primary-color);
  margin: 0;
}

.gallery-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
  gap: 24px;
  padding-bottom: 40px;
}

/* Responsive adjustments */
@media (max-width: 600px) {
  .gallery-grid {
    grid-template-columns: 1fr; /* Single column on mobile */
  }
}

.loading, .error {
  text-align: center;
  padding: 40px;
  font-size: 1.2rem;
}

.error {
  color: #e74c3c;
}

.fade-enter-active,
.fade-leave-active {
  transition: opacity 0.3s ease;
}

.fade-enter-from,
.fade-leave-to {
  opacity: 0;
}
</style>
