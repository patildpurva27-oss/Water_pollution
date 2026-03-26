from flask import Flask, request, jsonify
import numpy as np

app = Flask(__name__)

@app.route("/predict", methods=["POST"])
def predict():
    data = request.json

    pH = data["pH"]
    turbidity = data["turbidity"]
    do = data["do"]
    bod = data["bod"]
    cod = data["cod"]
    nitrates = data["nitrates"]

    # 🔥 SIMPLE ML-LIKE SCORING LOGIC (deterministic)
    score = 0

    if pH < 6.5 or pH > 8.5:
        score += 20
    if turbidity > 5:
        score += 20
    if do < 6:
        score += 15
    if bod > 3:
        score += 15
    if cod > 20:
        score += 15
    if nitrates > 10:
        score += 15

    severity = min(score, 100)

    if severity < 40:
        label = "Safe"
    elif severity < 70:
        label = "Moderately Polluted"
    else:
        label = "Highly Polluted"

    return jsonify({
        "prediction": label,
        "severity": severity  # 0–100
    })

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000, debug=True)
    #app.run(debug=True)
