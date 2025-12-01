import 'package:flutter/foundation.dart';
import '../models/user.dart';
import '../models/startup.dart';
import '../models/message.dart';
import '../models/feed_post.dart';
import '../models/connection_request.dart';

class StaticDataService with ChangeNotifier {
  List<Startup> _startups = [];
  List<FeedPost> _feedPosts = [];
  List<ConnectionRequest> _connectionRequests = [];
  List<Conversation> _conversations = [];
  User? _currentUser;
  String _searchQuery = '';
  List<String> _activeFilters = [];
  
  List<Startup> get startups => _searchQuery.isEmpty 
      ? _startups 
      : _startups.where((s) => s.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          s.industry.toLowerCase().contains(_searchQuery.toLowerCase())).toList();
          
  List<Startup> get trendingStartups => _startups.where((s) => s.isTrending).toList();
  List<FeedPost> get feedPosts => _feedPosts;
  List<ConnectionRequest> get incomingRequests => 
      _connectionRequests.where((r) => r.receiverId == _currentUser?.id && r.status == 'pending').toList();
  List<ConnectionRequest> get outgoingRequests => 
      _connectionRequests.where((r) => r.senderId == _currentUser?.id && r.status == 'pending').toList();
  List<Conversation> get conversations => _conversations;
  User? get currentUser => _currentUser;
  int get notificationCount => incomingRequests.length + _conversations.fold(0, (sum, c) => sum + c.unreadCount);
  
  StaticDataService() {
    _initializeData();
  }
  
