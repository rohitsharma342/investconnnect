import 'package:flutter/foundation.dart';
import '../models/user_model.dart';
import '../models/startup_model.dart';
import '../models/message_model.dart';
import '../models/connection_request_model.dart';

class DataController extends ChangeNotifier {
  List<UserModel> _users = [];
  List<StartupModel> _startups = [];
  List<ConversationModel> _conversations = [];
  List<ConnectionRequestModel> _connectionRequests = [];
  List<MessageModel> _messages = [];
  UserModel? _currentUser;
  String _searchQuery = '';
  String _selectedFilter = 'All';
  bool _isLoading = false;

  List<UserModel> get users => _users;
  List<StartupModel> get startups => _startups;
  List<ConversationModel> get conversations => _conversations;
  List<ConnectionRequestModel> get connectionRequests => _connectionRequests;
  List<MessageModel> get messages => _messages;
  UserModel? get currentUser => _currentUser;
  String get searchQuery => _searchQuery;
  String get selectedFilter => _selectedFilter;
  bool get isLoading => _isLoading;

  List<StartupModel> get trendingStartups =>
      _startups.where((startup) => startup.isTrending).toList();

  List<StartupModel> get filteredStartups {
    var filtered = _startups;
    
    if (_searchQuery.isNotEmpty) {
      filtered = filtered.where((startup) =>
          startup.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          startup.industry.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          startup.tags.any((tag) => tag.toLowerCase().contains(_searchQuery.toLowerCase()))
      ).toList();
    }
    
    if (_selectedFilter != 'All') {
      filtered = filtered.where((startup) => startup.industry == _selectedFilter).toList();
    }
    
    return filtered;
  }

  List<ConnectionRequestModel> get incomingRequests =>
      _connectionRequests.where((req) => req.toUserId == _currentUser?.id && req.status == 'pending').toList();

  List<ConnectionRequestModel> get outgoingRequests =>
      _connectionRequests.where((req) => req.fromUserId == _currentUser?.id && req.status == 'pending').toList();

  int get unreadMessageCount => _conversations.fold(0, (sum, conv) => sum + conv.unreadCount);
  int get pendingRequestCount => incomingRequests.length;

  DataController() {
    _initializeData();
  }

  void _initializeData() {
    _isLoading = true;
    notifyListeners();

    _currentUser = UserModel(
      id: '1',
      name: 'John Smith',
      email: 'john@example.com',
      profileImage: 'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=400',
      bio: 'Serial entrepreneur and angel investor with 10+ years of experience in tech startups.',
      userType: 'investor',
      industry: 'Technology',
      location: 'San Francisco, CA',
      interests: ['AI/ML', 'FinTech', 'SaaS'],
      investmentRange: '\$100K - \$500K',
      isOnline: true,
      lastSeen: DateTime.now(),
    );

    _users = [
      _currentUser!,
      UserModel(
        id: '2',
        name: 'Sarah Johnson',
        email: 'sarah@techstartup.com',
        profileImage: 'https://images.unsplash.com/photo-1494790108755-2616b612b5b4?w=400',
        bio: 'CEO of AI-powered healthcare startup seeking Series A funding.',
        userType: 'startup',
        industry: 'Healthcare',
        location: 'New York, NY',
        interests: ['Healthcare', 'AI', 'Medical Devices'],
        investmentRange: '\$1M+',
        isOnline: true,
        lastSeen: DateTime.now().subtract(const Duration(minutes: 5)),
      ),
      UserModel(
        id: '3',
        name: 'Michael Chen',
        email: 'michael@fintech.com',
        profileImage: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=400',
        bio: 'Building the future of digital payments and financial inclusion.',
        userType: 'startup',
        industry: 'Finance',
        location: 'Austin, TX',
        interests: ['FinTech', 'Blockchain', 'Payments'],
        investmentRange: '\$500K - \$1M',
        isOnline: false,
        lastSeen: DateTime.now().subtract(const Duration(hours: 2)),
      ),
    ];

    _startups = [
      StartupModel(
        id: '1',
        name: 'MedAI Solutions',
        description: 'AI-powered diagnostic platform that helps doctors make faster, more accurate diagnoses using machine learning algorithms.',
        logo: 'https://images.unsplash.com/photo-1559757148-5c350d0d3c56?w=400',
        industry: 'Healthcare',
        location: 'New York, NY',
        fundingStage: 'Series A',
        fundingAmount: '\$2M',
        tags: ['AI', 'Healthcare', 'Diagnostics'],
        founder: _users[1],
        employeeCount: 15,
        foundedDate: DateTime(2022, 1, 15),
        isTrending: true,
        rating: 4.8,
      ),
      StartupModel(
        id: '2',
        name: 'PayFlow',
        description: 'Next-generation payment processing platform for small businesses with integrated financial management tools.',
        logo: 'https://images.unsplash.com/photo-1554224155-8d04cb21cd6c?w=400',
        industry: 'Finance',
        location: 'Austin, TX',
        fundingStage: 'Seed',
        fundingAmount: '\$500K',
        tags: ['FinTech', 'Payments', 'SaaS'],
        founder: _users[2],
        employeeCount: 8,
        foundedDate: DateTime(2023, 3, 10),
        isTrending: true,
        rating: 4.5,
      ),
      StartupModel(
        id: '3',
        name: 'EcoTech Solutions',
        description: 'Sustainable technology solutions for renewable energy management and environmental monitoring.',
        logo: 'https://images.unsplash.com/photo-1497435334941-8c899ee9e8e9?w=400',
        industry: 'Energy',
        location: 'Seattle, WA',
        fundingStage: 'Pre-Seed',
        fundingAmount: '\$250K',
        tags: ['CleanTech', 'IoT', 'Sustainability'],
        founder: _users[1],
        employeeCount: 5,
        foundedDate: DateTime(2023, 6, 20),
        isTrending: false,
        rating: 4.2,
      ),
    ];

    _conversations = [
      ConversationModel(
        id: '1',
        participants: ['1', '2'],
        lastMessage: MessageModel(
          id: '1',
          conversationId: '1',
          senderId: '2',
          receiverId: '1',
          content: 'Thanks for your interest in MedAI! I\'d love to discuss our Series A round.',
          timestamp: DateTime.now().subtract(const Duration(hours: 1)),
          isRead: false,
        ),
        unreadCount: 2,
        lastActivity: DateTime.now().subtract(const Duration(hours: 1)),
        otherUser: _users[1],
      ),
      ConversationModel(
        id: '2',
        participants: ['1', '3'],
        lastMessage: MessageModel(
          id: '2',
          conversationId: '2',
          senderId: '1',
          receiverId: '3',
          content: 'Your payment platform looks very promising. Let\'s schedule a call.',
          timestamp: DateTime.now().subtract(const Duration(days: 1)),
          isRead: true,
        ),
        unreadCount: 0,
        lastActivity: DateTime.now().subtract(const Duration(days: 1)),
        otherUser: _users[2],
      ),
    ];

    _messages = [
      MessageModel(
        id: '1',
        conversationId: '1',
        senderId: '1',
        receiverId: '2',
        content: 'Hi Sarah, I\'m very interested in MedAI Solutions. Could we discuss your funding round?',
        timestamp: DateTime.now().subtract(const Duration(hours: 2)),
        isRead: true,
      ),
      MessageModel(
        id: '2',
        conversationId: '1',
        senderId: '2',
        receiverId: '1',
        content: 'Thanks for your interest in MedAI! I\'d love to discuss our Series A round.',
        timestamp: DateTime.now().subtract(const Duration(hours: 1)),
        isRead: false,
      ),
      MessageModel(
        id: '3',
        conversationId: '2',
        senderId: '1',
        receiverId: '3',
        content: 'Your payment platform looks very promising. Let\'s schedule a call.',
        timestamp: DateTime.now().subtract(const Duration(days: 1)),
        isRead: true,
      ),
    ];

    _connectionRequests = [
      ConnectionRequestModel(
        id: '1',
        fromUserId: '2',
        toUserId: '1',
        status: 'pending',
        message: 'I\'d love to connect and discuss potential investment opportunities.',
        createdAt: DateTime.now().subtract(const Duration(hours: 3)),
        fromUser: _users[1],
        toUser: _users[0],
      ),
      ConnectionRequestModel(
        id: '2',
        fromUserId: '1',
        toUserId: '3',
        status: 'pending',
        message: 'Interested in learning more about PayFlow. Let\'s connect!',
        createdAt: DateTime.now().subtract(const Duration(days: 2)),
        fromUser: _users[0],
        toUser: _users[2],
      ),
    ];

    _isLoading = false;
    notifyListeners();
  }

