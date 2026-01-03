import 'package:flutter/material.dart';
import 'package:smart_farmings/domain/entities/chatbot_voice.dart';

import '../../domain/entities/chat_context.dart';
import '../../domain/entities/chatbot_language.dart';
import '../controllers/chatbot_controller.dart';

// Énumération pour différencier le type de message
enum ChatMessageType { user, bot }

// Classe pour représenter un message dans le chat
class ChatMessage {
  final String text;
  final ChatMessageType type;

  ChatMessage({required this.text, required this.type});
}

class ChatbotScreen extends StatefulWidget {
  final ChatbotController controller;

  const ChatbotScreen({
    Key? key,
    required this.controller,
  }) : super(key: key);

  @override
  State<ChatbotScreen> createState() => _ChatbotScreenState();
}

class _ChatbotScreenState extends State<ChatbotScreen> {
  final TextEditingController _inputController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  final List<ChatMessage> _messages = [];
  bool isLoading = false;
  // Ajout d'un état pour contrôler la synthèse vocale
  bool _isVoiceEnabled = true;

  @override
  void initState() {
    super.initState();
    // Message de bienvenue initial
    _messages.add(ChatMessage(
        text: "Bonjour ! Comment puis-je vous aider aujourd'hui ?",
        type: ChatMessageType.bot));
  }

  Future<void> _sendMessage() async {
    final text = _inputController.text.trim();
    if (text.isEmpty) return;

    setState(() {
      _messages.add(ChatMessage(text: text, type: ChatMessageType.user));
      isLoading = true;
    });

    _inputController.clear();
    _scrollToBottom();

    // Crée le contexte avec l'état actuel de `voiceEnable`
    final chatContext = ChatbotContext(
      language: ChatbotLanguage.french,
      voiceEnable: ChatbotVoice.enabled,
      // Les autres champs restent null s'ils ne sont pas utilisés pour le moment
      climate: "",
      humidity: 50,
      temperature: 20,
      isWatering:  false,
    );

    // CORRECTION 1 : Appel correct de la méthode 'ask'
    final response = await widget.controller.ask(

      context: chatContext,
      question: '',
    );

    setState(() {
      _messages.add(ChatMessage(text: response, type: ChatMessageType.bot));
      isLoading = false;
    });
    _scrollToBottom();

    // CORRECTION 2 : Appel correct de la méthode 'speak' avec la bonne condition
    if (_isVoiceEnabled) {
      // La méthode attend un String, pas un ChatbotResponse
      await widget.controller.speak(response);
    }
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F6F6),
      appBar: AppBar(
        title: const Text("Assistant Agricole"),
        backgroundColor: const Color(0xFF3A5A40),
        foregroundColor: Colors.white,
        actions: [
          // Bouton pour activer/désactiver la synthèse vocale
          IconButton(
            icon: Icon(
              _isVoiceEnabled ? Icons.volume_up : Icons.volume_off,
              color: Colors.white,
            ),
            tooltip: "Activer/Désactiver la voix",
            onPressed: () {
              setState(() {
                _isVoiceEnabled = !_isVoiceEnabled;
              });
            },
          ),
        ],
      ),
      body: Column(
        children: [
          /// 💬 LISTE DES MESSAGES
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final msg = _messages[index];
                return _ChatBubble(
                  text: msg.text,
                  isUserMessage: msg.type == ChatMessageType.user,
                );
              },
            ),
          ),

          /// ⌨️ INPUT BAR
          _InputBar(
            controller: _inputController,
            isLoading: isLoading,
            onSend: _sendMessage,
            onRecord: () async {
              if (_inputController.text.isNotEmpty) return;
              // Le résultat de recordAndTranscribe peut être null
              final text = await widget.controller.recordAndTranscribe();
              if (text != null && text.isNotEmpty) {
                _inputController.text = text;
                await _sendMessage();
              }
            },
          ),
        ],
      ),
    );
  }
}

class _ChatBubble extends StatelessWidget {
  final String text;
  final bool isUserMessage;

  const _ChatBubble({required this.text, required this.isUserMessage});

  @override
  Widget build(BuildContext context) {
    final alignment =
    isUserMessage ? Alignment.centerRight : Alignment.centerLeft;
    final color = isUserMessage ? const Color(0xFF3A5A40) : Colors.white;
    final textColor = isUserMessage ? Colors.white : Colors.black87;

    return Align(
      alignment: alignment,
      child: Container(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.75,
        ),
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(
              blurRadius: 2,
              color: Colors.black12,
              offset: Offset(0, 1),
            )
          ],
        ),
        child: Text(
          text,
          style: TextStyle(fontSize: 15, color: textColor),
        ),
      ),
    );
  }
}

class _InputBar extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onSend;
  final VoidCallback onRecord;
  final bool isLoading;

  const _InputBar({
    required this.controller,
    required this.onSend,
    required this.onRecord,
    required this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 5,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        color: Colors.white,
        child: Row(
          children: [
            IconButton(
              icon: const Icon(Icons.mic, color: Color(0xFF3A5A40)),
              onPressed: onRecord,
              tooltip: "Maintenir pour enregistrer",
            ),
            Expanded(
              child: TextField(
                controller: controller,
                onSubmitted: (_) => onSend(),
                decoration: const InputDecoration.collapsed(
                  hintText: "Parlez ou écrivez...",
                ),
              ),
            ),
            isLoading
                ? const Padding(
              padding: EdgeInsets.all(12),
              child: SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(
                    strokeWidth: 2, color: Color(0xFF3A5A40)),
              ),
            )
                : IconButton(
              icon: const Icon(Icons.send, color: Color(0xFF3A5A40)),
              onPressed: onSend,
            ),
          ],
        ),
      ),
    );
  }
}