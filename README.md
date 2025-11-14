# 🤖 WhatsApp AI Assistant with N8N

An intelligent WhatsApp chatbot built with **N8N** workflow automation, integrating **Google Gemini AI**, **Redis** for conversation memory, and **PostgreSQL** for data persistence.

---

## 📋 Architecture

This project implements a conversational AI agent accessible through WhatsApp, featuring:

- **N8N** - Workflow automation platform orchestrating the entire flow
- **WhatsApp Business API** - Official Meta WhatsApp integration for messaging
- **Google Gemini** - AI chat model for natural language processing
- **Redis** - Session memory management for conversation context
- **PostgreSQL** - Persistent storage for users and orders
- **ngrok** - Secure tunneling to expose N8N webhooks to WhatsApp

---

## 🗃️ Database Schema

### Users Table
| Column | Type | Description |
|--------|------|-------------|
| `id` | BIGINT | Auto-incrementing primary key |
| `name` | TEXT | User's name |
| `phone` | TEXT | Unique phone number (international format) |

### Orders Table
| Column | Type | Description |
|--------|------|-------------|
| `id` | BIGINT | Auto-incrementing primary key |
| `user_id` | BIGINT | Foreign key to users table |
| `address` | TEXT | Delivery address |
| `package` | TEXT | Package identifier |
| `delivery_date` | DATE | Scheduled delivery date |
| `delivery_hour` | INTEGER | Delivery hour (0-23) |
| `created_at` | TIMESTAMPTZ | Timestamp of order creation |

### User Orders View
A convenient view joining users and orders for quick queries.

---

## ✅ Prerequisites

- Docker and Docker Compose
- ngrok account with authentication token
- Facebook Developer account with WhatsApp Business API access
- Google Cloud account for Gemini API access

---

## 🚀 Setup Instructions

### 1️⃣ Start the Containers

```bash
docker compose up -d
```

### 2️⃣ Configure ngrok

1. Access the ngrok web interface at `http://localhost:4040`
2. Copy the external ngrok URL (e.g., `https://xxxx.ngrok-free.app`)

### 3️⃣ Update N8N Webhook URL

1. Edit `docker-compose.yml`
2. Update the `WEBHOOK_URL` environment variable with your ngrok URL
3. Restart N8N:
   ```bash
   docker compose up n8n -d
   ```

### 4️⃣ Configure WhatsApp Access Token

1. Go to Facebook Developers Console
2. Reconnect to generate a new access token
3. Copy the token
4. Open the **"Send message"** node in N8N
5. Update the Access Token field

### 5️⃣ Register Webhook in WhatsApp

1. Open the **WhatsApp Trigger** node in N8N
2. Copy the POST webhook URL
3. Go to WhatsApp Settings
4. Paste the webhook URL
5. Add any verification token
6. Click **"Verify"** - if the page reloads, it worked! ✅

---

## 🔧 Environment Variables

Create a `.env` file with:

```env
NGROK_AUTH_TOKEN=your_ngrok_token_here
NGROK_STATIC_DOMAIN=your_static_domain_here # (optional)
```

---

## 🌐 Services & Ports

| Service | URL/Port | Description |
|---------|----------|-------------|
| **N8N** | `http://localhost:5678` | Workflow interface |
| **PostgreSQL** | `localhost:5432` | Database |
| **Redis** | `localhost:6378` | Memory store |
| **ngrok Dashboard** | `http://localhost:4040` | Tunnel status |

---

## 🔑 Database Credentials

### PostgreSQL
- **User**: `pguser`
- **Password**: `secret123`
- **Database**: `myapp`

### Redis
- **User**: `default`
- **Password**: `default`
- **Port**: `6378`

---

## 🔄 Workflow Components

1. **WhatsApp Trigger** - Receives incoming messages
2. **AI Agent** - Processes messages using:
   - 🧠 Google Gemini Chat Model for AI responses
   - 💾 Redis Chat Memory for conversation context
   - 🗄️ PostgreSQL Tool for querying order data
3. **Send Message** - Sends responses back to WhatsApp

---

## 📊 Sample Data

The database is pre-seeded with sample users and orders for testing:

- **User**: Renato (phone: `554798765432`) with 4 sample orders
- **User**: Alice (phone: `554798765433`)

---

## 🧪 Testing

Once setup is complete, send a WhatsApp message to your configured WhatsApp Business number. The AI agent will:

- ✅ Maintain conversation context using Redis
- ✅ Query order information from PostgreSQL
- ✅ Respond intelligently using Google Gemini

---

## 🔍 Troubleshooting

| Issue | Solution |
|-------|----------|
| **Webhook not responding** | Verify ngrok URL is correctly set in both `docker-compose.yml` and WhatsApp webhook settings |
| **Authentication errors** | Regenerate access token in Facebook Developers Console |
| **Database connection issues** | Check container logs with `docker compose logs postgres` |
| **N8N not accessible** | Ensure port 5678 is not in use by another service |

---

## 📄 License

This is a personal/educational project. Ensure compliance with **WhatsApp Business API** terms of service and data privacy regulations when deploying to production.

---

## 🤝 Contributing

Feel free to open issues or submit pull requests to improve this project!

---

## 📞 Support

For questions or issues, please open an issue in the GitHub repository.

---

**Made with ❤️ using N8N, WhatsApp Business API, and AI**