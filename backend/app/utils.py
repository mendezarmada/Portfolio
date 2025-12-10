import os

IMAGE_EXTENSIONS = {'.jpg', '.jpeg', '.png', '.gif', '.webp'}

def scan_photos(directory):
    """
    Scans the given directory for image files.
    Returns a list of dictionaries containing image metadata.
    """
    photos = []
    if not os.path.exists(directory):
        return photos

    for filename in os.listdir(directory):
        if any(filename.lower().endswith(ext) for ext in IMAGE_EXTENSIONS):
            # In a real app, we might read metadata or create thumbnails here.
            # For now, we just return the filename and a constructed URL path.
            photos.append({
                'filename': filename,
                'url': f'/photos/{filename}',
                'description': f'Description for {filename}' # Placeholder
            })
    
    return photos
