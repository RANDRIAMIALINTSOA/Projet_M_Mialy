import enum
import uuid
from sqlalchemy import Column, String, Enum, DateTime, ForeignKey, Boolean
from sqlalchemy.dialects.postgresql import UUID
from sqlalchemy.sql import func
from sqlalchemy.orm import relationship
from app.core.database import Base

class ProofType(str, enum.Enum):
    CAPTURE = "Capture"
    MESSAGE = "Message"
    LIEN = "Lien"

class PreuveNumerique(Base):
    __tablename__ = "preuves_numeriques"

    id = Column(UUID(as_uuid=True), primary_key=True, default=uuid.uuid4)
    user_id = Column(UUID(as_uuid=True), ForeignKey("users.id"))
    type_preuve = Column(Enum(ProofType))
    contenu = Column(String, nullable=False)
    description = Column(String)
    date_creation = Column(DateTime(timezone=True), server_default=func.now())

    owner = relationship("User", back_populates="proofs")

class NotificationType(str, enum.Enum):
    CONSEIL = "Conseil"
    RAPPEL = "Rappel"
    ALERTE = "Alerte"

class Notification(Base):
    __tablename__ = "notifications"

    id = Column(UUID(as_uuid=True), primary_key=True, default=uuid.uuid4)
    user_id = Column(UUID(as_uuid=True), ForeignKey("users.id"))
    type_notification = Column(Enum(NotificationType))
    message = Column(String, nullable=False)
    date_envoi = Column(DateTime(timezone=True), server_default=func.now())
    est_lue = Column(Boolean, default=False)

    recipient = relationship("User", back_populates="notifications")
