"""AES-256-GCM encryption for the command/result channel."""
import os
import json
import base64
from cryptography.hazmat.primitives.ciphers.aead import AESGCM


def generate_key():
    return base64.b64encode(os.urandom(32)).decode()


class Crypto:
    def __init__(self, key_b64: str):
        self._aes = AESGCM(base64.b64decode(key_b64))

    def encrypt(self, obj: dict) -> str:
        data = json.dumps(obj, separators=(",", ":")).encode()
        nonce = os.urandom(12)
        ct = self._aes.encrypt(nonce, data, None)
        return base64.b64encode(nonce + ct).decode()

    def decrypt(self, token: str) -> dict:
        raw = base64.b64decode(token)
        nonce, ct = raw[:12], raw[12:]
        data = self._aes.decrypt(nonce, ct, None)
        return json.loads(data)
