import pandas as pd

df = pd.read_csv("student_dropout_dataset.csv")
data = df.to_dict(orient="records")

print(data[:2])  # check format