from typing import Any, List
from fastapi import APIRouter, Depends, HTTPException
from sqlalchemy.orm import Session
from uuid import UUID

from app import models, schemas, crud
from app.api import deps
from app.models.publication import AnalysisStatus

router = APIRouter()

@router.get("/", response_model=List[schemas.publication.Publication])
def read_publications(
    db: Session = Depends(deps.get_db),
    skip: int = 0,
    limit: int = 100,
    current_user: models.user.User = Depends(deps.get_current_user),
) -> Any:
    """
    Retrieve current user's publications.
    """
    return crud.publication.get_user_publications(db, user_id=current_user.id, skip=skip, limit=limit)

@router.post("/", response_model=schemas.publication.Publication)
def create_publication(
    *,
    db: Session = Depends(deps.get_db),
    pub_in: schemas.publication.PublicationCreate,
    current_user: models.user.User = Depends(deps.get_current_user),
) -> Any:
    """
    Create new publication.
    """
    return crud.publication.create_publication(db, user_id=current_user.id, texte=pub_in.texte, url_image=pub_in.url_image)

@router.post("/{pub_id}/analyze-mock", response_model=schemas.publication.Publication)
def analyze_publication_mock(
    *,
    db: Session = Depends(deps.get_db),
    pub_id: UUID,
    current_user: models.user.User = Depends(deps.get_current_user),
) -> Any:
    """
    Mock AI analysis for now.
    """
    # In the future, this will call the CAMEMBERT model
    return crud.publication.update_publication_status(db, pub_id=pub_id, status=AnalysisStatus.CONFORME, suggestions="L'IA a validé votre contenu.")
