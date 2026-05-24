import os
import json
from groq import Groq
from app.services.cache import get_cached, set_cache

client = Groq(api_key=os.getenv("GROQ_API_KEY"))


def generate_insight(data):
    cached = get_cached(data)
    if cached:
        return cached

    try:
        prompt = f"""
        You are a senior business analyst for a F&B store.

        DATA:
        {data}

        TASK:
        Analyze and return structured insights.

        OUTPUT STRICTLY IN JSON FORMAT:

        {{
          "insights": ["...", "..."],
          "problems": ["...", "..."],
          "actions": ["...", "..."]
        }}

        RULES:
        - No explanation outside JSON
        - No markdown
        - No text before/after JSON
        """

        response = client.chat.completions.create(
            model="llama-3.1-8b-instant",
            messages=[{"role": "user", "content": prompt}],
        )

        raw = response.choices[0].message.content.strip()

        # 🔥 FIX: parse JSON an toàn
        try:
            result = json.loads(raw)
        except:
            print("JSON PARSE ERROR:", raw)
            result = fallback_json()

        set_cache(data, result)

        return result

    except Exception as e:
        print("AI ERROR:", e)
        return fallback_json()


def fallback_insight():
    return {
        "insights": [
            "Doanh thu đang tập trung vào một số sản phẩm chính"
        ],
        "problems": [
            "Có dấu hiệu mất cân bằng sản phẩm"
        ],
        "actions": [
            "Tạo combo sản phẩm",
            "Tối ưu pricing"
        ]
    }