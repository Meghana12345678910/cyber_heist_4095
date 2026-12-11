from pathlib import Path

from fastapi.responses import FileResponse
from fastapi.staticfiles import StaticFiles

from database import SessionLocal
from main import app
from seed import init_db, seed

# Prepare the database without adding development accounts.
init_db()
with SessionLocal() as session:
    seed(session, demo=False)

web = Path("/app/web")

# Replace the API's informational home page with the game.
app.router.routes[:] = [
    route for route in app.router.routes
    if getattr(route, "path", None) != "/"
]


@app.get("/", include_in_schema=False)
def home():
    return FileResponse(web / "index.html")


app.mount("/", StaticFiles(directory=web), name="web")