  void updateSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void updateFilter(String filter) {
    _selectedFilter = filter;
    notifyListeners();
  }

  void acceptConnectionRequest(String requestId) {
    final index = _connectionRequests.indexWhere((req) => req.id == requestId);
    if (index != -1) {
      _connectionRequests[index] = ConnectionRequestModel(
        id: _connectionRequests[index].id,
        fromUserId: _connectionRequests[index].fromUserId,
        toUserId: _connectionRequests[index].toUserId,
        status: 'accepted',
        message: _connectionRequests[index].message,
        createdAt: _connectionRequests[index].createdAt,
        respondedAt: DateTime.now(),
        fromUser: _connectionRequests[index].fromUser,
        toUser: _connectionRequests[index].toUser,
      );
      notifyListeners();
    }
  }

  void declineConnectionRequest(String requestId) {
    final index = _connectionRequests.indexWhere((req) => req.id == requestId);
    if (index != -1) {
      _connectionRequests[index] = ConnectionRequestModel(
        id: _connectionRequests[index].id,
        fromUserId: _connectionRequests[index].fromUserId,
        toUserId: _connectionRequests[index].toUserId,
        status: 'declined',
        message: _connectionRequests[index].message,
        createdAt: _connectionRequests[index].createdAt,
        respondedAt: DateTime.now(),
        fromUser: _connectionRequests[index].fromUser,
        toUser: _connectionRequests[index].toUser,
      );
      notifyListeners();
    }
  }

  void sendMessage(String conversationId, String content) {
    final newMessage = MessageModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      conversationId: conversationId,
      senderId: _currentUser!.id,
      receiverId: _conversations.firstWhere((c) => c.id == conversationId).otherUser.id,
      content: content,
      timestamp: DateTime.now(),
      isRead: false,
    );
    
    _messages.add(newMessage);
    
    final convIndex = _conversations.indexWhere((c) => c.id == conversationId);
    if (convIndex != -1) {
      _conversations[convIndex] = ConversationModel(
        id: _conversations[convIndex].id,
        participants: _conversations[convIndex].participants,
        lastMessage: newMessage,
        unreadCount: _conversations[convIndex].unreadCount,
        lastActivity: DateTime.now(),
        otherUser: _conversations[convIndex].otherUser,
      );
    }
    
    notifyListeners();
  }

  List<MessageModel> getMessagesForConversation(String conversationId) {
    return _messages.where((m) => m.conversationId == conversationId).toList()
      ..sort((a, b) => a.timestamp.compareTo(b.timestamp));
  }

  void updateProfile(UserModel updatedUser) {
    _currentUser = updatedUser;
    final index = _users.indexWhere((u) => u.id == updatedUser.id);
    if (index != -1) {
      _users[index] = updatedUser;
    }
    notifyListeners();
  }
}