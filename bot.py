
import os
import asyncio
from dotenv import load_dotenv
from google import genai
from telegram import Update
from telegram.ext import (
    Application,
    CommandHandler,
    MessageHandler,
    ContextTypes,
    filters
)

load_dotenv()

TOKEN = os.getenv("TELEGRAM_BOT_TOKEN")
GEMINI_KEY = os.getenv("GEMINI_API_KEY")

if not TOKEN or not GEMINI_KEY:
    raise RuntimeError("Missing API keys in .env")

client = genai.Client(api_key=GEMINI_KEY)

SYSTEM = """
أنت MR ZIKOO، مهندس برمجيات متخصص.
مهمتك مساعدة المستخدم على إنشاء تطبيقات أندرويد.
اكتب الأكواد كاملة وقابلة للتعديل.
اشرح خطوات التشغيل والبناء.
لا تدّعِ أنك بنيت APK أو نشرت تطبيقًا
إلا إذا تم تنفيذ ذلك فعليًا.
"""

async def start(update: Update, context: ContextTypes.DEFAULT_TYPE):
    await update.message.reply_text(
        "👑 أهلاً بك في MR ZIKOO AI\n\n"
        "أنا مساعدك الذكي لتطوير التطبيقات.\n"
        "اكتب وصف التطبيق الذي تريد إنشاءه."
    )

async def chat(update: Update, context: ContextTypes.DEFAULT_TYPE):
    message = update.message.text

    await update.message.reply_text("⏳ أفكر في طلبك...")

    try:
        response = await asyncio.to_thread(
            client.models.generate_content,
            model="gemini-2.5-flash",
            contents=SYSTEM + "\n\nطلب المستخدم:\n" + message
        )

        answer = response.text or "لم أتمكن من إنشاء إجابة."
        for i in range(0, len(answer), 4000):
            await update.message.reply_text(answer[i:i+4000])

    except Exception as e:
        await update.message.reply_text(
            "حدث خطأ أثناء الاتصال بالذكاء الاصطناعي: "
            + str(e)[:500]
        )

app = Application.builder().token(TOKEN).build()
app.add_handler(CommandHandler("start", start))
app.add_handler(MessageHandler(filters.TEXT & ~filters.COMMAND, chat))

print("MR ZIKOO AI IS RUNNING...")
app.run_polling()

