class ChatMessage {
  final String id;
  final String text;
  final bool isUser;
  final DateTime timestamp;
  final bool isTyping;

  const ChatMessage({
    required this.id,
    required this.text,
    required this.isUser,
    required this.timestamp,
    this.isTyping = false,
  });

  static List<ChatMessage> mockConversation = [
    ChatMessage(
      id: '1',
      text:
          'Hello! I\'m MediCare AI assistant. How can I help you today? 🏥',
      isUser: false,
      timestamp: DateTime.now().subtract(const Duration(minutes: 5)),
    ),
    ChatMessage(
      id: '2',
      text: 'I\'ve been having headaches for the past 3 days.',
      isUser: true,
      timestamp: DateTime.now().subtract(const Duration(minutes: 4)),
    ),
    ChatMessage(
      id: '3',
      text:
          'I\'m sorry to hear that. Headaches can have many causes. Let me ask a few questions:\n\n• Where exactly is the pain? (forehead, temples, back of head)\n• Is the pain constant or does it come and go?\n• Have you had any changes in sleep or stress levels recently?',
      isUser: false,
      timestamp: DateTime.now().subtract(const Duration(minutes: 3)),
    ),
    ChatMessage(
      id: '4',
      text:
          'It\'s mostly in my temples and it comes and goes. I\'ve been stressed at work.',
      isUser: true,
      timestamp: DateTime.now().subtract(const Duration(minutes: 2)),
    ),
    ChatMessage(
      id: '5',
      text:
          'Based on what you\'ve described, this sounds like a **tension headache**, which is commonly caused by stress and muscle tension.\n\n**Suggestions:**\n✅ Stay hydrated — drink at least 8 glasses of water\n✅ Take regular breaks from screen time\n✅ Try gentle neck stretches\n✅ Consider over-the-counter pain relief like ibuprofen\n\n⚠️ If the headache persists for more than a week or is severe, I recommend consulting a neurologist. Would you like me to help you book an appointment?',
      isUser: false,
      timestamp: DateTime.now().subtract(const Duration(minutes: 1)),
    ),
  ];
}
