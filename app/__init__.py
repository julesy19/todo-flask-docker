from flask import Flask
from .models import db

def create_app():
    app = Flask(__name__)
    app.config['SQLALCHEMY_DATABASE_URI'] = "postgresql://monuser:monmotdepasse@todo-db:5432/mabase"
    app.config['SQLALCHEMY_TRACK_MODIFICATIONS'] = False

    db.init_app(app)

    # Import et enregistrement du blueprint
    from .routes import main
    app.register_blueprint(main)

    # Création des tables si elles n'existent pas
    with app.app_context():
        db.create_all()

    return app
