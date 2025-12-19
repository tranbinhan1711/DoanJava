<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!-- Chat Box Component -->
<style>
/* Chat Box Styles - Red Black Theme */
.chatbox-container {
    position: fixed !important;
    bottom: 20px !important;
    right: 20px !important;
    z-index: 9999 !important;
    font-family: 'Arial', sans-serif;
    display: block !important;
    visibility: visible !important;
}

.chatbox-button {
    width: 60px;
    height: 60px;
    border-radius: 50%;
    background-color: #8B0000;
    color: #F5F5F5;
    border: none;
    cursor: pointer;
    box-shadow: 0 4px 15px rgba(213, 1, 29, 0.4);
    transition: all 0.3s ease;
    display: flex !important;
    align-items: center;
    justify-content: center;
    font-size: 24px;
    visibility: visible !important;
    opacity: 1 !important;
}

.chatbox-button:hover {
    transform: scale(1.1);
    box-shadow: 0 6px 20px rgba(213, 1, 29, 0.6);
    background-color: #A00000;
}

.chatbox-button i {
    color: #F5F5F5;
}

.chatbox-window {
    position: absolute;
    bottom: 80px;
    right: 0;
    width: 350px;
    height: 500px;
    background-color: #2C2C2C;
    border: 2px solid #8B0000;
    border-radius: 15px;
    box-shadow: 0 8px 30px rgba(0, 0, 0, 0.5);
    display: none;
    flex-direction: column;
    overflow: hidden;
    z-index: 9999 !important;
}

.chatbox-window.active {
    display: flex;
    animation: slideUp 0.3s ease;
}

@keyframes slideUp {
    from {
        opacity: 0;
        transform: translateY(20px);
    }
    to {
        opacity: 1;
        transform: translateY(0);
    }
}

.chatbox-header {
    background-color: #8B0000;
    color: #F5F5F5;
    padding: 15px 20px;
    display: flex;
    justify-content: space-between;
    align-items: center;
    border-bottom: 2px solid #8B0000;
}

.chatbox-header h5 {
    margin: 0;
    font-weight: 700;
    font-size: 18px;
}

.chatbox-close {
    background: none;
    border: none;
    color: #F5F5F5;
    font-size: 24px;
    cursor: pointer;
    transition: transform 0.3s ease;
    padding: 0;
    width: 30px;
    height: 30px;
    display: flex;
    align-items: center;
    justify-content: center;
}

.chatbox-close:hover {
    transform: rotate(90deg);
    color: #FF3636;
}

.chatbox-body {
    flex: 1;
    padding: 15px;
    overflow-y: auto;
    background-color: #1A1A1A;
    min-height: 0;
}

.chatbox-messages {
    display: flex;
    flex-direction: column;
    gap: 15px;
    width: 100%;
}

.message {
    padding: 12px 15px;
    border-radius: 10px;
    max-width: 80%;
    word-wrap: break-word;
    word-break: break-word;
    animation: fadeIn 0.3s ease;
    margin-bottom: 10px;
    display: block !important;
    clear: both;
}

@keyframes fadeIn {
    from {
        opacity: 0;
        transform: translateY(10px);
    }
    to {
        opacity: 1;
        transform: translateY(0);
    }
}

.message.user {
    background-color: #8B0000;
    color: #F5F5F5;
    align-self: flex-end;
    border-bottom-right-radius: 3px;
}

.message.admin {
    background-color: #2C2C2C;
    color: #F5F5F5;
    border: 1px solid #8B0000;
    align-self: flex-start;
    border-bottom-left-radius: 3px;
}

.message-time {
    font-size: 11px;
    opacity: 0.7;
    margin-top: 5px;
}

.welcome-message {
    text-align: center;
    color: #F5F5F5;
    padding: 20px;
    background-color: #2C2C2C;
    border-radius: 10px;
    border: 1px solid #8B0000;
}

.welcome-message h6 {
    color: #8B0000;
    margin-bottom: 10px;
    font-weight: 700;
}

/* Quick Questions */
.quick-questions {
    display: flex !important;
    flex-direction: column;
    gap: 10px;
    margin-top: 15px;
    padding: 0 5px;
    width: 100%;
}

