from typing import Optional
from uuid import UUID
from pydantic import BaseModel, EmailStr
from datetime import datetime
from app.models.user import UserRole

class UserBase(BaseModel):
    email: Optional[EmailStr] = None
    nom: Optional[str] = None
    role: Optional[UserRole] = UserRole.SIMPLE
    est_valide: Optional[bool] = False

class UserCreate(UserBase):
    email: EmailStr
    nom: str
    password: str

class UserUpdate(UserBase):
    password: Optional[str] = None

class UserInDBBase(UserBase):
    id: Optional[UUID] = None
    date_inscription: Optional[datetime] = None

    class Config:
        from_attributes = True

class User(UserInDBBase):
    pass

class UserInDB(UserInDBBase):
    hashed_password: str
