<script setup>
defineProps({
  photo: {
    type: Object,
    required: true
  }
})

defineEmits(['click'])
</script>

<template>
  <div class="photo-card" @click="$emit('click', photo)">
    <div class="image-container">
      <img :src="photo.url" :alt="photo.description" loading="lazy" />
    </div>
    <div class="info">
      <p class="description">{{ photo.description }}</p>
    </div>
  </div>
</template>

<style scoped>
.photo-card {
  cursor: pointer;
  border-radius: 8px;
  overflow: hidden;
  box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
  transition: transform 0.2s ease, box-shadow 0.2s ease;
  background-color: #fff;
  display: flex;
  flex-direction: column;
}

.photo-card:hover {
  transform: translateY(-5px);
  box-shadow: 0 10px 15px rgba(0, 0, 0, 0.1);
}

.image-container {
  width: 100%;
  aspect-ratio: 4/3; /* Or any preferred aspect ratio */
  overflow: hidden;
}

.image-container img {
  width: 100%;
  height: 100%;
  object-fit: cover;
  transition: transform 0.3s ease;
}

.photo-card:hover .image-container img {
  transform: scale(1.05);
}

.info {
  padding: 12px;
}

.description {
  margin: 0;
  font-size: 0.9rem;
  color: #555;
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
}
</style>
