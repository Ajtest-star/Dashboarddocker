from flask import Flask, jsonify, send_from_directory
import subprocess, json

app = Flask(__name__)

@app.route('/')
def home():
    return send_from_directory('.', 'index.html')

@app.route('/api/system')
def system_info():
    result = subprocess.check_output(['bash', 'sysinfo.sh'])
    return jsonify(json.loads(result))

app.run(host='0.0.0.0', port=5000)

