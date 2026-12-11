from flask import Flask, jsonify

app = Flask(__name__)


@app.route("/")
def home():
    return jsonify({
        "message": "Hello from Azure!",
        "status": "running"
    })


@app.route("/health")
def health():
    return jsonify({
        "status": "UP"
    }), 200


if __name__ == "__main__":
    app.run(port=5000)