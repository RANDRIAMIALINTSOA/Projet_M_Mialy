from sqlalchemy.orm import Session
from app.models.proof import PreuveNumerique, ProofType
from uuid import UUID

def get_user_proofs(db: Session, user_id: UUID, skip: int = 0, limit: int = 100):
    return db.query(PreuveNumerique).filter(PreuveNumerique.user_id == user_id).offset(skip).limit(limit).all()

def create_proof(db: Session, user_id: UUID, type_preuve: ProofType, contenu: str, description: str):
    db_obj = PreuveNumerique(
        user_id=user_id,
        type_preuve=type_preuve,
        contenu=contenu,
        description=description
    )
    db.add(db_obj)
    db.commit()
    db.refresh(db_obj)
    return db_obj

def delete_proof(db: Session, proof_id: UUID, user_id: UUID):
    db_obj = db.query(PreuveNumerique).filter(PreuveNumerique.id == proof_id, PreuveNumerique.user_id == user_id).first()
    if db_obj:
        db.delete(db_obj)
        db.commit()
    return db_obj
