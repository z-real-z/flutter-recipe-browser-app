
import os

path = r'c:\Users\User\Desktop\in.y.h.z\foody\lib\screens\category_screen.dart'
with open(path, 'r', encoding='utf-8') as f:
    content = f.read()

# Step 1: Remove Hero from _MealCardState
# Looking for:
#         child: Hero(
#           tag: 'meal_thumb_${widget.meal.idMeal}',
#           child: _MealCardInner(meal: widget.meal, index: widget.index),
#         ),

old1 = """        child: Hero(
          tag: 'meal_thumb_${widget.meal.idMeal}',
          child: _MealCardInner(meal: widget.meal, index: widget.index),
        ),"""
new1 = """        child: _MealCardInner(meal: widget.meal, index: widget.index),"""

# Step 2: Add Hero to _MealCardInner
# Looking for:
#             CachedNetworkImage(
#               imageUrl: meal.strMealThumb,
#               memCacheWidth: 300,
#               fit: BoxFit.cover,
#               placeholder: (_, __) =>
#                   _Shim(child: Container(color: _Lux.inkMid)),
#               errorWidget: (_, __, ___) => Container(
#                 color: _Lux.inkMid,
#                 child: const Icon(
#                   Icons.restaurant,
#                   color: _Lux.pearl08,
#                   size: 28,
#                 ),
#               ),
#             ),

old2 = """            CachedNetworkImage(
              imageUrl: meal.strMealThumb,
              memCacheWidth: 300,
              fit: BoxFit.cover,
              placeholder: (_, __) =>
                  _Shim(child: Container(color: _Lux.inkMid)),
              errorWidget: (_, __, ___) => Container(
                color: _Lux.inkMid,
                child: const Icon(
                  Icons.restaurant,
                  color: _Lux.pearl08,
                  size: 28,
                ),
              ),
            ),"""

new2 = """            Hero(
              tag: 'meal_thumb_${meal.idMeal}',
              child: CachedNetworkImage(
                imageUrl: meal.strMealThumb,
                memCacheWidth: 300,
                fit: BoxFit.cover,
                placeholder: (_, __) =>
                    _Shim(child: Container(color: _Lux.inkMid)),
                errorWidget: (_, __, ___) => Container(
                  color: _Lux.inkMid,
                  child: const Icon(
                    Icons.restaurant,
                    color: _Lux.pearl08,
                    size: 28,
                  ),
                ),
              ),
            ),"""

content = content.replace(old1, new1)
content = content.replace(old2, new2)

with open(path, 'w', encoding='utf-8') as f:
    f.write(content)

print("Patched category_screen.dart")
