import pandas as pd
from sqlalchemy import create_engine

engine = create_engine(
    'mysql+mysqlconnector://root:All@hisgr8_BIA@localhost/itsm'
)

query = "SELECT * FROM incident"

incident_df = pd.read_sql(query, engine)

print(incident_df.head())