CREATE TABLE recipe_category (
  recipe_category id INTEGER PRIMARY KEY, 
  recipe_category_name TEXT NOT NULL
);

CREATE TABLE recipe (
  recipe_id INTEGER PRIMARY KEY,
  recipe_name TEXT NOT NULL,
  preparation_time INTEGER,
  recipe_instructions TEXT,
  service_count INTEGER, 
  recipe_category_id INTEGER,
  FOREIGN KEY (recipe_category_id)
    REFERENCES recipe_category(recipe_category_id)
  );

CREATE TABLE ingredient_category (
  ingredient_category_id INTEGER PRIMARY KEY,
  ingredient_category_name TEXT NOT NULL
  ); 

CREATE TABLE ingredient (
  ingredient_id INTEGER PRIMARY KEY,
  recipe_id INTEGER NOT NULL,
  ingredient_name TEXT NOT NULL,
  amount_needed REAL,
  ingredient_unit TEXT,
  ingredient_category_id INTEGER,

  FOREIGN KEY (recipe_id)
    REFERENCES recipe(recipe_ID),

  FOREIGN KEY (ingredient_category_id)
    REFERENCES ingredient_category(ingredient_category_id)

  );
