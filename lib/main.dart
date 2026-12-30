import 'package:material_ui/material_ui.dart';
import 'depenses.dart';


    final depenses = [
        Depense(libelle: "Paiement loyer", montant: 500, categorie: "Logement"),
        Depense(libelle: "Paiement eau", montant: 50, categorie: "Eau"),
        Depense(libelle: "Paiement eau", montant: 100, note: "Paiement du facture d'eau du mois de janvier", categorie: "Eau"),
        Depense(libelle: "Paiement electricite", montant: 150, note: "Paiement du facture d electircite du mois de janvier", categorie: "Electricite"),
    ];

  main() {
    runApp(const MaterialApp(
      home: ListePage()),
    );
  }

class ListePage extends StatelessWidget {
  const ListePage({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        title: const Text('Mes dépenses'),
      ),
      
      body: ListView.builder(
        itemCount: depenses.length,
        itemBuilder: (context, index) {
          final depense = depenses[index];
          return ListTile(
            title: Text(depense.libelle),
            subtitle: Text(depense.categorie),
            trailing: Text(depense.montant.toString()),
            );
        },
      ),

    );
  }
}


