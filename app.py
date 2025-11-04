from flask import Flask, render_template
from datetime import datetime

app = Flask(__name__)

@app.route('/')
def index():
    current_date = datetime.now().strftime('%d.%m.%Y')
    
    return render_template(
        'index.html', 
        current_date=current_date,
    )