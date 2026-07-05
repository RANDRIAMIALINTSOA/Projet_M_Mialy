import enum
import uuid
from sqlalchemy import Column, String, Integer, Enum, DateTime, ForeignKey
from sqlalchemy.dialects.postgresql import UUID
from sqlalchemy.sql import func
from sqlalchemy.orm import relationship
from app.core.database import Base

class ContentType(str, enum.Enum):
    COURS = "Cours"
    VIDEO = "Vidéo"
    EXERCICE = "Exercice"
    QUIZ = "Quiz"

class ModuleEducatif(Base):
    __tablename__ = "modules_educatifs"

    id = Column(UUID(as_uuid=True), primary_key=True, default=uuid.uuid4)
    titre = Column(String, nullable=False)
    description = Column(String)
    type_contenu = Column(Enum(ContentType))
    url_contenu = Column(String)
    duree_estimee = Column(Integer)  # in minutes

    progressions = relationship("ProgressionUtilisateur", back_populates="module")

class ProgressionStatus(str, enum.Enum):
    NON_COMMENCE = "NonCommencé"
    EN_COURS = "EnCours"
    TERMINE = "Terminé"

class ProgressionUtilisateur(Base):
    __tablename__ = "progressions_utilisateurs"

    id = Column(UUID(as_uuid=True), primary_key=True, default=uuid.uuid4)
    user_id = Column(UUID(as_uuid=True), ForeignKey("users.id"))
    module_id = Column(UUID(as_uuid=True), ForeignKey("modules_educatifs.id"))
    statut = Column(Enum(ProgressionStatus), default=ProgressionStatus.NON_COMMENCE)
    date_debut = Column(DateTime(timezone=True), server_default=func.now())
    date_fin = Column(DateTime(timezone=True))
    score_quiz = Column(Integer)

    user = relationship("User", back_populates="progressions")
    module = relationship("ModuleEducatif", back_populates="progressions")
