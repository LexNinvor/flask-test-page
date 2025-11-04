from flask import Flask, render_template
from datetime import datetime

app = Flask(__name__)

@app.route('/')
def index():
    current_date = datetime.now().strftime('%d.%m.%Y')
    server_time = datetime.now().strftime('%d.%m.%Y %H:%M:%S')
    
    return render_template(
        'index.html', 
        current_date=current_date,
        server_time=server_time
    )