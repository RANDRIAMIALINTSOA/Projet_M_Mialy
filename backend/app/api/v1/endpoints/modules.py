from typing import Any, List
from fastapi import APIRouter, Depends, HTTPException
from sqlalchemy.orm import Session
from uuid import UUID

from app import models, schemas, crud
from app.api import deps

router = APIRouter()

@router.get("/", response_model=List[schemas.module.Module])
def read_modules(
    db: Session = Depends(deps.get_db),
    skip: int = 0,
    limit: int = 100,
    current_user: models.user.User = Depends(deps.get_current_user),
) -> Any:
    """
    Retrieve modules.
    """
    modules = crud.module.get_modules(db, skip=skip, limit=limit)
    return modules

@router.post("/{module_id}/progression", response_model=schemas.module.Progression)
def update_module_progression(
    *,
    db: Session = Depends(deps.get_db),
    module_id: UUID,
    progression_in: schemas.module.ProgressionUpdate,
    current_user: models.user.User = Depends(deps.get_current_user),
) -> Any:
    """
    Update module progression for the current user.
    """
    module = crud.module.get_module(db, module_id=module_id)
    if not module:
        raise HTTPException(status_code=404, detail="Module not found")
    
    progression = crud.module.update_progression(
        db, 
        user_id=current_user.id, 
        module_id=module_id, 
        status=progression_in.statut,
        score=progression_in.score_quiz
    )
    return progression