.quick-question-btn {
    background-color: #2C2C2C !important;
    border: 2px solid #8B0000 !important;
    color: #F5F5F5 !important;
    padding: 12px 15px !important;
    border-radius: 8px !important;
    cursor: pointer !important;
    text-align: left !important;
    font-size: 14px !important;
    font-weight: 600 !important;
    transition: all 0.3s ease !important;
    width: 100% !important;
    display: block !important;
    -webkit-appearance: none !important;
    -moz-appearance: none !important;
    appearance: none !important;
}

.quick-question-btn:hover {
    background-color: #8B0000;
    border-color: #A00000;
    transform: translateX(5px);
    box-shadow: 0 4px 12px rgba(213, 1, 29, 0.3);
}

.quick-question-btn:active {
    transform: translateX(3px);
}

.chatbox-form {
    padding: 15px 20px 20px 20px;
    background-color: #2C2C2C;
    border-top: 2px solid #8B0000;
    transition: all 0.3s ease;
}

.chatbox-form.expanded {
    padding: 20px;
}

.chatbox-form-group {
    margin-bottom: 15px;
    transition: all 0.3s ease;
}

.chatbox-form-group.hidden {
    display: none;
}

.chatbox-form-group label {
    color: #F5F5F5;
    font-size: 14px;
    font-weight: 600;
    margin-bottom: 5px;
    display: block;
}

.chatbox-form-group input,
.chatbox-form-group textarea {
    width: 100%;
    padding: 10px;
    border: 2px solid #8B0000;
    border-radius: 5px;
    background-color: #1A1A1A;
    color: #F5F5F5;
    font-size: 14px;
    transition: all 0.3s ease;
    font-family: inherit;
}

.chatbox-textarea-full.show {
    display: block;
    width: 100%;
    padding: 10px;
    border: 2px solid #8B0000;
    border-radius: 5px;
    background-color: #1A1A1A;
    color: #F5F5F5;
    font-size: 14px;
    min-height: 80px;
    resize: vertical;
}

.chatbox-form-group input:focus,
.chatbox-form-group textarea:focus {
    outline: none;
    border-color: #FF3636;
    box-shadow: 0 0 0 3px rgba(255, 54, 54, 0.2);
}

.chatbox-form-group input::placeholder,
.chatbox-form-group textarea::placeholder {
    color: #888;
}

.chatbox-form-group textarea {
    resize: vertical;
    min-height: 80px;
    transition: all 0.3s ease;
}

/* Compact input (initial state) */
.chatbox-input-compact {
    width: 100%;
    padding: 10px 15px;
    border: 2px solid #8B0000;
    border-radius: 25px;
    background-color: #1A1A1A;
    color: #F5F5F5;
    font-size: 14px;
    transition: all 0.3s ease;
    outline: none;
}

.chatbox-input-compact:focus {
    border-color: #FF3636;
    box-shadow: 0 0 0 3px rgba(255, 54, 54, 0.2);
}

.chatbox-input-compact::placeholder {
    color: #888;
}

.chatbox-textarea-full {
    display: none;
}

.chatbox-textarea-full.show {
    display: block;
}

.chatbox-input-compact.hide {
    display: none;
}

.hidden {
    display: none !important;
}

.chatbox-submit {
    width: 100%;
    padding: 12px;
    background-color: #8B0000;
    color: #F5F5F5;
    border: none;
    border-radius: 5px;
    font-weight: 700;
    font-size: 16px;
    cursor: pointer;
    transition: all 0.3s ease;
}

.chatbox-submit:hover {
    background-color: #A00000;
    transform: translateY(-2px);
    box-shadow: 0 4px 12px rgba(213, 1, 29, 0.4);
}

.chatbox-submit:active {
    transform: translateY(0);
}

.success-message {
    background-color: #2C2C2C;
    color: #4CAF50;
    padding: 15px;
    border-radius: 10px;
    border: 1px solid #4CAF50;
    text-align: center;
    margin-top: 15px;
    display: none;
}

.success-message.show {
    display: block;
    animation: fadeIn 0.3s ease;
}

/* Scrollbar styling */
.chatbox-body::-webkit-scrollbar {
    width: 8px;
}

.chatbox-body::-webkit-scrollbar-track {
    background: #1A1A1A;
}

.chatbox-body::-webkit-scrollbar-thumb {
    background: #8B0000;
    border-radius: 4px;
}

.chatbox-body::-webkit-scrollbar-thumb:hover {
    background: #A00000;
}

