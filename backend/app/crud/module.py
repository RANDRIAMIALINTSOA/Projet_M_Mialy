from sqlalchemy.orm import Session
from app.models.module import ModuleEducatif, ProgressionUtilisateur, ProgressionStatus
from uuid import UUID

def get_modules(db: Session, skip: int = 0, limit: int = 100):
    return db.query(ModuleEducatif).offset(skip).limit(limit).all()

def get_module(db: Session, module_id: UUID):
    return db.query(ModuleEducatif).filter(ModuleEducatif.id == module_id).first()

def get_user_progression(db: Session, user_id: UUID, module_id: UUID):
    return db.query(ProgressionUtilisateur).filter(
        ProgressionUtilisateur.user_id == user_id,
        ProgressionUtilisateur.module_id == module_id
    ).first()

def update_progression(db: Session, user_id: UUID, module_id: UUID, status: ProgressionStatus, score: int = None):
    prog = get_user_progression(db, user_id, module_id)
    if not prog:
        prog = ProgressionUtilisateur(user_id=user_id, module_id=module_id, statut=status, score_quiz=score)
        db.add(prog)
    else:
        prog.statut = status
        if score is not None:
            prog.score_quiz = score
    db.commit()
    db.refresh(prog)
    return prog
