import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ChatHistoryService {
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  static final FirebaseAuth _auth = FirebaseAuth.instance;

  static String get _userId => _auth.currentUser?.uid ?? 'guest';

  // Save chat history to Firestore
  static Future<void> saveHistory(
      Map<String, List<Map<String, String>>> history) async {
    try {
      if (_auth.currentUser == null) {
        print('User not authenticated. Cannot save history to Firestore.');
        return;
      }

      final userDocRef = _firestore.collection('users').doc(_userId);

      // Convert history to a format suitable for Firestore
      Map<String, dynamic> historyData = {};
      history.forEach((personaKey, messages) {
        historyData[personaKey] = messages;
      });

      await userDocRef.set({
        'chatHistory': historyData,
        'lastUpdated': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
    } catch (e) {
      print('Error saving chat history: $e');
    }
  }

  // Load chat history from Firestore
  static Future<Map<String, List<Map<String, String>>>> loadHistory() async {
    try {
      if (_auth.currentUser == null) {
        print('User not authenticated. Cannot load history from Firestore.');
        return {};
      }

      final userDocRef = _firestore.collection('users').doc(_userId);
      final docSnapshot = await userDocRef.get();

      if (!docSnapshot.exists) {
        return {};
      }

      final data = docSnapshot.data();
      if (data == null || !data.containsKey('chatHistory')) {
        return {};
      }

      final chatHistory = data['chatHistory'] as Map<String, dynamic>? ?? {};
      Map<String, List<Map<String, String>>> history = {};

      chatHistory.forEach((personaKey, messages) {
        if (messages is List) {
          history[personaKey] = messages.map((msg) {
            final msgMap = msg as Map<String, dynamic>;
            return {
              'role': msgMap['role']?.toString() ?? '',
              'text': msgMap['text']?.toString() ?? msgMap['content']?.toString() ?? '',
            };
          }).toList();
        }
      });

      return history;
    } catch (e) {
      print('Error loading chat history: $e');
      return {};
    }
  }

  // Add a new chat message
  static Future<void> addMessage(
      String personaKey, String role, String message) async {
    try {
      if (_auth.currentUser == null) {
        print('User not authenticated. Cannot add message.');
        return;
      }

      // Load existing history, add new message, then save
      final history = await loadHistory();
      if (!history.containsKey(personaKey)) {
        history[personaKey] = [];
      }
      history[personaKey]!.add({'role': role, 'text': message});
      await saveHistory(history);
    } catch (e) {
      print('Error adding message: $e');
    }
  }

  // Clear chat history for a specific persona
  static Future<void> clearPersonaHistory(String personaKey) async {
    try {
      if (_auth.currentUser == null) {
        print('User not authenticated. Cannot clear history.');
        return;
      }

      final userDocRef = _firestore.collection('users').doc(_userId);
      await userDocRef.update({
        'chatHistory.$personaKey': FieldValue.delete(),
      });
    } catch (e) {
      print('Error clearing history: $e');
    }
  }

  // Delete all chat history
  static Future<void> deleteAllHistory() async {
    try {
      if (_auth.currentUser == null) {
        print('User not authenticated. Cannot delete history.');
        return;
      }

      final userDocRef = _firestore.collection('users').doc(_userId);
      await userDocRef.update({
        'chatHistory': {},
      });
    } catch (e) {
      print('Error deleting all history: $e');
    }
  }
}
