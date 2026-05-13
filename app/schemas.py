from pydantic import BaseModel, EmailStr


class UserCreate(BaseModel):
    username: str
    email: EmailStr
    first_name: str
    surname: str


class UserResponse(BaseModel):
    id: int
    username: str
    email: str
    first_name: str
    surname: str

    model_config = {"from_attributes": True}
