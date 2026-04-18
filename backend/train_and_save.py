import pandas as pd
import numpy as np
import joblib

from sklearn.model_selection import train_test_split
from sklearn.preprocessing import LabelEncoder, StandardScaler
from xgboost import XGBClassifier
from imblearn.over_sampling import SMOTE

# ─────────────────────────────────────────────
# 1. Load dataset
# ─────────────────────────────────────────────
df = pd.read_csv('student_dropout_dataset_v3.csv')
print("Dataset loaded:", df.shape)

# ─────────────────────────────────────────────
# 2. Handle missing values (SAFE METHOD)
# ─────────────────────────────────────────────
df['Family_Income'] = df['Family_Income'].fillna(df['Family_Income'].median())
df['Study_Hours_per_Day'] = df['Study_Hours_per_Day'].fillna(df['Study_Hours_per_Day'].median())
df['Stress_Index'] = df['Stress_Index'].fillna(df['Stress_Index'].median())
df['Parental_Education'] = df['Parental_Education'].fillna(df['Parental_Education'].mode()[0])

# FINAL SAFETY CHECK (VERY IMPORTANT)
df = df.dropna()

print("Missing values after cleaning:\n", df.isnull().sum())

# ─────────────────────────────────────────────
# 3. Encode categorical variables
# ─────────────────────────────────────────────
target_column = 'Dropout'

label_encoders = {}

for col in df.select_dtypes(include=['object']).columns:
    if col != target_column:
        le = LabelEncoder()
        df[col] = le.fit_transform(df[col])
        label_encoders[col] = le

# ─────────────────────────────────────────────
# 4. Split features & target
# ─────────────────────────────────────────────
X = df.drop(columns=[target_column])
y = df[target_column]

# ─────────────────────────────────────────────
# 5. SMOTE (balancing dataset)
# ─────────────────────────────────────────────
smote = SMOTE(random_state=42)
X_resampled, y_resampled = smote.fit_resample(X, y)

print("After SMOTE:", X_resampled.shape)

# ─────────────────────────────────────────────
# 6. Train-test split
# ─────────────────────────────────────────────
X_train, X_test, y_train, y_test = train_test_split(
    X_resampled,
    y_resampled,
    test_size=0.2,
    random_state=42
)

# ─────────────────────────────────────────────
# 7. Feature scaling
# ─────────────────────────────────────────────
scaler = StandardScaler()

X_train_scaled = scaler.fit_transform(X_train)
X_test_scaled = scaler.transform(X_test)

# ─────────────────────────────────────────────
# 8. Train XGBoost model
# ─────────────────────────────────────────────
model = XGBClassifier(
    random_state=42,
    eval_metric='logloss'
)

model.fit(X_train_scaled, y_train)

accuracy = model.score(X_test_scaled, y_test)
print(f"XGBoost Accuracy: {accuracy:.4f}")

# ─────────────────────────────────────────────
# 9. Save model + scaler + features
# ─────────────────────────────────────────────
joblib.dump(model, 'xgb_model.pkl')
joblib.dump(scaler, 'scaler.pkl')
joblib.dump(X.columns.tolist(), 'feature_columns.pkl')

print("\n✅ Saved successfully:")
print(" - xgb_model.pkl")
print(" - scaler.pkl")
print(" - feature_columns.pkl")

print("\nFeatures used:")
print(X.columns.tolist())