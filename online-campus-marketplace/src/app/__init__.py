"""Online Campus Marketplace - Flask application factory."""
import os
from flask import Flask


def create_app():
    app = Flask(__name__)
    app.config["SECRET_KEY"] = os.getenv("SECRET_KEY", "dev-only")
    app.config["UPLOAD_FOLDER"] = os.path.join(app.root_path, "static", "uploads")
    app.config["MAX_CONTENT_LENGTH"] = 2 * 1024 * 1024  # 2 MB photo limit

    from .routes import auth, listings, search, reviews, admin, main
    for module in (main, auth, listings, search, reviews, admin):
        app.register_blueprint(module.bp)

    return app
