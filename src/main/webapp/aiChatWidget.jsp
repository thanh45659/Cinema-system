
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!-- AI Chat Widget - Modern Design -->
<style>
/* 🎨 Modern Chat Widget Styles */
#aiChatTrigger {
  position: fixed;
  bottom: 30px;
  right: 30px;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;
  border: none;
  border-radius: 50%;
  width: 65px;
  height: 65px;
  font-size: 28px;
  cursor: pointer;
  box-shadow: 0 8px 20px rgba(102, 126, 234, 0.4);
  z-index: 999;
  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
  display: flex;
  align-items: center;
  justify-content: center;
}

#aiChatTrigger:hover { 
  transform: translateY(-3px) scale(1.05);
  box-shadow: 0 12px 28px rgba(102, 126, 234, 0.5);
}

#aiChatTrigger:active {
  transform: translateY(-1px) scale(1.02);
}

#aiChatContainer {
  display: none;
  position: fixed;
  bottom: 110px;
  right: 30px;
  width: 380px;
  height: 550px;
  background: #ffffff;
  border-radius: 20px;
  box-shadow: 0 20px 60px rgba(0, 0, 0, 0.15);
  z-index: 1000;
  overflow: hidden;
  flex-direction: column;
  animation: slideUp 0.4s cubic-bezier(0.4, 0, 0.2, 1);
}

@keyframes slideUp {
  from {
    opacity: 0;
    transform: translateY(20px) scale(0.95);
  }
  to {
    opacity: 1;
    transform: translateY(0) scale(1);
  }
}

.ai-chat-header {
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;
  padding: 20px 18px;
  display: flex;
  align-items: center;
  justify-content: space-between;
  box-shadow: 0 4px 12px rgba(102, 126, 234, 0.2);
}

.ai-chat-header-title {
  display: flex;
  align-items: center;
  gap: 10px;
  font-weight: 600;
  font-size: 17px;
}

.ai-chat-header-icon {
  width: 36px;
  height: 36px;
  background: rgba(255, 255, 255, 0.2);
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 20px;
}

.ai-chat-close {
  background: rgba(255, 255, 255, 0.2);
  border: none;
  color: white;
  width: 32px;
  height: 32px;
  border-radius: 50%;
  cursor: pointer;
  font-size: 18px;
  transition: background 0.2s;
  display: flex;
  align-items: center;
  justify-content: center;
}

.ai-chat-close:hover {
  background: rgba(255, 255, 255, 0.3);
}

