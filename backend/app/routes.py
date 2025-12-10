from flask import Blueprint, jsonify, current_app
from .utils import scan_photos

main = Blueprint('main', __name__)

@main.route('/api/photos')
def get_photos():
    photos_dir = current_app.config['PHOTOS_FOLDER']
    photos = scan_photos(photos_dir)
    return jsonify(photos)

@main.route('/')
def index():
    # In production, this will serve the Vue app's index.html
    # For now, or if the file doesn't exist, we return a simple message
    return current_app.send_static_file('index.html')
