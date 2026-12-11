// Étape 1 : paramètres nommés obligatoires et discount à 0 par défaut
double price({
  required double unit,
  required int quantity,
  double discount = 0,
}) {
  return unit * quantity * (1 - discount);
}

// Étape 2 : String? permet de renvoyer null si le code n'existe pas
String? findTown(String code) {
  const towns = {
    'YDE': 'Yaoundé',
    'DLA': 'Douala',
    'BAF': 'Bafoussam',
  };
  return towns[code];
}

// Étape 4 : classe immuable (final + const), getter calculé et méthode
class Product {
  final String name;
  final double unitPrice;

  const Product(this.name, this.unitPrice);

  bool get isFree => unitPrice == 0;

  String describe() {
    final status = isFree ? 'Gratuit' : '${unitPrice.toStringAsFixed(0)} XAF';
    return 'Produit : $name ($status)';
  }
}

// Fonction asynchrone qui attend 1 seconde avant de retourner le message
Future<String> fetchStatusMessage() async {
  await Future.delayed(const Duration(seconds: 1));
  return 'Synchronisation terminée après 1 seconde.';
}

Future<void> main() async {
  // 1. Test avec discount par défaut (0), puis avec remises
  print(price(unit: 1500, quantity: 2));
  print(price(unit: 1500, quantity: 2, discount: 0.1));
  print(price(unit: 500, quantity: 4, discount: 0.25));

  // 2. ?? remplace null par 'unknown' sans risquer d'erreur
  print(findTown('YDE') ?? 'unknown');
  print(findTown('UNKNOWN_CODE') ?? 'unknown');

  // 3. Filtre (> 500), hausse de 10 %, puis somme avec fold
  final prices = [250.0, 600.0, 1200.0, 400.0, 850.0];
  final above500 = prices.where((p) => p > 500).toList();
  final increasedBy10 = above500.map((p) => p * 1.1).toList();
  final total = increasedBy10.fold<double>(0, (sum, p) => sum + p);

  print('Prix > 500 : $above500');
  print('Augmentés de 10% : $increasedBy10');
  print('Total : $total');

  // 4. Objet Product et attente du Future avec await
  const product = Product('Cahier 200 pages', 1200);
  print(product.describe());
  print('Est gratuit ? ${product.isFree}');

  final message = await fetchStatusMessage();
  print(message);
}