  void _initializeData() {
    _currentUser = User(
      id: 'current_user',
      name: 'John Doe',
      email: 'john.doe@example.com',
      bio: 'Experienced investor looking for innovative startups in AI and fintech.',
      industry: 'Technology',
      profileImageUrl: 'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=150',
      userType: 'investor',
      investmentCriteria: ['AI/ML', 'Fintech', 'Healthcare', 'SaaS'],
      fundingNeeds: '',
      isOnline: true,
    );
    
    _startups = [
      Startup(
        id: '1',
        name: 'TechFlow AI',
        description: 'Revolutionary AI platform for automated workflow optimization',
        industry: 'Technology',
        stage: 'Series A',
        fundingGoal: r'$2M',
        imageUrl: 'https://images.unsplash.com/photo-1551434678-e076c223a692?w=300',
        tags: ['AI', 'Automation', 'SaaS'],
        rating: 4.8,
        followers: 1250,
        founderId: 'founder1',
        founderName: 'Sarah Chen',
        createdAt: DateTime.now().subtract(Duration(days: 30)),
        isTrending: true,
      ),
      Startup(
        id: '2',
        name: 'GreenEnergy Solutions',
        description: 'Sustainable energy solutions for residential and commercial use',
        industry: 'Energy',
        stage: 'Seed',
        fundingGoal: r'$500K',
        imageUrl: 'https://images.unsplash.com/photo-1466611653911-95081537e5b7?w=300',
        tags: ['Clean Energy', 'Sustainability'],
        rating: 4.5,
        followers: 890,
        founderId: 'founder2',
        founderName: 'Michael Rodriguez',
        createdAt: DateTime.now().subtract(Duration(days: 15)),
        isTrending: true,
      ),
      Startup(
        id: '3',
        name: 'HealthTrack Pro',
        description: 'Advanced health monitoring and analytics platform',
        industry: 'Healthcare',
        stage: 'Pre-Seed',
        fundingGoal: r'$250K',
        imageUrl: 'https://images.unsplash.com/photo-1576091160399-112ba8d25d1f?w=300',
        tags: ['Healthcare', 'Analytics', 'Mobile'],
        rating: 4.2,
        followers: 567,
        founderId: 'founder3',
        founderName: 'Dr. Emily Watson',
        createdAt: DateTime.now().subtract(Duration(days: 45)),
        isTrending: false,
      ),
    ];
    
    _feedPosts = [
      FeedPost(
        id: '1',
        authorId: 'founder1',
        authorName: 'Sarah Chen',
        authorImageUrl: 'https://images.unsplash.com/photo-1494790108755-2616b612b786?w=150',
        content: 'Excited to announce our latest AI breakthrough! We\'ve achieved 95% accuracy in workflow prediction.',
        imageUrl: 'https://images.unsplash.com/photo-1620712943543-bcc4688e7485?w=400',
        timestamp: DateTime.now().subtract(Duration(hours: 2)),
        likes: 245,
        comments: 18,
        isLiked: false,
        postType: 'update',
      ),
      FeedPost(
        id: '2',
        authorId: 'founder2',
        authorName: 'Michael Rodriguez',
        authorImageUrl: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=150',
        content: 'Looking for strategic investors who share our vision for a sustainable future. Let\'s connect!',
        timestamp: DateTime.now().subtract(Duration(hours: 5)),
        likes: 156,
        comments: 12,
        isLiked: true,
        postType: 'funding',
      ),
      FeedPost(
        id: '3',
        authorId: 'investor1',
        authorName: 'David Park',
        authorImageUrl: 'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=150',
        content: 'The healthcare tech sector is showing incredible potential. Actively seeking promising startups in this space.',
        timestamp: DateTime.now().subtract(Duration(hours: 8)),
        likes: 89,
        comments: 7,
        isLiked: false,
        postType: 'investment',
      ),
    ];
    
    _connectionRequests = [
      ConnectionRequest(
        id: '1',
        senderId: 'founder1',
        receiverId: 'current_user',
        senderName: 'Sarah Chen',
        senderImageUrl: 'https://images.unsplash.com/photo-1494790108755-2616b612b786?w=150',
        senderBio: 'CEO & Founder of TechFlow AI',
        senderIndustry: 'Technology',
        message: 'Hi John! I\'d love to connect and discuss potential investment opportunities for TechFlow AI.',
        timestamp: DateTime.now().subtract(Duration(days: 1)),
        status: 'pending',
        requestType: 'incoming',
      ),
      ConnectionRequest(
        id: '2',
        senderId: 'current_user',
        receiverId: 'founder3',
        senderName: 'John Doe',
        senderImageUrl: 'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=150',
        senderBio: 'Experienced investor',
        senderIndustry: 'Technology',
        message: 'Interested in learning more about HealthTrack Pro. Would love to schedule a call.',
        timestamp: DateTime.now().subtract(Duration(hours: 12)),
        status: 'pending',
        requestType: 'outgoing',
      ),
    ];
    
    _conversations = [
      Conversation(
        id: '1',
        participantId: 'founder2',
        participantName: 'Michael Rodriguez',
        participantImageUrl: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=150',
        lastMessage: Message(
          id: '1',
          senderId: 'founder2',
          receiverId: 'current_user',
          content: 'Thanks for connecting! When would be a good time to discuss the investment terms?',
          timestamp: DateTime.now().subtract(Duration(minutes: 30)),
          isRead: false,
          senderName: 'Michael Rodriguez',
          senderImageUrl: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=150',
        ),
        unreadCount: 1,
        isOnline: true,
      ),
    ];
  }
  
  void updateSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }
  
  void acceptConnectionRequest(String requestId) {
    final index = _connectionRequests.indexWhere((r) => r.id == requestId);
    if (index != -1) {
      _connectionRequests.removeAt(index);
      notifyListeners();
    }
  }
  
  void declineConnectionRequest(String requestId) {
    final index = _connectionRequests.indexWhere((r) => r.id == requestId);
    if (index != -1) {
      _connectionRequests.removeAt(index);
      notifyListeners();
    }
  }
  
  void sendMessage(String conversationId, String content) {
    notifyListeners();
  }
  
  void updateProfile(User updatedUser) {
    _currentUser = updatedUser;
    notifyListeners();
  }
  
  void toggleLike(String postId) {
    final index = _feedPosts.indexWhere((p) => p.id == postId);
    if (index != -1) {
      final post = _feedPosts[index];
      _feedPosts[index] = FeedPost(
        id: post.id,
        authorId: post.authorId,
        authorName: post.authorName,
        authorImageUrl: post.authorImageUrl,
        content: post.content,
        imageUrl: post.imageUrl,
        timestamp: post.timestamp,
        likes: post.isLiked ? post.likes - 1 : post.likes + 1,
        comments: post.comments,
        isLiked: !post.isLiked,
        postType: post.postType,
        additionalData: post.additionalData,
      );
      notifyListeners();
    }
  }
}