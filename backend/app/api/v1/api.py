from fastapi import APIRouter
from app.api.v1.endpoints import auth, users, modules, proofs, publications

api_router = APIRouter()
api_router.include_router(auth.router, prefix="/auth", tags=["auth"])
api_router.include_router(users.router, prefix="/users", tags=["users"])
api_router.include_router(modules.router, prefix="/modules", tags=["modules"])
api_router.include_router(proofs.router, prefix="/proofs", tags=["proofs"])
api_router.include_router(publications.router, prefix="/publications", tags=["publications"])
