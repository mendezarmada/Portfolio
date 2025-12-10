import os
from flask import Flask, send_from_directory
from flask_cors import CORS

def create_app():
    app = Flask(__name__, static_folder='../../frontend/dist', static_url_path='/')
    CORS(app) # Enable CORS for all routes (useful for dev)

    # Configuration
    # We assume 'photos' is in the project root, so we go up two levels from app/
    # backend/app -> backend -> root
    base_dir = os.path.abspath(os.path.join(os.path.dirname(__file__), '..', '..'))
    app.config['PHOTOS_FOLDER'] = os.path.join(base_dir, 'photos')

    from .routes import main
    app.register_blueprint(main)

    # Serve static photos
    @app.route('/photos/<path:filename>')
    def serve_photo(filename):
        return send_from_directory(app.config['PHOTOS_FOLDER'], filename)

    return app
