import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../services/static_data_service.dart';
import '../models/message.dart';
import '../utils/constants.dart';
import '../widgets/message_bubble.dart';

class MessagesScreen extends StatefulWidget {
  @override
  _MessagesScreenState createState() => _MessagesScreenState();
}

class _MessagesScreenState extends State<MessagesScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  Conversation? _selectedConversation;
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _messageScrollController = ScrollController();
  List<Message> _messages = [];
  
  @override
  void dispose() {
    _searchController.dispose();
    _messageController.dispose();
    _messageScrollController.dispose();
    super.dispose();
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_selectedConversation == null ? 'Messages' : _selectedConversation!.participantName),
        automaticallyImplyLeading: _selectedConversation != null,
        leading: _selectedConversation != null
            ? IconButton(
                icon: Icon(Icons.arrow_back),
                onPressed: () {
                  setState(() {
                    _selectedConversation = null;
                    _messages.clear();
                  });
                },
              )
            : null,
        actions: _selectedConversation != null
            ? [
                IconButton(
                  icon: Icon(Icons.videocam),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Video call feature coming soon!')),
                    );
                  },
                ),
                IconButton(
                  icon: Icon(Icons.call),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Voice call feature coming soon!')),
                    );
                  },
                ),
              ]
            : null,
      ),
      body: _selectedConversation == null
          ? _buildConversationsList()
          : _buildMessageThread(),
    );
  }
  
  Widget _buildConversationsList() {
    return Consumer<StaticDataService>(
      builder: (context, dataService, child) {
        final conversations = dataService.conversations.where((c) {
          if (_searchQuery.isEmpty) return true;
          return c.participantName.toLowerCase().contains(_searchQuery.toLowerCase());
        }).toList();
        
        return Column(
          children: [
            Padding(
              padding: AppConstants.defaultPadding,
              child: TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: 'Search conversations...',
                  prefixIcon: Icon(Icons.search),
                  suffixIcon: _searchQuery.isNotEmpty
                      ? IconButton(
                          icon: Icon(Icons.clear),
                          onPressed: () {
                            _searchController.clear();
                            setState(() {
                              _searchQuery = '';
                            });
                          },
                        )
                      : null,
                ),
                onChanged: (value) {
                  setState(() {
                    _searchQuery = value;
                  });
                },
              ),
            ),
            Expanded(
              child: conversations.isEmpty
                  ? _buildEmptyState()
                  : ListView.builder(
                      itemCount: conversations.length,
                      itemBuilder: (context, index) {
                        final conversation = conversations[index];
                        return _buildConversationTile(conversation);
                      },
                    ),
            ),
          ],
        );
      },
    );
  }
  
  Widget _buildConversationTile(Conversation conversation) {
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: ListTile(
        leading: Stack(
          children: [
            CircleAvatar(
              radius: 25,
              backgroundImage: NetworkImage(conversation.participantImageUrl),
            ),
            if (conversation.isOnline)
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: AppConstants.successColor,
                    border: Border.all(color: Colors.white, width: 2),
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
              ),
          ],
        ),
        title: Text(
          conversation.participantName,
          style: TextStyle(
            fontWeight: conversation.unreadCount > 0 ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
        subtitle: Text(
          conversation.lastMessage.content,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: conversation.unreadCount > 0 ? AppConstants.textPrimary : AppConstants.textSecondary,
          ),
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              DateFormat('HH:mm').format(conversation.lastMessage.timestamp),
              style: TextStyle(
                color: AppConstants.textSecondary,
                fontSize: 12,
              ),
            ),
            if (conversation.unreadCount > 0) ...
            [
              SizedBox(height: 4),
              Container(
                padding: EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: AppConstants.primaryColor,
                  borderRadius: BorderRadius.circular(10),
                ),
                constraints: BoxConstraints(
                  minWidth: 20,
                  minHeight: 20,
                ),
                child: Text(
                  '${conversation.unreadCount}',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ],
        ),
        onTap: () {
          setState(() {
            _selectedConversation = conversation;
            _loadMessages(conversation.id);
          });
        },
      ),
    );
  }
  
  Widget _buildMessageThread() {
    return Column(
      children: [
        if (_selectedConversation!.isOnline)
          Container(
            padding: EdgeInsets.symmetric(vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: AppConstants.successColor,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                SizedBox(width: 6),
                Text(
                  'Online',
                  style: TextStyle(
                    color: AppConstants.successColor,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        Expanded(
          child: _messages.isEmpty
              ? Center(
                  child: Text(
                    'No messages yet. Start the conversation!',
                    style: TextStyle(color: AppConstants.textSecondary),
                  ),
                )
              : ListView.builder(
                  controller: _messageScrollController,
                  padding: EdgeInsets.all(16),
                  itemCount: _messages.length,
                  itemBuilder: (context, index) {
                    final message = _messages[index];
                    return MessageBubble(message: message);
                  },
                ),
        ),
        _buildMessageInput(),
      ],
    );
  }
  
  Widget _buildMessageInput() {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: AppConstants.borderColor)),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _messageController,
              decoration: InputDecoration(
                hintText: 'Type a message...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              ),
              maxLines: null,
              textCapitalization: TextCapitalization.sentences,
            ),
          ),
          SizedBox(width: 8),
          Container(
            decoration: BoxDecoration(
              color: AppConstants.primaryColor,
              borderRadius: BorderRadius.circular(20),
            ),
            child: IconButton(
              icon: Icon(Icons.send, color: Colors.white),
              onPressed: _sendMessage,
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.message_outlined,
            size: 80,
            color: AppConstants.textSecondary.withOpacity(0.5),
          ),
          SizedBox(height: 16),
          Text(
            'No messages yet',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: AppConstants.textSecondary,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Start connecting with investors and startups\nto begin your conversations',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppConstants.textSecondary.withOpacity(0.7),
            ),
          ),
        ],
      ),
    );
  }
  
  void _loadMessages(String conversationId) {
    final dataService = Provider.of<StaticDataService>(context, listen: false);
    
    _messages = [
      Message(
        id: '1',
        senderId: _selectedConversation!.participantId,
        receiverId: dataService.currentUser!.id,
        content: 'Hi John! Thanks for connecting. I\'d love to discuss potential investment opportunities for GreenEnergy Solutions.',
        timestamp: DateTime.now().subtract(Duration(hours: 2)),
        isRead: true,
        senderName: _selectedConversation!.participantName,
        senderImageUrl: _selectedConversation!.participantImageUrl,
      ),
      Message(
        id: '2',
        senderId: dataService.currentUser!.id,
        receiverId: _selectedConversation!.participantId,
        content: 'Hello Michael! I\'m very interested in your sustainable energy solutions. Could you share more details about your current progress and funding goals?',
        timestamp: DateTime.now().subtract(Duration(hours: 1, minutes: 30)),
        isRead: true,
        senderName: dataService.currentUser!.name,
        senderImageUrl: dataService.currentUser!.profileImageUrl,
      ),
      Message(
        id: '3',
        senderId: _selectedConversation!.participantId,
        receiverId: dataService.currentUser!.id,
        content: _selectedConversation!.lastMessage.content,
        timestamp: _selectedConversation!.lastMessage.timestamp,
        isRead: false,
        senderName: _selectedConversation!.participantName,
        senderImageUrl: _selectedConversation!.participantImageUrl,
      ),
    ];
  }
  
  void _sendMessage() {
    final content = _messageController.text.trim();
    if (content.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Please enter a message')),
      );
      return;
    }
    
    final dataService = Provider.of<StaticDataService>(context, listen: false);
    final newMessage = Message(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      senderId: dataService.currentUser!.id,
      receiverId: _selectedConversation!.participantId,
      content: content,
      timestamp: DateTime.now(),
      isRead: true,
      senderName: dataService.currentUser!.name,
      senderImageUrl: dataService.currentUser!.profileImageUrl,
    );
    
    setState(() {
      _messages.add(newMessage);
      _messageController.clear();
    });
    
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _messageScrollController.animateTo(
        _messageScrollController.position.maxScrollExtent,
        duration: Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    });
    
    dataService.sendMessage(_selectedConversation!.id, content);
  }
}