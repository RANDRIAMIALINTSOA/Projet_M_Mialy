from typing import Any, List
from fastapi import APIRouter, Depends, HTTPException
from sqlalchemy.orm import Session
from uuid import UUID

from app import models, schemas, crud
from app.api import deps

router = APIRouter()

@router.get("/", response_model=List[schemas.proof.Proof])
def read_proofs(
    db: Session = Depends(deps.get_db),
    skip: int = 0,
    limit: int = 100,
    current_user: models.user.User = Depends(deps.get_current_user),
) -> Any:
    """
    Retrieve current user's proofs.
    """
    proofs = crud.proof.get_user_proofs(db, user_id=current_user.id, skip=skip, limit=limit)
    return proofs

@router.post("/", response_model=schemas.proof.Proof)
def create_proof(
    *,
    db: Session = Depends(deps.get_db),
    proof_in: schemas.proof.ProofCreate,
    current_user: models.user.User = Depends(deps.get_current_user),
) -> Any:
    """
    Create new proof in the vault.
    """
    proof = crud.proof.create_proof(
        db, 
        user_id=current_user.id,
        type_preuve=proof_in.type_preuve,
        contenu=proof_in.contenu,
        description=proof_in.description
    )
    return proof

@router.delete("/{proof_id}", response_model=schemas.proof.Proof)
def delete_proof(
    *,
    db: Session = Depends(deps.get_db),
    proof_id: UUID,
    current_user: models.user.User = Depends(deps.get_current_user),
) -> Any:
    """
    Delete a proof.
    """
    proof = crud.proof.delete_proof(db, proof_id=proof_id, user_id=current_user.id)
    if not proof:
        raise HTTPException(status_code=404, detail="Proof not found or not owned by user")
    return proof
