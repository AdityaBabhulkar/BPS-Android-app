const functions = require("firebase-functions"); // Use V1
const admin = require("firebase-admin");
admin.initializeApp();
const db = admin.firestore();

require("dotenv").config();

async function getContext(message) {
  try {
    const snapshot = await db.collection("knowledge").get();
    let context = [];
    const lowerMessage = message.toLowerCase();

    snapshot.forEach(doc => {
      const data = doc.data();
      if (data.keywords && Array.isArray(data.keywords)) {
        if (data.keywords.some(k => lowerMessage.includes(k.toLowerCase()))) {
          context.push(data.answer);
        }
      }
    });

    return context.join("\n");
  } catch (error) {
    console.error("Firestore Context Error:", error);
    return "";
  }
}

// Switching to V1 onRequest
exports.chatbot = functions
  .runWith({ timeoutSeconds: 60, memory: "512MB" })
  .https.onRequest(async (req, res) => {
    try {
      const OpenAI = require("openai");
      const apiKey = process.env.OPENAI_API_KEY || "";
      const isOpenRouter = apiKey.startsWith("sk-or-");

      const openai = new OpenAI({
        apiKey: apiKey,
        baseURL: isOpenRouter ? "https://openrouter.ai/api/v1" : "https://api.agentrouter.io/v1",
      });

      const message = (req.body.message || "");
      const context = await getContext(message);

      const completion = await openai.chat.completions.create({
        model: "gpt-4o-mini",
        max_tokens: 300,
        messages: [
          {
            role: "system",
            content: `तुम BPS Info app के सहायक हो। नियम: केवल context से उत्तर दो। \nContext: ${context}`
          },
          { role: "user", content: message },
        ],
      });

      return res.json({ reply: completion.choices[0].message.content });

    } catch (error) {
      console.error("CHATBOT ERROR:", error);
      return res.json({ reply: "Error: " + error.message });
    }
  });
