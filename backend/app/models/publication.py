import enum
import uuid
from sqlalchemy import Column, String, Enum, DateTime, ForeignKey
from sqlalchemy.dialects.postgresql import UUID
from sqlalchemy.sql import func
from sqlalchemy.orm import relationship
from app.core.database import Base

class AnalysisStatus(str, enum.Enum):
    EN_ATTENTE = "EnAttente"
    CONFORME = "Conforme"
    AVERTISSEMENT = "Avertissement"
    REFUS = "Refus"

class Publication(Base):
    __tablename__ = "publications"

    id = Column(UUID(as_uuid=True), primary_key=True, default=uuid.uuid4)
    user_id = Column(UUID(as_uuid=True), ForeignKey("users.id"))
    texte = Column(String, nullable=False)
    url_image = Column(String)
    date_creation = Column(DateTime(timezone=True), server_default=func.now())
    statut_analyse = Column(Enum(AnalysisStatus), default=AnalysisStatus.EN_ATTENTE)
    suggestions_correction = Column(String)
    date_publication_facebook = Column(DateTime(timezone=True))

    author = relationship("User", back_populates="publications")
