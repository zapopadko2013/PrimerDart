/// Object equipable by a [Character].
abstract class Item {}

/// Items that can deal damage.
mixin Weapon on Item {
  int get damage;
}

/// Items that give defense.
mixin Armor on Item {
  int get defense;
}

/// Concrete items
class Sword extends Item with Weapon {
  @override
  final int damage;
  Sword(this.damage);
}

class Shield extends Item with Armor {
  @override
  final int defense;
  Shield(this.defense);
}

class Helmet extends Item with Armor {
  @override
  final int defense;
  Helmet(this.defense);
}

class Boots extends Item with Armor {
  @override
  final int defense;
  Boots(this.defense);
}

/// Entity equipping [Item]s.
class Character {
  Item? leftHand;
  Item? rightHand;
  Item? hat;
  Item? torso;
  Item? legs;
  Item? shoes;

  /// Returns all the [Item]s equipped by this [Character].
  Iterable<Item> get equipped =>
      [leftHand, rightHand, hat, torso, legs, shoes].whereType<Item>();

  /// Returns the total damage of this [Character].
  int get damage =>
      equipped.whereType<Weapon>().fold(0, (sum, w) => sum + w.damage);

  /// Returns the total defense of this [Character].
  int get defense =>
      equipped.whereType<Armor>().fold(0, (sum, a) => sum + a.defense);

  /// Equips the provided [item], putting it into the correct slot.
  ///
  /// Throws [OverflowException] if the slot is already occupied.
  void equip(Item item) {
    if (item is Weapon) {
      if (leftHand == null) {
        leftHand = item;
      } else if (rightHand == null) {
        rightHand = item;
      } else {
        throw OverflowException();
      }
    } else if (item is Helmet) {
      if (hat == null) {
        hat = item;
      } else {
        throw OverflowException();
      }
    } else if (item is Shield) {
      // пусть щит тоже можно только в руку
      if (leftHand == null) {
        leftHand = item;
      } else if (rightHand == null) {
        rightHand = item;
      } else {
        throw OverflowException();
      }
    } else if (item is Boots) {
      if (shoes == null) {
        shoes = item;
      } else {
        throw OverflowException();
      }
    } else {
      throw UnsupportedError("Unknown item type: $item");
    }
  }
}

/// [Exception] indicating there's no place left in the [Character]'s slot.
class OverflowException implements Exception {}

void main() {
  final hero = Character();

  hero.equip(Sword(10));
  hero.equip(Shield(5));
  hero.equip(Helmet(3));
  hero.equip(Boots(2));

  print("Equipped: ${hero.equipped}");
  print("Damage: ${hero.damage}");
  print("Defense: ${hero.defense}");
}
