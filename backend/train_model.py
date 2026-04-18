import pandas as pd
from sklearn.ensemble import RandomForestClassifier
from sklearn.model_selection import train_test_split
from sklearn.preprocessing import LabelEncoder
import joblib

# Load your dataset
df = pd.read_csv('dataset.csv')

# --- ADJUST THESE TO MATCH YOUR ACTUAL COLUMN NAMES ---
feature_columns = [
    'Age', 'Study_Hours_per_Day', 'Attendance_Rate',
    'Assignment_Delay_Days', 'Travel_Time_Minutes',
    'Stress_Index', 'GPA', 'Semester_GPA', 'CGPA', 'Semester',
    'Gender', 'Family_Income', 'Internet_Access',
    'Part_Time_Job', 'Scholarship', 'Parental_Education'
]
target_column = 'Dropout'  # your 0/1 column name

# Encode categorical columns
le = LabelEncoder()
for col in ['Gender', 'Family_Income', 'Parental_Education']:
    df[col] = le.fit_transform(df[col].astype(str))

# Convert booleans if needed
for col in ['Internet_Access', 'Part_Time_Job', 'Scholarship']:
    df[col] = df[col].astype(int)

X = df[feature_columns]
y = df[target_column]

X_train, X_test, y_train, y_test = train_test_split(
    X, y, test_size=0.2, random_state=42
)

model = RandomForestClassifier(n_estimators=100, random_state=42)
model.fit(X_train, y_train)

# Save the model
joblib.dump(model, 'model.pkl')
print("Model saved as model.pkl")
print(f"Accuracy: {model.score(X_test, y_test):.2f}")