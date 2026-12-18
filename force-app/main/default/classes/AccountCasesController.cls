/*public with sharing class AccountCasesController {

    @AuraEnabled
    public static void findCasesBySubject(){

    }


}*/

public with sharing class AccountCasesController {

    //permet au composant d'appeler cette méthode Apex.
    @AuraEnabled

    //classe accessible partout, retourne une liste (typde de données = List)
    public static List<Case> findCasesBySubject(Id accountId, // identifiant du compte actif
    String subjectSearchTerm // récupération du texte écrit dans l'input. (texte recherché)
    ) 
    {

        // Vérifier que l'identifiant du compte existe fonction non obligatoire
        //if (accountId == null) {
        //    return new List<Case>(); // retourne une liste vide (un tableau vide si l'identifiant n'existe pas)
        //}

        // La recherche pourra comprendre dedans le sujet de la requete (pour eviter que ler sujet soit exactement le texte tapé. meme principe que les requetes SQL/SOQL)
        String searchTerm = '%' + subjectSearchTerm + '%';


        // Requete SOQL qui permet de recupérer toute la liste des requetes attachées au compte
        List<Case> casesList = [
            SELECT Id, Subject, Status, Priority
            FROM Case
            WHERE AccountId = :accountId
            AND Subject LIKE :searchTerm // recherche des requetes ayant pour sujet saisit dans l'input
            ORDER BY CreatedDate DESC //plus récente à la ancienne
            LIMIT 5 // uniquement les 5 premieres résultats de la demande
        ];

        return casesList;// renvoi les résultats à Javascript... pour afficher via le HTML
    }
}