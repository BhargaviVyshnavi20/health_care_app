import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  FirestoreService._();
  static final FirestoreService instance = FirestoreService._();
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // User root
  DocumentReference<Map<String, dynamic>> userRef(String uid) => _db.collection('users').doc(uid);

  // Profile
  Future<void> saveUserProfile({required String uid, required Map<String, dynamic> data}) async {
    await userRef(uid).set({'profile': data}, SetOptions(merge: true));
  }

  Future<Map<String, dynamic>?> fetchUserProfile({required String uid}) async {
    final snap = await userRef(uid).get();
    return snap.data()?['profile'] as Map<String, dynamic>?;
  }

  // Emergency settings
  Future<void> saveEmergencySettings({required String uid, required Map<String, dynamic> data}) async {
    await userRef(uid).set({'emergencySettings': data}, SetOptions(merge: true));
  }

  Future<Map<String, dynamic>?> fetchEmergencySettings({required String uid}) async {
    final snap = await userRef(uid).get();
    return snap.data()?['emergencySettings'] as Map<String, dynamic>?;
  }

  // Reminders (subcollection)
  CollectionReference<Map<String, dynamic>> remindersCol(String uid) => userRef(uid).collection('reminders');

  Stream<QuerySnapshot<Map<String, dynamic>>> remindersStream(String uid) {
    return remindersCol(uid).orderBy('timeMinutes', descending: false).snapshots();
  }

  Future<void> addOrUpdateReminder({required String uid, String? id, required Map<String, dynamic> data}) async {
    if (id == null) {
      await remindersCol(uid).add(data);
    } else {
      await remindersCol(uid).doc(id).set(data, SetOptions(merge: true));
    }
  }

  Future<void> deleteReminder({required String uid, required String id}) async {
    await remindersCol(uid).doc(id).delete();
  }

  // Prescriptions
  CollectionReference<Map<String, dynamic>> prescriptionsCol(String uid) => userRef(uid).collection('prescriptions');

  Stream<QuerySnapshot<Map<String, dynamic>>> prescriptionsStream(String uid) {
    return prescriptionsCol(uid).orderBy('createdAt', descending: true).snapshots();
  }

  Future<void> addPrescription({required String uid, required Map<String, dynamic> data}) async {
    await prescriptionsCol(uid).add(data);
  }

  Future<void> deletePrescription({required String uid, required String id}) async {
    await prescriptionsCol(uid).doc(id).delete();
  }

  // Notifications
  CollectionReference<Map<String, dynamic>> notificationsCol(String uid) => userRef(uid).collection('notifications');

  Stream<QuerySnapshot<Map<String, dynamic>>> notificationsStream(String uid) {
    return notificationsCol(uid).orderBy('createdAt', descending: true).snapshots();
  }

  Future<void> addNotification({required String uid, required Map<String, dynamic> data}) async {
    await notificationsCol(uid).add(data);
  }

  // SOS events
  Future<void> addSosEvent({required String uid, required Map<String, dynamic> data}) async {
    await userRef(uid).collection('sosEvents').add(data);
    // Also create a notification entry
    await addNotification(uid: uid, data: {
      'title': 'SOS Activated',
      'message': 'Emergency SOS was activated',
      'type': 'sos',
      'createdAt': FieldValue.serverTimestamp(),
    });
  }
}


