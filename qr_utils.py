# qr_utils.py
import secrets
import datetime
from qrcode import make as qrcode_make
from io import BytesIO

def create_token_string(length=24):
    return secrets.token_urlsafe(length)

def create_qr_image_bytes(payload_text):
    img = qrcode_make(payload_text)
    buf = BytesIO()
    img.save(buf, format='PNG')
    buf.seek(0)
    return buf.read()
