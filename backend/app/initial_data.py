from sqlalchemy.orm import Session
from app.core.database import SessionLocal, engine, Base
from app.models.user import User, UserRole
from app.core.security import get_password_hash
from app import models  # Ensure all models are loaded for create_all

def init_db():
    # Create tables
    Base.metadata.create_all(bind=engine)
    
    db = SessionLocal()
    try:
        # Create Admin
        admin = db.query(User).filter(User.email == "admin@socialwise.com").first()
        if not admin:
            admin = User(
                nom="Admin Master",
                email="admin@socialwise.com",
                hashed_password=get_password_hash("admin123"),
                role=UserRole.ADMIN,
                est_valide=True
            )
            db.add(admin)
        
        # Create Standard User
        user = db.query(User).filter(User.email == "user@socialwise.com").first()
        if not user:
            user = User(
                nom="Utilisateur Standard",
                email="user@socialwise.com",
                hashed_password=get_password_hash("user123"),
                role=UserRole.SIMPLE,
                est_valide=False
            )
            db.add(user)
            
        # Create Validated User
        valide = db.query(User).filter(User.email == "valide@socialwise.com").first()
        if not valide:
            valide = User(
                nom="Utilisateur Validé",
                email="valide@socialwise.com",
                hashed_password=get_password_hash("valide123"),
                role=UserRole.VALIDATED,
                est_valide=True
            )
            db.add(valide)
            
        # Create Dummy Modules
        modules_data = [
            ("Cyber-harcèlement", "Apprenez à identifier et réagir face au harcèlement.", models.module.ContentType.COURS),
            ("Protection des données", "Comment sécuriser sa vie privée en ligne.", models.module.ContentType.VIDEO),
            ("Sécurité des comptes", "Mots de passe et double authentification.", models.module.ContentType.QUIZ),
            ("Réseaux Sociaux & Lois", "Comprendre les conséquences juridiques.", models.module.ContentType.COURS),
        ]
        
        for titre, desc, mtype in modules_data:
            mod = db.query(models.module.ModuleEducatif).filter(models.module.ModuleEducatif.titre == titre).first()
            if not mod:
                mod = models.module.ModuleEducatif(
                    titre=titre,
                    description=desc,
                    type_contenu=mtype,
                    duree_estimee=15
                )
                db.add(mod)
            
        db.commit()
        print("Initial data created successfully")
    except Exception as e:
        print(f"Error initializing database: {e}")
        db.rollback()
    finally:
        db.close()

if __name__ == "__main__":
    init_db()
