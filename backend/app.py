from flask import Flask, request, jsonify
from flask_cors import CORS
import joblib, shap, numpy as np, pandas as pd

app = Flask(__name__)
CORS(app)

# Load saved artifacts
xgb_model        = joblib.load('xgb_model.pkl')
scaler           = joblib.load('scaler.pkl')
feature_columns  = joblib.load('feature_columns.pkl')  # X_encoded.columns

# SHAP explainer — matches your explainer_fixed setup
explainer = shap.Explainer(xgb_model, feature_names=feature_columns)

@app.route('/predict', methods=['POST'])
def predict():
    try:
        data = request.get_json()

        # --- Step 1: Build raw DataFrame matching your original columns ---
        raw = pd.DataFrame([{
            'Age':                   data['Age'],
            'Gender':                data['Gender'],              # 'Male'/'Female'
            'Family_Income':         data['Family_Income'],       # numeric (median-filled)
            'Internet_Access':       data['Internet_Access'],     # 'Yes'/'No' or bool
            'Study_Hours_per_Day':   data['Study_Hours_per_Day'],
            'Attendance_Rate':       data['Attendance_Rate'],
            'Assignment_Delay_Days': data['Assignment_Delay_Days'],
            'Travel_Time_Minutes':   data['Travel_Time_Minutes'],
            'Part_Time_Job':         data['Part_Time_Job'],       # 'Yes'/'No' or bool
            'Scholarship':           data['Scholarship'],         # 'Yes'/'No' or bool
            'Stress_Index':          data['Stress_Index'],
            'GPA':                   data['GPA'],
            'Semester_GPA':          data['Semester_GPA'],
            'CGPA':                  data['CGPA'],
            'Semester':              data['Semester'],
            'Department':            data['Department'],
            'Parental_Education':    data['Parental_Education'],
        }])

        # --- Step 2: LabelEncode object columns (same as your code) ---
        from sklearn.preprocessing import LabelEncoder
        for col in raw.select_dtypes(include=['object']).columns:
            le = LabelEncoder()
            raw[col] = le.fit_transform(raw[col].astype(str))

        # --- Step 3: get_dummies to match X_encoded columns ---
        raw_encoded = pd.get_dummies(raw, drop_first=True)

        # Align columns to exactly match training feature_columns
        raw_encoded = raw_encoded.reindex(columns=feature_columns, fill_value=0)

        # --- Step 4: Scale using saved scaler ---
        raw_scaled = scaler.transform(raw_encoded)

        # --- Step 5: Predict ---
        prob  = xgb_model.predict_proba(raw_scaled)[0][1]
        score = int(prob * 100)
        status = 'Dropout Possibility - YES' if prob >= 0.70 else 'Dropout Possibility - NO'
        # --- Step 6: SHAP explanation ---
        shap_vals = explainer(raw_scaled)
        sv = shap_vals.values[0]  # SHAP values for this sample

        # Top 3 factors sorted by absolute impact
        pairs = sorted(zip(feature_columns, sv), key=lambda x: abs(x[1]), reverse=True)[:3]

        reasons = []
        for feat, val in pairs:
            direction = 'increases' if val > 0 else 'reduces'
            clean     = feat.replace('_', ' ')
            reasons.append(f"{clean} {direction} dropout risk")

        return jsonify({
            'score':   score,
            'status':  status,
            'reasons': reasons
        })

    except Exception as e:
        return jsonify({'error': str(e)}), 400

@app.route('/health', methods=['GET'])
def health():
    return jsonify({'status': 'running'})

if __name__ == '__main__':
    app.run(debug=True, port=5000)