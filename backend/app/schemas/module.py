from typing import List, Optional
from uuid import UUID
from pydantic import BaseModel
from datetime import datetime
from app.models.module import ContentType, ProgressionStatus

class ModuleBase(BaseModel):
    titre: str
    description: Optional[str] = None
    type_contenu: ContentType
    url_contenu: Optional[str] = None
    duree_estimee: Optional[int] = None

class Module(ModuleBase):
    id: UUID
    class Config:
        from_attributes = True

class ProgressionUpdate(BaseModel):
    statut: ProgressionStatus
    score_quiz: Optional[int] = None

class Progression(BaseModel):
    id: UUID
    user_id: UUID
    module_id: UUID
    statut: ProgressionStatus
    date_debut: datetime
    date_fin: Optional[datetime] = None
    score_quiz: Optional[int] = None
    class Config:
        from_attributes = True