/* Responsive */
@media (max-width: 768px) {
    .chatbox-window {
        width: 90vw;
        right: 5vw;
        height: 70vh;
    }
    
    .chatbox-container {
        bottom: 15px;
        right: 15px;
    }
}
</style>

<div class="chatbox-container">
    <!-- Chat Button -->
    <button class="chatbox-button" id="chatboxToggle" onclick="toggleChatbox()" title="Chat với chúng tôi" style="font-size: 24px;">
        <i class="fas fa-comments" style="display: inline-block;"></i>
        <span class="chat-icon-fallback" style="display: none;">💬</span>
    </button>
    
    <!-- Chat Window -->
    <div class="chatbox-window" id="chatboxWindow">
        <div class="chatbox-header">
            <h5>💬 Chat với chúng tôi</h5>
            <button class="chatbox-close" onclick="toggleChatbox()">&times;</button>
        </div>
        
        <div class="chatbox-body" id="chatboxBody">
            <div class="chatbox-messages" id="chatboxMessages">
                <div class="welcome-message">
                    <h6>Xin chào<c:if test="${user != null}">, ${user.name}</c:if>! 👋</h6>
                    <p>Chúng tôi có thể giúp gì cho bạn? Chọn một câu hỏi bên dưới hoặc gửi tin nhắn tùy chỉnh!</p>
                </div>
                
                <!-- Quick Questions -->
                <div class="quick-questions" id="quickQuestions">
                    <button class="quick-question-btn" onclick="askQuestion('price')">
                        💰 Giá cả sản phẩm
                    </button>
                    <button class="quick-question-btn" onclick="askQuestion('shipping')">
                        🚚 Vận chuyển và giao hàng
                    </button>
                    <button class="quick-question-btn" onclick="askQuestion('warranty')">
                        🛡️ Bảo hành sản phẩm
                    </button>
                    <button class="quick-question-btn" onclick="askQuestion('payment')">
                        💳 Phương thức thanh toán
                    </button>
                    <button class="quick-question-btn" onclick="askQuestion('return')">
                        🔄 Đổi trả sản phẩm
                    </button>
                    <button class="quick-question-btn" onclick="askQuestion('contact')">
                        📞 Liên hệ hỗ trợ
                    </button>
                </div>
            </div>
        </div>
        
        <div class="chatbox-form">
            <form id="chatboxForm" onsubmit="sendMessage(event)">
                <!-- Only show name and email if user is not logged in -->
                <c:if test="${user == null}">
                    <div class="chatbox-form-group">
                        <label for="chatName">Tên của bạn *</label>
                        <input type="text" id="chatName" name="name" placeholder="Nhập tên của bạn" required>
                    </div>
                    <div class="chatbox-form-group">
                        <label for="chatEmail">Email *</label>
                        <input type="email" id="chatEmail" name="email" placeholder="your@email.com" required>
                    </div>
                </c:if>
                <div class="chatbox-form-group">
                    <label for="chatMessage" id="chatMessageLabel" class="hidden">Tin nhắn *</label>
                    <!-- Compact input (initial) -->
                    <input type="text" id="chatMessageCompact" class="chatbox-input-compact" 
                           placeholder="Nhập tin nhắn của bạn..." 
                           onclick="expandMessageInput()" 
                           onfocus="expandMessageInput()">
                    <!-- Full textarea (expanded) -->
                    <textarea id="chatMessage" name="message" class="chatbox-textarea-full" 
                              placeholder="Nhập tin nhắn của bạn..." 
                              required></textarea>
                </div>
                <button type="submit" class="chatbox-submit hidden" id="chatboxSubmitBtn">Gửi tin nhắn</button>
                <div class="success-message" id="successMessage">
                    ✓ Tin nhắn đã được gửi thành công! Chúng tôi sẽ phản hồi sớm nhất có thể.
                </div>
            </form>
        </div>
    </div>
</div>

<script>
// Check if Font Awesome is loaded
function isFontAwesomeLoaded() {
    try {
        const test = document.createElement('i');
        test.className = 'fas fa-comments';
        document.body.appendChild(test);
        const computed = window.getComputedStyle(test, ':before');
        const content = computed.getPropertyValue('content');
        document.body.removeChild(test);
        return content && content !== 'none' && content !== '';
    } catch(e) {
        return false;
    }
}

