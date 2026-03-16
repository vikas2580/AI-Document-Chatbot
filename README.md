# README
# AI Document Chatbot (Ruby on Rails)

An AI-powered document chatbot built with **Ruby on Rails** that allows users to upload documents and ask questions about them using AI.

The system processes uploaded documents and enables conversational querying of the document content.

---

## 🚀 Features

* Upload documents
* AI-powered document question answering
* REST API for chat interaction
* Backend built with Ruby on Rails
* Designed to integrate with a React frontend

---

## 🛠 Tech Stack

* Ruby on Rails
* Ruby
* REST API
* OpenAI / AI APIs
* PostgreSQL / SQLite
* Puma server

---

## 📦 Installation

Clone the repository:

```bash
git clone https://github.com/vikas2580/AI-Document-Chatbot.git
cd AI-Document-Chatbot
```

Install dependencies:

```bash
bundle install
```

---

## ⚙️ Setup Environment Variables

Create a `.env` file (or use credentials):

```
OPENAI_API_KEY=your_api_key
```

---

## 🗄 Database Setup

Run database setup:

```bash
rails db:create
rails db:migrate
```

---

## ▶️ Run the Server

Start the Rails server:

```bash
rails server
```

Application will run at:

```
http://localhost:3000
```

---

## 🔌 API Endpoints

Example chat endpoint:

```
POST /api/chat
```

Request Example:

```json
{
  "message": "Summarize this document"
}
```

---

## 📁 Project Structure

```
AI-Document-Chatbot
│
├── app
├── config
├── db
├── routes
└── controllers
```

---

## ☁️ Deployment

This project can be deployed using:

* AWS EC2
* AWS Elastic Beanstalk
* Docker
* Render / Railway

---

## 👨‍💻 Author

Vikas
GitHub: https://github.com/vikas2580

