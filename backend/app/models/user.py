import enum
import uuid
from sqlalchemy import Column, String, Boolean, Enum, DateTime, ForeignKey
from sqlalchemy.dialects.postgresql import UUID
from sqlalchemy.sql import func
from sqlalchemy.orm import relationship
from app.core.database import Base

class UserRole(str, enum.Enum):
    SIMPLE = "Simple"
    VALIDATED = "Validé"
    ADMIN = "Admin"
    MODERATOR = "Modérateur"

class User(Base):
    __tablename__ = "users"

    id = Column(UUID(as_uuid=True), primary_key=True, default=uuid.uuid4)
    nom = Column(String, index=True)
    email = Column(String, unique=True, index=True, nullable=False)
    hashed_password = Column(String, nullable=False)
    role = Column(Enum(UserRole), default=UserRole.SIMPLE)
    date_inscription = Column(DateTime(timezone=True), server_default=func.now())
    est_valide = Column(Boolean, default=False)

    # Relationships
    publications = relationship("Publication", back_populates="author")
    proofs = relationship("PreuveNumerique", back_populates="owner")
    progressions = relationship("ProgressionUtilisateur", back_populates="user")
    notifications = relationship("Notification", back_populates="recipient")
