from pydantic import BaseModel


class NewFeatureResponse(BaseModel):
    message: str
