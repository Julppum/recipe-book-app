# Database design
Version: 1.0 Draft Status: Planning Complete
## Current version

### Recipe Entity
Description:
Stores recipe information.

#### Planned fields
- recipe_id
- recipe_name
- preparation_time
- recipe_instructions
- serving_count (Number of servings)
- recipe_category_id

### Recipe Category
Description:
Stores the categories for recipes. 

#### Planned fields
- recipe_category_id
- recipe_category_name (Breakfast, Lunch, Dinner, Snack, Dessert)

### Ingredient Entity
Description: 
Stores recipe ingredients.

#### Planned fields
- ingredient_id
- recipe_id
- ingredient_name
- amount_needed
- ingredient_unit
- ingredient_category_id

### Ingredient Category
Description:
Stores the ingredients categories. 

#### Planned fields
- ingredient_category_id
- ingredient_category_name (Grain, Pasta, Rice..)

## Relationships

Recipe Category (1)
        |
        | contains
        v
Recipe (Many)

Recipe (1)
        |
        | contains
        v
Ingredient (Many)

Ingredient Category (1)
        |
        | classifies
        v
Ingredient (Many)

Example:
Recipe Category
└─ Dinner

Recipe
└─ Chicken Fried Rice

Ingredient
├─ Chicken
├─ Rice
├─ Onion
└─ Soy Sauce

Ingredient Category
├─ Meat
├─ Grain
├─ Vegetable
└─ Sauce
