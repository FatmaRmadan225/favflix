import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'favourite_states.dart';

class FavoriteCubit extends Cubit<FavoriteState> {
  FavoriteCubit() : super(FavoriteInitial());

  final _firestore = FirebaseFirestore.instance;

  void loadFavorites(String userEmail) {
    emit(FavoriteLoading());
    _firestore
        .collection('favorites')
        .where('userEmail', isEqualTo: userEmail)
        .snapshots()
        .listen((snapshot) {
      final favs = snapshot.docs
          .map((doc) => {...doc.data(), 'id': doc.id})
          .toList();
      emit(FavoriteLoaded(favs));
    }, onError: (e) {
      emit(FavoriteError(e.toString()));
    });
  }

  Future<void> addToFavorite(
    String movieId,
    String userEmail,
    String title,
    String posterPath,
  ) async {
    await _firestore.collection('favorites').doc('$userEmail-$movieId').set({
      'movieId': movieId,
      'userEmail': userEmail,
      'title': title,
      'posterPath': posterPath,
    });
    emit(FavoriteAdded());
  }

  Future<void> removeFromFavorite(
    String movieId,
    String userEmail,
  ) async {
    await _firestore.collection('favorites').doc('$userEmail-$movieId').delete();
    emit(FavoriteRemoved());
  }

  /// دالة للتحقق إذا كان الفيلم مضاف للمفضلة
  Future<bool> isFavorite(String movieId, String userEmail) async {
    final doc =
        await _firestore.collection('favorites').doc('$userEmail-$movieId').get();
    return doc.exists;
  }
}
