import os
from groq import Groq


client = Groq(api_key=os.getenv("GROQ_API_KEY"))

def generate_ai_insight(data):
    try:
        prompt = f"""
You are a senior business analyst.

DATA:
{data}

TASK:
- Give 3-5 sharp insights
- Give 2 business recommendations
- Be concise, strategic, CEO-level
"""

        response = client.chat.completions.create(
            model="llama-3.1-8b-instant",
            messages=[{"role": "user", "content": prompt}],
            temperature=0.3,
        )

        return response.choices[0].message.content

    except Exception as e:
        return f"AI error: {str(e)}"