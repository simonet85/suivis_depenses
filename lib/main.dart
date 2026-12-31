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

class ListePage extends StatefulWidget {
  const ListePage({super.key});

  @override
  State<ListePage> createState() => _ListePageState();
}

class _ListePageState extends State<ListePage> {
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {

    int total = 0;
    for (final depense in depenses) {
      total += depense.montant;
    }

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
            trailing: Text('${depense.montant} FCFA'),
            );
        },
      ),

      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Text('Total: $total FCFA', style: const TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold),),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            depenses.add(
              Depense(
                libelle: "Taxi", 
                montant: 200, 
                categorie: "Transport"));
          });
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}