function toggleChatbox() {
    const chatboxWindow = document.getElementById('chatboxWindow');
    const chatboxButton = document.getElementById('chatboxToggle');
    
    if (chatboxWindow.classList.contains('active')) {
        chatboxWindow.classList.remove('active');
        if (isFontAwesomeLoaded()) {
            chatboxButton.innerHTML = '<i class="fas fa-comments"></i>';
        } else {
            chatboxButton.innerHTML = '💬';
        }
    } else {
        chatboxWindow.classList.add('active');
        if (isFontAwesomeLoaded()) {
            chatboxButton.innerHTML = '<i class="fas fa-times"></i>';
        } else {
            chatboxButton.innerHTML = '✕';
        }
    }
}

// FAQ Answers
const faqAnswers = {
    'price': {
        question: 'Giá cả sản phẩm',
        answer: 'Chúng tôi cung cấp giá cả cạnh tranh và minh bạch. Giá của từng sản phẩm được hiển thị rõ ràng trên trang sản phẩm. Nếu bạn cần thông tin chi tiết về giá hoặc có câu hỏi về chính sách giá, vui lòng liên hệ với chúng tôi qua email hoặc số điện thoại hỗ trợ.'
    },
    'shipping': {
        question: 'Vận chuyển và giao hàng',
        answer: 'Chúng tôi cung cấp dịch vụ giao hàng toàn quốc. Thời gian giao hàng thường từ 3-7 ngày làm việc tùy theo khu vực. Phí vận chuyển sẽ được tính dựa trên trọng lượng và khoảng cách. Đối với đơn hàng trên 5.000.000 VNĐ, chúng tôi miễn phí vận chuyển. Bạn có thể theo dõi đơn hàng qua mã vận đơn được cung cấp.'
    },
    'warranty': {
        question: 'Bảo hành sản phẩm',
        answer: 'Tất cả sản phẩm của chúng tôi đều có chế độ bảo hành chính hãng. Thời gian bảo hành tùy theo từng sản phẩm (thường từ 12-24 tháng). Trong thời gian bảo hành, nếu sản phẩm có lỗi do nhà sản xuất, chúng tôi sẽ hỗ trợ sửa chữa hoặc đổi mới miễn phí. Vui lòng giữ lại hóa đơn và phiếu bảo hành để được hỗ trợ tốt nhất.'
    },
    'payment': {
        question: 'Phương thức thanh toán',
        answer: 'Chúng tôi chấp nhận nhiều phương thức thanh toán: Thanh toán khi nhận hàng (COD), Chuyển khoản ngân hàng (Vietcombank, Vietinbank), Thẻ tín dụng/ghi nợ (Mastercard, Visa), và các ví điện tử phổ biến. Tất cả giao dịch đều được bảo mật và mã hóa để đảm bảo an toàn thông tin của khách hàng.'
    },
    'return': {
        question: 'Đổi trả sản phẩm',
        answer: 'Chúng tôi có chính sách đổi trả trong vòng 7 ngày kể từ ngày nhận hàng. Sản phẩm phải còn nguyên vẹn, chưa sử dụng, còn đầy đủ phụ kiện và hóa đơn. Khách hàng có thể đổi sang sản phẩm khác hoặc hoàn tiền 100% (trừ phí vận chuyển nếu có). Vui lòng liên hệ bộ phận chăm sóc khách hàng để được hướng dẫn chi tiết.'
    },
    'contact': {
        question: 'Liên hệ hỗ trợ',
        answer: 'Chúng tôi luôn sẵn sàng hỗ trợ bạn! Bạn có thể liên hệ với chúng tôi qua: Email: info@example.com, Hotline: +01 234 567 88 (8:00 - 20:00 hàng ngày), Hoặc để lại tin nhắn qua chat box này. Chúng tôi sẽ phản hồi trong thời gian sớm nhất có thể!'
    }
};

