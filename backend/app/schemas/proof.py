from typing import Optional
from uuid import UUID
from pydantic import BaseModel
from datetime import datetime
from app.models.proof import ProofType

class ProofBase(BaseModel):
    type_preuve: ProofType
    contenu: str
    description: Optional[str] = None

class ProofCreate(ProofBase):
    pass

class Proof(ProofBase):
    id: UUID
    user_id: UUID
    date_creation: datetime
    class Config:
        from_attributes = True
