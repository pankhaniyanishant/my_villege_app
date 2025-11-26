import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:my_village/models/admin/news_model.dart';
import 'package:my_village/models/admin/content_model.dart';
import 'package:my_village/models/admin/event_model.dart';

class AdminService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // ===== NEWS & ANNOUNCEMENTS =====
  Future<void> createNews(NewsModel news) async {
    try {
      await _firestore.collection('news_announcements').doc(news.id).set(news.toMap());
    } catch (e) {
      throw 'Failed to create news: $e';
    }
  }

  Future<void> updateNews(NewsModel news) async {
    try {
      await _firestore.collection('news_announcements').doc(news.id).update(news.toMap());
    } catch (e) {
      throw 'Failed to update news: $e';
    }
  }

  Future<void> deleteNews(String newsId) async {
    try {
      await _firestore.collection('news_announcements').doc(newsId).delete();
    } catch (e) {
      throw 'Failed to delete news: $e';
    }
  }

  Future<List<NewsModel>> getNews() async {
    try {
      final snapshot = await _firestore.collection('news_announcements').get();
      return snapshot.docs.map((doc) => NewsModel.fromMap(doc.data(), doc.id)).toList();
    } catch (e) {
      throw 'Failed to fetch news: $e';
    }
  }

  // ===== EDUCATION =====
  Future<void> createEducation(ContentModel content) async {
    try {
      await _firestore.collection('education').doc(content.id).set(content.toMap());
    } catch (e) {
      throw 'Failed to create education content: $e';
    }
  }

  Future<void> updateEducation(ContentModel content) async {
    try {
      await _firestore.collection('education').doc(content.id).update(content.toMap());
    } catch (e) {
      throw 'Failed to update education content: $e';
    }
  }

  Future<void> deleteEducation(String contentId) async {
    try {
      await _firestore.collection('education').doc(contentId).delete();
    } catch (e) {
      throw 'Failed to delete education content: $e';
    }
  }

  Future<List<ContentModel>> getEducation() async {
    try {
      final snapshot = await _firestore.collection('education').get();
      return snapshot.docs.map((doc) => ContentModel.fromMap(doc.data(), doc.id)).toList();
    } catch (e) {
      throw 'Failed to fetch education content: $e';
    }
  }

  // ===== HEALTH/EMERGENCY =====
  Future<void> createHealth(ContentModel content) async {
    try {
      await _firestore.collection('emergency_health').doc(content.id).set(content.toMap());
    } catch (e) {
      throw 'Failed to create health content: $e';
    }
  }

  Future<void> updateHealth(ContentModel content) async {
    try {
      await _firestore.collection('emergency_health').doc(content.id).update(content.toMap());
    } catch (e) {
      throw 'Failed to update health content: $e';
    }
  }

  Future<void> deleteHealth(String contentId) async {
    try {
      await _firestore.collection('emergency_health').doc(contentId).delete();
    } catch (e) {
      throw 'Failed to delete health content: $e';
    }
  }

  Future<List<ContentModel>> getHealth() async {
    try {
      final snapshot = await _firestore.collection('emergency_health').get();
      return snapshot.docs.map((doc) => ContentModel.fromMap(doc.data(), doc.id)).toList();
    } catch (e) {
      throw 'Failed to fetch health content: $e';
    }
  }

  // ===== JOBS & BUSINESS =====
  Future<void> createJobBusiness(ContentModel content) async {
    try {
      await _firestore.collection('jobs_business').doc(content.id).set(content.toMap());
    } catch (e) {
      throw 'Failed to create job/business: $e';
    }
  }

  Future<void> updateJobBusiness(ContentModel content) async {
    try {
      await _firestore.collection('jobs_business').doc(content.id).update(content.toMap());
    } catch (e) {
      throw 'Failed to update job/business: $e';
    }
  }

  Future<void> deleteJobBusiness(String contentId) async {
    try {
      await _firestore.collection('jobs_business').doc(contentId).delete();
    } catch (e) {
      throw 'Failed to delete job/business: $e';
    }
  }

  Future<List<ContentModel>> getJobBusiness() async {
    try {
      final snapshot = await _firestore.collection('jobs_business').get();
      return snapshot.docs.map((doc) => ContentModel.fromMap(doc.data(), doc.id)).toList();
    } catch (e) {
      throw 'Failed to fetch jobs/business: $e';
    }
  }

  // ===== AGRICULTURE =====
  Future<void> createAgriculture(ContentModel content) async {
    try {
      await _firestore.collection('agriculture').doc(content.id).set(content.toMap());
    } catch (e) {
      throw 'Failed to create agriculture content: $e';
    }
  }

  Future<void> updateAgriculture(ContentModel content) async {
    try {
      await _firestore.collection('agriculture').doc(content.id).update(content.toMap());
    } catch (e) {
      throw 'Failed to update agriculture content: $e';
    }
  }

  Future<void> deleteAgriculture(String contentId) async {
    try {
      await _firestore.collection('agriculture').doc(contentId).delete();
    } catch (e) {
      throw 'Failed to delete agriculture content: $e';
    }
  }

  Future<List<ContentModel>> getAgriculture() async {
    try {
      final snapshot = await _firestore.collection('agriculture').get();
      return snapshot.docs.map((doc) => ContentModel.fromMap(doc.data(), doc.id)).toList();
    } catch (e) {
      throw 'Failed to fetch agriculture content: $e';
    }
  }

  // ===== SERVICES =====
  Future<void> createService(ContentModel content) async {
    try {
      await _firestore.collection('services').doc(content.id).set(content.toMap());
    } catch (e) {
      throw 'Failed to create service: $e';
    }
  }

  Future<void> updateService(ContentModel content) async {
    try {
      await _firestore.collection('services').doc(content.id).update(content.toMap());
    } catch (e) {
      throw 'Failed to update service: $e';
    }
  }

  Future<void> deleteService(String contentId) async {
    try {
      await _firestore.collection('services').doc(contentId).delete();
    } catch (e) {
      throw 'Failed to delete service: $e';
    }
  }

  Future<List<ContentModel>> getServices() async {
    try {
      final snapshot = await _firestore.collection('services').get();
      return snapshot.docs.map((doc) => ContentModel.fromMap(doc.data(), doc.id)).toList();
    } catch (e) {
      throw 'Failed to fetch services: $e';
    }
  }

  // ===== EVENTS =====
  Future<void> createEvent(EventModel event) async {
    try {
      await _firestore.collection('events').doc(event.id).set(event.toMap());
    } catch (e) {
      throw 'Failed to create event: $e';
    }
  }

  Future<void> updateEvent(EventModel event) async {
    try {
      await _firestore.collection('events').doc(event.id).update(event.toMap());
    } catch (e) {
      throw 'Failed to update event: $e';
    }
  }

  Future<void> deleteEvent(String eventId) async {
    try {
      await _firestore.collection('events').doc(eventId).delete();
    } catch (e) {
      throw 'Failed to delete event: $e';
    }
  }

  Future<List<EventModel>> getEvents() async {
    try {
      final snapshot = await _firestore.collection('events').get();
      return snapshot.docs.map((doc) => EventModel.fromMap(doc.data(), doc.id)).toList();
    } catch (e) {
      throw 'Failed to fetch events: $e';
    }
  }
}
