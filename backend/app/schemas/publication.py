from typing import Optional
from uuid import UUID
from pydantic import BaseModel
from datetime import datetime
from app.models.publication import AnalysisStatus

class PublicationBase(BaseModel):
    texte: str
    url_image: Optional[str] = None

class PublicationCreate(PublicationBase):
    pass

class Publication(PublicationBase):
    id: UUID
    user_id: UUID
    date_creation: datetime
    statut_analyse: AnalysisStatus
    suggestions_correction: Optional[str] = None
    date_publication_facebook: Optional[datetime] = None
    class Config:
        from_attributes = True
