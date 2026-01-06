from pathlib import Path
from dotenv import load_dotenv
import os
import psycopg2

# Load .env file from project root
env_path = Path(__file__).parent.parent / ".env"
load_dotenv(env_path)

# Load from environment or use defaults
DB_HOST = os.getenv("DB_HOST", "localhost")
DB_PORT = os.getenv("DB_PORT", "5434")
DB_USER = os.getenv("DB_USER", "postgres")
DB_PASSWORD = os.getenv("POSTGRES_PASSWORD")
DB_NAME = os.getenv("DB_NAME", "railway")

print(f"Connecting to PostgreSQL at {DB_HOST}:{DB_PORT}...")
print(f"Database: {DB_NAME}, User: {DB_USER}")

# Connect
conn = psycopg2.connect(
    host=DB_HOST,
    port=DB_PORT,
    user=DB_USER,
    password=DB_PASSWORD,
    database=DB_NAME
)

# Test query
cursor = conn.cursor()
cursor.execute("SELECT version();")
version = cursor.fetchone()[0]

print(f"✅ Connection successful!")
print(f"PostgreSQL version: {version}")

# Close
cursor.close()
conn.close()
1