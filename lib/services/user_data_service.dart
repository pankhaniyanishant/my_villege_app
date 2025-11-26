import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:my_village/models/admin/news_model.dart';
import 'package:my_village/models/admin/content_model.dart';
import 'package:my_village/models/admin/event_model.dart';

class UserDataService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // ===== NEWS & ANNOUNCEMENTS =====
  Future<List<NewsModel>> getNews() async {
    try {
      final snapshot = await _firestore.collection('news_announcements').get();
      final newsList = snapshot.docs.map((doc) => NewsModel.fromMap(doc.data(), doc.id)).toList();
      // Sort by createdAt on client side
      newsList.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      return newsList;
    } catch (e) {
      throw 'Failed to fetch news: $e';
    }
  }

  Future<List<NewsModel>> getAnnouncements() async {
    try {
      final snapshot = await _firestore.collection('news_announcements').get();
      final allNews = snapshot.docs.map((doc) => NewsModel.fromMap(doc.data(), doc.id)).toList();
      // Sort by createdAt on client side
      allNews.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      return allNews;
    } catch (e) {
      throw 'Failed to fetch announcements: $e';
    }
  }

  // ===== EDUCATION =====
  Future<List<ContentModel>> getEducation() async {
    try {
      final snapshot = await _firestore.collection('education').get();
      final items = snapshot.docs.map((doc) => ContentModel.fromMap(doc.data(), doc.id)).toList();
      // Sort by createdAt on client side
      items.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      return items;
    } catch (e) {
      throw 'Failed to fetch education content: $e';
    }
  }

  // ===== HEALTH/EMERGENCY =====
  Future<List<ContentModel>> getHealth() async {
    try {
      final snapshot = await _firestore.collection('emergency_health').get();
      final items = snapshot.docs.map((doc) => ContentModel.fromMap(doc.data(), doc.id)).toList();
      // Sort by createdAt on client side
      items.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      return items;
    } catch (e) {
      throw 'Failed to fetch health content: $e';
    }
  }

  // ===== JOBS & BUSINESS =====
  Future<List<ContentModel>> getJobsBusiness() async {
    try {
      final snapshot = await _firestore.collection('jobs_business').get();
      final items = snapshot.docs.map((doc) => ContentModel.fromMap(doc.data(), doc.id)).toList();
      // Sort by createdAt on client side
      items.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      return items;
    } catch (e) {
      throw 'Failed to fetch jobs/business: $e';
    }
  }

  // ===== AGRICULTURE =====
  Future<List<ContentModel>> getAgriculture() async {
    try {
      final snapshot = await _firestore.collection('agriculture').get();
      final items = snapshot.docs.map((doc) => ContentModel.fromMap(doc.data(), doc.id)).toList();
      // Sort by createdAt on client side
      items.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      return items;
    } catch (e) {
      throw 'Failed to fetch agriculture content: $e';
    }
  }

  // ===== SERVICES =====
  Future<List<ContentModel>> getServices() async {
    try {
      final snapshot = await _firestore.collection('services').get();
      final items = snapshot.docs.map((doc) => ContentModel.fromMap(doc.data(), doc.id)).toList();
      // Sort by createdAt on client side
      items.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      return items;
    } catch (e) {
      throw 'Failed to fetch services: $e';
    }
  }

  // ===== EVENTS =====
  Future<List<EventModel>> getEvents() async {
    try {
      final snapshot = await _firestore.collection('events').get();
      final allEvents = snapshot.docs.map((doc) => EventModel.fromMap(doc.data(), doc.id)).toList();
      // Sort by eventDate on client side
      allEvents.sort((a, b) => a.eventDate.compareTo(b.eventDate));
      // Filter to only future events on client side
      final now = DateTime.now();
      return allEvents.where((event) => event.eventDate.isAfter(now)).toList();
    } catch (e) {
      throw 'Failed to fetch events: $e';
    }
  }
}