// Handle quick question click
function askQuestion(type) {
    try {
        console.log('Ask question:', type);
        const faq = faqAnswers[type];
        if (!faq) {
            console.error('FAQ not found for type:', type);
            alert('Câu hỏi không tìm thấy!');
            return;
        }
        
        console.log('FAQ found:', faq);
        
        // Hide welcome message and quick questions
        const messagesContainer = document.getElementById('chatboxMessages');
        if (!messagesContainer) {
            console.error('Messages container not found!');
            return;
        }
        
        const welcomeMsg = messagesContainer.querySelector('.welcome-message');
        const quickQuestions = messagesContainer.querySelector('.quick-questions');
        
        if (welcomeMsg) welcomeMsg.style.display = 'none';
        if (quickQuestions) quickQuestions.style.display = 'none';
        
        // Add user question immediately
        console.log('Adding user question...');
        addMessage('Bạn', faq.question, 'user');
        
        // Add bot answer after a short delay (reduced to 500ms)
        setTimeout(function() {
            try {
                console.log('Adding answer:', faq.answer);
                addMessage('Hỗ trợ', faq.answer, 'admin');
                
                // Show quick questions again after answer
                setTimeout(function() {
                    if (quickQuestions) {
                        quickQuestions.style.display = 'flex';
                        // Scroll to show quick questions
                        const chatboxBody = document.getElementById('chatboxBody');
                        if (chatboxBody) {
                            setTimeout(function() {
                                chatboxBody.scrollTop = chatboxBody.scrollHeight;
                            }, 100);
                        }
                    }
                }, 500);
            } catch(e) {
                console.error('Error adding answer:', e);
            }
        }, 500);
    } catch(e) {
        console.error('Error in askQuestion:', e);
        alert('Có lỗi xảy ra: ' + e.message);
    }
}

// Expand message input when clicked
function expandMessageInput() {
    const compactInput = document.getElementById('chatMessageCompact');
    const fullTextarea = document.getElementById('chatMessage');
    const label = document.getElementById('chatMessageLabel');
    const submitBtn = document.getElementById('chatboxSubmitBtn');
    const form = document.querySelector('.chatbox-form');
    
    if (compactInput && fullTextarea) {
        // Hide compact input
        compactInput.classList.add('hide');
        
        // Show full textarea and label
        fullTextarea.classList.add('show');
        if (label) label.classList.remove('hidden');
        if (submitBtn) submitBtn.classList.remove('hidden');
        if (form) form.classList.add('expanded');
        
        // Focus on textarea
        setTimeout(function() {
            fullTextarea.focus();
            // Copy value from compact input if any
            if (compactInput.value) {
                fullTextarea.value = compactInput.value;
                compactInput.value = '';
            }
        }, 100);
    }
}

// Collapse message input (optional - can be called when form is reset)
function collapseMessageInput() {
    const compactInput = document.getElementById('chatMessageCompact');
    const fullTextarea = document.getElementById('chatMessage');
    const label = document.getElementById('chatMessageLabel');
    const submitBtn = document.getElementById('chatboxSubmitBtn');
    const form = document.querySelector('.chatbox-form');
    
    if (compactInput && fullTextarea) {
        // Show compact input
        compactInput.classList.remove('hide');
        
        // Hide full textarea and label
        fullTextarea.classList.remove('show');
        fullTextarea.value = '';
        if (label) label.classList.add('hidden');
        if (submitBtn) submitBtn.classList.add('hidden');
        if (form) form.classList.remove('expanded');
    }
}

// Ensure chatbox is visible on page load
document.addEventListener('DOMContentLoaded', function() {
    const chatboxContainer = document.querySelector('.chatbox-container');
    if (chatboxContainer) {
        chatboxContainer.style.display = 'block';
        chatboxContainer.style.visibility = 'visible';
        console.log('Chat box loaded successfully!');
    } else {
        console.error('Chat box container not found!');
    }
});

// Also check after a short delay in case DOM loads slowly
setTimeout(function() {
    const chatboxContainer = document.querySelector('.chatbox-container');
    if (chatboxContainer) {
        chatboxContainer.style.display = 'block';
        chatboxContainer.style.visibility = 'visible';
        chatboxContainer.style.opacity = '1';
    }
}, 100);

// User info from server (set by JSP)
const userInfo = {
    isLoggedIn: <c:choose><c:when test="${user != null}">true</c:when><c:otherwise>false</c:otherwise></c:choose>,
    name: '<c:choose><c:when test="${user != null}">${user.name}</c:when><c:otherwise></c:otherwise></c:choose>',
    email: '<c:choose><c:when test="${user != null}">${user.email}</c:when><c:otherwise></c:otherwise></c:choose>'
};

