import '../error/error_mapper.dart';
import '../error/result.dart';
import 'synced_collection.dart';
import 'syncable.dart';

/// واجهة مشتركة لكل الـ repositories اللي بتخزّن كيان واحد محلياً وتزامنه.
abstract interface class EntityRepository<E> implements Syncable {
  Stream<List<E>> watch(String uid);
  List<E> readAll(String uid);
  E? find(String id);
  Future<Result<void>> save(E entity);
  Future<Result<void>> delete(String id);
  Future<Result<void>> deleteWhere(String uid, bool Function(E) test);
}

/// تنفيذ عام فوق [SyncedCollection] (M هو الموديل المخزّن، E هو الـ entity).
abstract class LocalFirstRepository<M extends E, E>
    implements EntityRepository<E> {
  LocalFirstRepository(this.collection);

  final SyncedCollection<M> collection;

  M toModel(E entity);

  @override
  Stream<List<E>> watch(String uid) => collection.watch(uid);

  @override
  List<E> readAll(String uid) => collection.readAll(uid);

  @override
  E? find(String id) => collection.find(id);

  @override
  Future<Result<void>> save(E entity) =>
      _guard(() => collection.save(toModel(entity)));

  @override
  Future<Result<void>> delete(String id) => _guard(() => collection.delete(id));

  @override
  Future<Result<void>> deleteWhere(String uid, bool Function(E) test) =>
      _guard(() => collection.deleteWhere(uid, test));

  @override
  Future<bool> sync(String uid) => collection.sync(uid);

  @override
  int pendingCount(String uid) => collection.pendingCount(uid);

  @override
  Stream<void> get changes => collection.changes;

  Future<Result<void>> _guard(Future<void> Function() action) async {
    try {
      await action();
      return const Ok<void>(null);
    } catch (e) {
      return Err<void>(mapExceptionToFailure(e));
    }
  }
}