.ai-chat-messages {
  flex: 1;
  overflow-y: auto;
  padding: 20px;
  background: linear-gradient(to bottom, #f8f9fd 0%, #ffffff 100%);
}

.ai-chat-messages::-webkit-scrollbar {
  width: 6px;
}

.ai-chat-messages::-webkit-scrollbar-thumb {
  background: #d1d5db;
  border-radius: 10px;
}

.ai-message {
  display: flex;
  margin-bottom: 16px;
  align-items: flex-end;
  animation: messageSlide 0.3s ease-out;
}

@keyframes messageSlide {
  from {
    opacity: 0;
    transform: translateY(10px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}

.ai-message.user {
  justify-content: flex-end;
}

.ai-message.assistant {
  justify-content: flex-start;
}

.ai-message-avatar {
  width: 32px;
  height: 32px;
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 18px;
  flex-shrink: 0;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.15);
}

.ai-message.user .ai-message-avatar {
  background: linear-gradient(135deg, #f093fb, #f5576c);
  order: 2;
  margin-left: 8px;
}

.ai-message.assistant .ai-message-avatar {
  background: linear-gradient(135deg, #667eea, #764ba2);
  margin-right: 8px;
}

.ai-message-content {
  max-width: 240px;
  padding: 12px 16px;
  border-radius: 18px;
  font-size: 14px;
  line-height: 1.5;
  word-wrap: break-word;
  color: #000000;
}

.ai-message.user .ai-message-content {
  background: linear-gradient(135deg, #667eea, #764ba2);
  color: white;
  border-bottom-right-radius: 4px;
  box-shadow: 0 4px 12px rgba(102, 126, 234, 0.25);
}

.ai-message.assistant .ai-message-content {
  background: #ffffff;
  color: #000000;
  border-bottom-left-radius: 4px;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);
  border: 1px solid #e5e7eb;
}

.ai-typing-indicator {
  display: flex;
  gap: 4px;
  padding: 12px 16px;
  background: #ffffff;
  border-radius: 18px;
  border-bottom-left-radius: 4px;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);
  border: 1px solid #e5e7eb;
}

.ai-typing-indicator span {
  width: 8px;
  height: 8px;
  background: #667eea;
  border-radius: 50%;
  animation: bounce 1.4s infinite ease-in-out;
}

.ai-typing-indicator span:nth-child(1) {
  animation-delay: -0.32s;
}

.ai-typing-indicator span:nth-child(2) {
  animation-delay: -0.16s;
}

@keyframes bounce {
  0%, 80%, 100% {
    transform: scale(0.8);
    opacity: 0.5;
  }
  40% {
    transform: scale(1.2);
    opacity: 1;
  }
}

.ai-chat-input {
  display: flex;
  padding: 16px;
  border-top: 1px solid #e5e7eb;
  background: #ffffff;
  gap: 10px;
  align-items: center;
}

.ai-chat-input input {
  flex: 1;
  border: 2px solid #e5e7eb;
  border-radius: 24px;
  padding: 12px 18px;
  outline: none;
  font-size: 14px;
  transition: all 0.2s;
  background: #f9fafb;
}

.ai-chat-input input:focus {
  border-color: #667eea;
  background: #ffffff;
  box-shadow: 0 0 0 4px rgba(102, 126, 234, 0.1);
}

.ai-chat-input button {
  border: none;
  background: linear-gradient(135deg, #667eea, #764ba2);
  color: white;
  border-radius: 50%;
  width: 44px;
  height: 44px;
  cursor: pointer;
  font-size: 18px;
  transition: all 0.2s;
  display: flex;
  align-items: center;
  justify-content: center;
  box-shadow: 0 4px 12px rgba(102, 126, 234, 0.3);
  flex-shrink: 0;
}

.ai-chat-input button:hover:not(:disabled) {
  transform: translateY(-2px);
  box-shadow: 0 6px 16px rgba(102, 126, 234, 0.4);
}

.ai-chat-input button:active:not(:disabled) {
  transform: translateY(0);
}

.ai-chat-input button:disabled {
  opacity: 0.5;
  cursor: not-allowed;
}

.ai-welcome-message {
  text-align: center;
  padding: 40px 20px;
}

.ai-welcome-message-icon {
  font-size: 56px;
  margin-bottom: 16px;
  animation: wave 2s ease-in-out infinite;
}

@keyframes wave {
  0%, 100% { transform: rotate(0deg); }
  10%, 30% { transform: rotate(14deg); }
  20% { transform: rotate(-8deg); }
  40%, 100% { transform: rotate(0deg); }
}

.ai-welcome-message-title {
  font-size: 18px;
  font-weight: 600;
  color: #000000;
  margin-bottom: 8px;
}

.ai-welcome-message-text {
  font-size: 14px;
  line-height: 1.6;
  color: #6b7280;
}

@media (max-width: 480px) {
  #aiChatContainer {
    width: calc(100vw - 20px);
    height: calc(100vh - 150px);
    right: 10px;
    bottom: 100px;
  }
}
</style>

<!-- ⚙️ Chat Trigger Button -->
<button id="aiChatTrigger" title="Chat with AI Cinema Assistant">
  🎬
</button>

<!-- 💬 Chat Container -->
<div id="aiChatContainer">
  <div class="ai-chat-header">
    <div class="ai-chat-header-title">
      <div class="ai-chat-header-icon">🎬</div>
      <div>AI Cinema Assistant</div>
    </div>
    <button class="ai-chat-close" id="aiChatClose" title="Close">×</button>
  </div>
  <div class="ai-chat-messages" id="aiMessages">
    <div class="ai-welcome-message">
      <div class="ai-welcome-message-icon">👋</div>
      <div class="ai-welcome-message-title">Welcome!</div>
      <div class="ai-welcome-message-text">
        I'm your AI Cinema Assistant.<br>
        Ask me about movies, showtimes, or anything!
      </div>
    </div>
  </div>
  <div class="ai-chat-input">
    <input type="text" id="aiInput" placeholder="Type your message..." />
    <button id="aiSendBtn" title="Send">➤</button>
  </div>
</div>

<!-- 📜 JavaScript -->
<script>
(function() {
  const trigger = document.getElementById('aiChatTrigger');
  const container = document.getElementById('aiChatContainer');
  const closeBtn = document.getElementById('aiChatClose');
  const messages = document.getElementById('aiMessages');
  const input = document.getElementById('aiInput');
  const sendBtn = document.getElementById('aiSendBtn');
  
  // Toggle chat window
  trigger.addEventListener('click', () => {
    const isVisible = container.style.display === 'flex';
    container.style.display = isVisible ? 'none' : 'flex';
    if (!isVisible) {
      input.focus();
    }
  });

  closeBtn.addEventListener('click', () => {
    container.style.display = 'none';
  });

  // Send message handlers
  sendBtn.addEventListener('click', sendMessage);
  input.addEventListener('keypress', (e) => {
    if (e.key === 'Enter' && !e.shiftKey) {
      e.preventDefault();
      sendMessage();
    }
  });

  function addMessage(text, sender) {
    const msg = document.createElement('div');
    msg.className = `ai-message ${sender}`;
    
    const avatar = document.createElement('div');
    avatar.className = 'ai-message-avatar';
    avatar.textContent = sender === 'user' ? '👤' : '🤖';
    
    const content = document.createElement('div');
    content.className = 'ai-message-content';
    content.textContent = text;
    
    if (sender === 'user') {
      msg.appendChild(content);
      msg.appendChild(avatar);
    } else {
      msg.appendChild(avatar);
      msg.appendChild(content);
    }
    
    messages.appendChild(msg);
    messages.scrollTop = messages.scrollHeight;
  }

  function showTypingIndicator() {
    const indicator = document.createElement('div');
    indicator.className = 'ai-message assistant';
    indicator.id = 'typingIndicator';
    
    const avatar = document.createElement('div');
    avatar.className = 'ai-message-avatar';
    avatar.textContent = '🤖';
    
    const dots = document.createElement('div');
    dots.className = 'ai-typing-indicator';
    dots.innerHTML = '<span></span><span></span><span></span>';
    
    indicator.appendChild(avatar);
    indicator.appendChild(dots);
    messages.appendChild(indicator);
    messages.scrollTop = messages.scrollHeight;
  }

  function hideTypingIndicator() {
    const indicator = document.getElementById('typingIndicator');
    if (indicator) indicator.remove();
  }

  function sendMessage() {
    const text = input.value.trim();
    if (!text) return;
    
    addMessage(text, 'user');
    input.value = '';
    sendBtn.disabled = true;
    input.disabled = true;
    showTypingIndicator();

    fetch('<%= request.getContextPath() %>/aichat', {
      method: 'POST',
      headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
      body: 'message=' + encodeURIComponent(text)
    })
    .then(response => response.json())
    .then(data => {
      hideTypingIndicator();
      addMessage(data.response || 'No response received from AI.', 'assistant');
      sendBtn.disabled = false;
      input.disabled = false;
      input.focus();
    })
    .catch(error => {
      hideTypingIndicator();
      addMessage('Connection error. Please try again later.', 'assistant');
      sendBtn.disabled = false;
      input.disabled = false;
      console.error('AI Chat Error:', error);
    });
  }
})();
</script>