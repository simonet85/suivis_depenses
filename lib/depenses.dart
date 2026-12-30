class Depense {
    final String libelle;
    final int montant;
    final String? note;
    final String categorie;

    Depense({required this.libelle, required this.montant, this.note, required this.categorie});
}

void main(){
    final depenses = [
        Depense(libelle: "Paiement loyer", montant: 500, categorie: "Logement"),
        Depense(libelle: "Paiement eau", montant: 50, categorie: "Eau"),
        Depense(libelle: "Paiement eau", montant: 100, note: "Paiement du facture d'eau du mois de janvier", categorie: "Eau"),
        Depense(libelle: "Paiement electricite", montant: 150, note: "Paiement du facture d electircite du mois de janvier", categorie: "Electricite"),
    ];

    //var total = 0; 
    final totaux = <String, int>{};
    for(final d in depenses){
        // print('${d.libelle} : ${d.montant} FCFA (${d.note ?? "sans note"}) - ${d.categorie}');
        // total += d.montant;
        totaux[d.categorie] = (totaux[d.categorie] ?? 0) + d.montant;
    }

    for(final entry in totaux.entries)
        print('Totaux : ${entry.value} FCFA (${entry.key})');
}
