from sqlalchemy.orm import Session
from app.models.publication import Publication, AnalysisStatus
from uuid import UUID

def get_user_publications(db: Session, user_id: UUID, skip: int = 0, limit: int = 100):
    return db.query(Publication).filter(Publication.user_id == user_id).offset(skip).limit(limit).all()

def create_publication(db: Session, user_id: UUID, texte: str, url_image: str = None):
    db_obj = Publication(
        user_id=user_id,
        texte=texte,
        url_image=url_image,
        statut_analyse=AnalysisStatus.EN_ATTENTE
    )
    db.add(db_obj)
    db.commit()
    db.refresh(db_obj)
    return db_obj

def update_publication_status(db: Session, pub_id: UUID, status: AnalysisStatus, suggestions: str = None):
    pub = db.query(Publication).filter(Publication.id == pub_id).first()
    if pub:
        pub.statut_analyse = status
        pub.suggestions_correction = suggestions
        db.commit()
        db.refresh(pub)
    return pub
