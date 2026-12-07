/// أي repository بيتزامن مع Firestore.
abstract interface class Syncable {
  /// بيبعت التغييرات المعلّقة وبعدين بيسحب الجديد.
  /// true = في اتصال والمزامنة تمت، false = أوفلاين.
  Future<bool> sync(String uid);

  /// عدد التغييرات المحلية اللي لسه ما اتأكدتش في Firestore.
  int pendingCount(String uid);

  /// بيطلّع حدث كل ما البيانات المحلية تتغير.
  Stream<void> get changes;
}
