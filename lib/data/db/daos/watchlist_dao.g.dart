// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'watchlist_dao.dart';

// ignore_for_file: type=lint
mixin _$WatchlistDaoMixin on DatabaseAccessor<AppDatabase> {
  $WatchlistTable get watchlist => attachedDatabase.watchlist;
  WatchlistDaoManager get managers => WatchlistDaoManager(this);
}

class WatchlistDaoManager {
  final _$WatchlistDaoMixin _db;
  WatchlistDaoManager(this._db);
  $$WatchlistTableTableManager get watchlist =>
      $$WatchlistTableTableManager(_db.attachedDatabase, _db.watchlist);
}
