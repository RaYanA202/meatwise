/// Nama tabel & DDL SQLite MeatWise (5 tabel relasional).
abstract final class DbTables {
  static const String animals = 'animals';
  static const String cuts = 'cuts';
  static const String recipes = 'recipes';
  static const String favorites = 'favorites';
  static const String shoppingItems = 'shopping_items';
}

abstract final class DbSchema {
  static const List<String> createStatements = [
    '''
    CREATE TABLE ${DbTables.animals} (
      id            TEXT PRIMARY KEY,
      name          TEXT NOT NULL,
      category      TEXT NOT NULL,
      cut_count     INTEGER NOT NULL,
      recipe_count  INTEGER NOT NULL,
      cuts_preview  TEXT NOT NULL,
      image_asset   TEXT NOT NULL
    )
    ''',
    '''
    CREATE TABLE ${DbTables.cuts} (
      id           TEXT PRIMARY KEY,
      animal_id    TEXT NOT NULL REFERENCES ${DbTables.animals}(id) ON DELETE CASCADE,
      name         TEXT NOT NULL,
      badge        TEXT NOT NULL,
      description  TEXT NOT NULL,
      hotspot_x    REAL NOT NULL,
      hotspot_y    REAL NOT NULL
    )
    ''',
    '''
    CREATE TABLE ${DbTables.recipes} (
      id                TEXT PRIMARY KEY,
      cut_id            TEXT NOT NULL REFERENCES ${DbTables.cuts}(id) ON DELETE CASCADE,
      animal_id         TEXT NOT NULL REFERENCES ${DbTables.animals}(id) ON DELETE CASCADE,
      code              TEXT NOT NULL UNIQUE,
      title             TEXT NOT NULL,
      duration_minutes  INTEGER NOT NULL,
      difficulty        TEXT NOT NULL,
      servings          INTEGER NOT NULL,
      ingredients_json  TEXT NOT NULL,
      steps_json        TEXT NOT NULL,
      chef_tip          TEXT NOT NULL,
      image_asset       TEXT NOT NULL
    )
    ''',
    '''
    CREATE TABLE ${DbTables.favorites} (
      recipe_id   TEXT PRIMARY KEY REFERENCES ${DbTables.recipes}(id) ON DELETE CASCADE,
      created_at  TEXT NOT NULL
    )
    ''',
    '''
    CREATE TABLE ${DbTables.shoppingItems} (
      id              INTEGER PRIMARY KEY AUTOINCREMENT,
      recipe_id       TEXT NULL REFERENCES ${DbTables.recipes}(id) ON DELETE SET NULL,
      recipe_title    TEXT,
      servings_label  TEXT,
      item_text       TEXT NOT NULL,
      is_checked      INTEGER NOT NULL DEFAULT 0,
      created_at      TEXT NOT NULL
    )
    ''',
    'CREATE INDEX idx_cuts_animal ON ${DbTables.cuts}(animal_id)',
    'CREATE INDEX idx_recipes_cut ON ${DbTables.recipes}(cut_id)',
    'CREATE INDEX idx_recipes_animal ON ${DbTables.recipes}(animal_id)',
    'CREATE INDEX idx_shopping_recipe ON ${DbTables.shoppingItems}(recipe_id)',
  ];
}