function sendMessage(event) {
    event.preventDefault();
    
    const form = document.getElementById('chatboxForm');
    const formData = new FormData(form);
    const message = formData.get('message');
    
    if (!message || message.trim() === '') {
        return;
    }
    
    // Get user info - use from session if logged in, otherwise from form
    let name = userInfo.isLoggedIn ? userInfo.name : formData.get('name');
    let email = userInfo.isLoggedIn ? userInfo.email : formData.get('email');
    
    // Add to form data for server
    if (userInfo.isLoggedIn) {
        formData.set('name', name);
        formData.set('email', email);
    }
    
    // Add user message to chat
    addMessage(name || 'Bạn', message, 'user');
    
    // Disable submit button
    const submitButton = form.querySelector('.chatbox-submit');
    const originalText = submitButton.textContent;
    submitButton.disabled = true;
    submitButton.textContent = 'Đang gửi...';
    
    // Send message to server
    fetch('chat', {
        method: 'POST',
        body: formData
    })
    .then(response => response.json())
    .then(data => {
        submitButton.disabled = false;
        submitButton.textContent = originalText;
        
        if (data.success) {
            // Show success message
            const successMessage = document.getElementById('successMessage');
            successMessage.classList.add('show');
            
            // Reset form (only message field)
            const fullTextarea = document.getElementById('chatMessage');
            if (fullTextarea) {
                fullTextarea.value = '';
            }
            
            // Hide success message after 5 seconds
            setTimeout(() => {
                successMessage.classList.remove('show');
            }, 5000);
            
            // Add admin response
            setTimeout(() => {
                addMessage('Hỗ trợ', data.message || 'Cảm ơn bạn đã liên hệ! Chúng tôi đã nhận được tin nhắn của bạn và sẽ phản hồi qua email trong thời gian sớm nhất.', 'admin');
            }, 500);
        } else {
            // Show error message
            addMessage('Hệ thống', data.message || 'Có lỗi xảy ra. Vui lòng thử lại sau!', 'admin');
        }
    })
    .catch(error => {
        console.error('Error:', error);
        submitButton.disabled = false;
        submitButton.textContent = originalText;
        addMessage('Hệ thống', 'Có lỗi xảy ra khi gửi tin nhắn. Vui lòng thử lại sau!', 'admin');
    });
}

function addMessage(sender, text, type) {
    try {
        console.log('Adding message:', sender, text.substring(0, 50) + '...', type);
        const messagesContainer = document.getElementById('chatboxMessages');
        
        if (!messagesContainer) {
            console.error('Messages container not found!');
            return false;
        }
        
        // Hide welcome message if it exists (don't remove, just hide)
        const welcomeMessage = messagesContainer.querySelector('.welcome-message');
        if (welcomeMessage) {
            welcomeMessage.style.display = 'none';
        }
        
        // Hide quick questions when adding a user message (but keep them in DOM)
        const quickQuestions = messagesContainer.querySelector('.quick-questions');
        if (quickQuestions && type === 'user') {
            quickQuestions.style.display = 'none';
        }
        
        // Create message element
        const messageDiv = document.createElement('div');
        messageDiv.className = 'message ' + type;
        
        const now = new Date();
        const timeString = now.toLocaleTimeString('vi-VN', { hour: '2-digit', minute: '2-digit' });
        
        // Escape HTML to prevent XSS
        const escapedText = String(text).replace(/</g, '&lt;').replace(/>/g, '&gt;');
        const escapedSender = String(sender).replace(/</g, '&lt;').replace(/>/g, '&gt;');
        
        messageDiv.innerHTML = '<div><strong>' + escapedSender + ':</strong> ' + escapedText + '</div>' +
                              '<div class="message-time">' + timeString + '</div>';
        
        messagesContainer.appendChild(messageDiv);
        
        // Scroll to bottom
        const chatboxBody = document.getElementById('chatboxBody');
        if (chatboxBody) {
            setTimeout(function() {
                chatboxBody.scrollTop = chatboxBody.scrollHeight;
            }, 100);
        }
        
        console.log('Message added successfully');
        return true;
    } catch(e) {
        console.error('Error in addMessage:', e);
        return false;
    }
}

// Close chatbox when clicking outside (optional)
document.addEventListener('click', function(event) {
    const chatboxContainer = document.querySelector('.chatbox-container');
    const chatboxWindow = document.getElementById('chatboxWindow');
    const chatboxButton = document.getElementById('chatboxToggle');
    
    if (chatboxWindow.classList.contains('active') && 
        !chatboxContainer.contains(event.target)) {
        toggleChatbox();
    }
});
</script>

<!-- Font Awesome is loaded in header.jsp -->
<!-- If Font Awesome is not loaded, add this line: -->
<!-- <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css"> -->
