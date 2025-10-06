
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:food_delivery/models/resturant.dart';

class FirestoreDb {
  Resturant rest = Resturant();

  final CollectionReference orders =
      FirebaseFirestore.instance.collection('orders');

  Future<void> saveOrderToDb(String receipt) async {
    await orders.add(
        {'date': DateTime.now(), 'order': receipt, 'location': rest.location});
  }
}