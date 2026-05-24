import hashlib
import json

cache = {}

def get_cache_key(data):
    return hashlib.md5(json.dumps(data, sort_keys=True).encode()).hexdigest()

def get_cached(data):
    key = get_cache_key(data)
    return cache.get(key)

def set_cache(data, value):
    key = get_cache_key(data)
    cache[key] = value