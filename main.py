import os
import logging
import asyncio
import requests

from dotenv import load_dotenv
from telegram import Update
from telegram.ext import (
    Application,
    CommandHandler,
    MessageHandler,
    ContextTypes,
    filters
)

load_dotenv(override=True)

TOKEN = os.getenv("TELEGRAM_BOT_TOKEN")
GEMINI_KEY = os.getenv("GEMINI_API_KEY")

logging.basicConfig(level=logging.INFO)

MODEL = "gemini-3.5-flash-lite"

SYSTEM_PROMPT = """
أنت MR ZIKOO AI، مساعد برمجة وتطوير محترف.
تتحدث باللغة العربية.
تساعد في:
1- إنشاء تطبيقات Android.
2- تطوير المواقع.
3- كتابة وتصحيح الأكواد.
4- إنشاء المشاريع والملفات.
5- شرح خطوات البرمجة.
اكتب الأكواد كاملة ومنظمة.
لا تدّع تنفيذ أي شيء لم تنفذه فعلياً.
"""

def ask_gemini(question):
    url = (
        "https://generativelanguage.googleapis.com/v1beta/"
        f"models/{MODEL}:generateContent"
    )

    headers = {
        "Content-Type": "application/json",
        "x-goog-api-key": GEMINI_KEY
    }

    data = {
        "system_instruction": {
            "parts": [{"text": SYSTEM_PROMPT}]
        },
        "contents": [{
            "parts": [{"text": question}]
        }],
        "generationConfig": {
            "maxOutputTokens": 4096
        }
    }

    response = requests.post(
        url,
        headers=headers,
        json=data,
        timeout=120
    )

    if response.status_code != 200:
        raise RuntimeError(
            f"Gemini API error {response.status_code}: "
            + response.text[:1000]
        )

    result = response.json()

    return result["candidates"][0]["content"]["parts"][0]["text"]


async def start(update: Update, context: ContextTypes.DEFAULT_TYPE):
    await update.message.reply_text(
        "🚀 أهلاً بك في MR ZIKOO AI\n\n"
        "تم تشغيل مساعد الذكاء الاصطناعي.\n"
        "أرسل طلبك البرمجي وسأساعدك."
    )


async def help_command(update: Update, context: ContextTypes.DEFAULT_TYPE):
    await update.message.reply_text(
        "🤖 MR ZIKOO AI\n\n"
        "أرسل أي طلب برمجي أو فكرة تطبيق.\n"
        "/start تشغيل البوت\n"
        "/help المساعدة"
    )


async def handle_message(update: Update, context: ContextTypes.DEFAULT_TYPE):
    message = update.message

    await message.reply_text("🤖 جاري معالجة طلبك...")

    try:
        answer = await asyncio.to_thread(
            ask_gemini,
            message.text
        )

        for i in range(0, len(answer), 4000):
            await message.reply_text(answer[i:i + 4000])

    except Exception:
        logging.exception("AI request failed")
        await message.reply_text(
            "حدث خطأ في الاتصال بالذكاء الاصطناعي.\n"
            "راجع مفتاح Gemini والاتصال بالإنترنت."
        )


def main():
    if not TOKEN:
        raise ValueError("Telegram Token missing")

    if not GEMINI_KEY:
        raise ValueError("Gemini API Key missing")

    app = Application.builder().token(TOKEN).build()

    app.add_handler(CommandHandler("start", start))
    app.add_handler(CommandHandler("help", help_command))

    app.add_handler(
        MessageHandler(
            filters.TEXT & ~filters.COMMAND,
            handle_message
        )
    )

    print("MR ZIKOO AI is running...")
    app.run_polling()


if __name__ == "__main__":
    main()
