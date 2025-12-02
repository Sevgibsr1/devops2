"""
DevOps Projesi - Basit Web Uygulaması
Bu uygulama bir counter ve health check endpoint'i içerir
"""
from flask import Flask, jsonify, render_template_string
import os
import time
from datetime import datetime

app = Flask(__name__)

# Basit bir counter (gerçek uygulamada database kullanılır)
counter = 0

HTML_TEMPLATE = """
<!DOCTYPE html>
<html>
<head>
    <title>DevOps Projesi - Web Uygulaması</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            max-width: 800px;
            margin: 50px auto;
            padding: 20px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }
        .container {
            background: rgba(255, 255, 255, 0.1);
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 8px 32px 0 rgba(31, 38, 135, 0.37);
        }
        h1 { text-align: center; }
        .info {
            background: rgba(255, 255, 255, 0.2);
            padding: 15px;
            border-radius: 10px;
            margin: 20px 0;
        }
        button {
            background: #4CAF50;
            color: white;
            padding: 12px 24px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 16px;
            margin: 10px 5px;
        }
        button:hover { background: #45a049; }
        .counter { font-size: 48px; text-align: center; margin: 20px 0; }
    </style>
</head>
<body>
    <div class="container">
        <h1>🚀 DevOps Projesi</h1>
        <div class="info">
            <p><strong>Uygulama Adı:</strong> DevOps Training App</p>
            <p><strong>Versiyon:</strong> 1.0.0</p>
            <p><strong>Zaman:</strong> {{ current_time }}</p>
            <p><strong>Hostname:</strong> {{ hostname }}</p>
        </div>
        <div class="counter" id="counter">{{ counter }}</div>
        <div style="text-align: center;">
            <button onclick="incrementCounter()">Artır (+)</button>
            <button onclick="resetCounter()">Sıfırla</button>
        </div>
        <div class="info">
            <h3>📊 Endpoint'ler:</h3>
            <ul>
                <li><a href="/" style="color: #fff;">/ - Ana Sayfa</a></li>
                <li><a href="/health" style="color: #fff;">/health - Health Check</a></li>
                <li><a href="/api/counter" style="color: #fff;">/api/counter - Counter API</a></li>
                <li><a href="/api/info" style="color: #fff;">/api/info - Uygulama Bilgisi</a></li>
            </ul>
        </div>
    </div>
    <script>
        function incrementCounter() {
            fetch('/api/increment', {method: 'POST'})
                .then(() => location.reload());
        }
        function resetCounter() {
            fetch('/api/reset', {method: 'POST'})
                .then(() => location.reload());
        }
    </script>
</body>
</html>
"""

@app.route('/')
def index():
    """Ana sayfa"""
    return render_template_string(
        HTML_TEMPLATE,
        counter=counter,
        current_time=datetime.now().strftime('%Y-%m-%d %H:%M:%S'),
        hostname=os.getenv('HOSTNAME', 'localhost')
    )

@app.route('/health')
def health():
    """Health check endpoint - Kubernetes ve monitoring için"""
    return jsonify({
        'status': 'healthy',
        'timestamp': datetime.now().isoformat(),
        'uptime': time.time(),
        'version': '1.0.0'
    }), 200

@app.route('/api/counter')
def get_counter():
    """Counter değerini döndür"""
    return jsonify({'counter': counter}), 200

@app.route('/api/increment', methods=['POST'])
def increment():
    """Counter'ı artır"""
    global counter
    counter += 1
    return jsonify({'counter': counter, 'message': 'Counter artırıldı'}), 200

@app.route('/api/reset', methods=['POST'])
def reset():
    """Counter'ı sıfırla"""
    global counter
    counter = 0
    return jsonify({'counter': counter, 'message': 'Counter sıfırlandı'}), 200

@app.route('/api/info')
def info():
    """Uygulama bilgileri"""
    return jsonify({
        'app_name': 'DevOps Training App',
        'version': '1.0.0',
        'environment': os.getenv('ENVIRONMENT', 'development'),
        'hostname': os.getenv('HOSTNAME', 'localhost'),
        'python_version': os.sys.version
    }), 200

if __name__ == '__main__':
    port = int(os.getenv('PORT', 5000))
    app.run(host='0.0.0.0', port=port, debug=True)

