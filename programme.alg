<?xml version="1.0" encoding="UTF-8"?>
<Algo>
    <description courant="SI (moyenne>=16) ALORS" texte=""/>
    <extension extnom="inactif"/>
    <fonction fctcode="" fctetat="inactif"/>
    <F2 F2defaut="" F2etat="inactif" F2lignes="" F2para=""/>
    <repere repcode="-10#10#-10#10#2#2" repetat="inactif"/>
    <param arrondiAuto="vrai" epaisseurLigne="2" epaisseurPoint="2" maxBoucle="500000" nbDecimales="8" totalAffichages="1000" totalBoucles="5000000"/>
    <item algoitem="FONCTIONS_UTILISEES" code="200#declarationfonctions"/>
    <item algoitem="VARIABLES" code="100#declarationsvariables">
        <item algoitem="nbNotes EST_DU_TYPE NOMBRE" code="1#NOMBRE#nbNotes"/>
        <item algoitem="note EST_DU_TYPE NOMBRE" code="1#NOMBRE#note"/>
        <item algoitem="somme EST_DU_TYPE NOMBRE" code="1#NOMBRE#somme"/>
        <item algoitem="moyenne EST_DU_TYPE NOMBRE" code="1#NOMBRE#moyenne"/>
        <item algoitem="i EST_DU_TYPE NOMBRE" code="1#NOMBRE#i"/>
        <item algoitem="noteMin EST_DU_TYPE NOMBRE" code="1#NOMBRE#noteMin"/>
        <item algoitem="noteMax EST_DU_TYPE NOMBRE" code="1#NOMBRE#noteMax"/>
        <item algoitem="seuilValidation EST_DU_TYPE NOMBRE" code="1#NOMBRE#seuilValidation"/>
    </item>
    <item algoitem="DEBUT_ALGORITHME" code="101#debutalgo">
        <item algoitem="somme PREND_LA_VALEUR 0" code="5#somme#0#pasliste"/>
        <item algoitem="seuilValidation PREND_LA_VALEUR 10" code="5#seuilValidation#10#pasliste"/>
        <item algoitem="AFFICHER &quot;CALCULATEUR DE MOYENNE SCOLAIRE&quot;" code="4#CALCULATEUR DE MOYENNE SCOLAIRE#1"/>
        <item algoitem="AFFICHER &quot;Combien de notes souhaitez vous saisir (1 à 10) ?&quot;" code="4#Combien de notes souhaitez vous saisir (1 à 10) ?#1"/>
        <item algoitem="LIRE nbNotes" code="2#nbNotes#pasliste"/>
        <item algoitem="TANT_QUE (nbNotes&lt;1 OU nbNotes>10) FAIRE" code="15#nbNotes&lt;1 OU nbNotes>10">
            <item algoitem="DEBUT_TANT_QUE" code="16#debuttantque"/>
            <item algoitem="AFFICHER &quot;Erreur : saisir un nombre entre 1 et 10.&quot;" code="4#Erreur : saisir un nombre entre 1 et 10.#1"/>
            <item algoitem="LIRE nbNotes" code="2#nbNotes#pasliste"/>
            <item algoitem="FIN_TANT_QUE" code="17#fintantque"/>
        </item>
        <item algoitem="POUR i ALLANT_DE 1 A nbNotes" code="12#i#1#nbNotes">
            <item algoitem="DEBUT_POUR" code="13#debutpour"/>
            <item algoitem="AFFICHER &quot;Saisir la note numero : &quot;" code="4#Saisir la note numero : #0"/>
            <item algoitem="AFFICHER i" code="3#i#1#pasliste"/>
            <item algoitem="LIRE note" code="2#note#pasliste"/>
            <item algoitem="TANT_QUE (note&lt;0 OU note>20) FAIRE" code="15#note&lt;0 OU note>20">
                <item algoitem="DEBUT_TANT_QUE" code="16#debuttantque"/>
                <item algoitem="AFFICHER &quot;Erreur : la note doit etre entre 0 et 20.&quot;" code="4#Erreur : la note doit etre entre 0 et 20.#1"/>
                <item algoitem="LIRE note" code="2#note#pasliste"/>
                <item algoitem="FIN_TANT_QUE" code="17#fintantque"/>
            </item>
            <item algoitem="somme PREND_LA_VALEUR somme+note" code="5#somme#somme+note#pasliste"/>
            <item algoitem="SI (i=1) ALORS" code="6#i=1">
                <item algoitem="DEBUT_SI" code="7#debutsi"/>
                <item algoitem="noteMin PREND_LA_VALEUR note" code="5#noteMin#note#pasliste"/>
                <item algoitem="noteMax PREND_LA_VALEUR note" code="5#noteMax#note#pasliste"/>
                <item algoitem="FIN_SI" code="8#finsi"/>
                <item algoitem="SINON" code="9#sinon">
                    <item algoitem="DEBUT_SINON" code="10#debutsinon"/>
                    <item algoitem="SI (note&lt;noteMin) ALORS" code="6#note&lt;noteMin">
                        <item algoitem="DEBUT_SI" code="7#debutsi"/>
                        <item algoitem="noteMin PREND_LA_VALEUR note" code="5#noteMin#note#pasliste"/>
                        <item algoitem="FIN_SI" code="8#finsi"/>
                    </item>
                    <item algoitem="SI (note>noteMax) ALORS" code="6#note>noteMax">
                        <item algoitem="DEBUT_SI" code="7#debutsi"/>
                        <item algoitem="noteMax PREND_LA_VALEUR note" code="5#noteMax#note#pasliste"/>
                        <item algoitem="FIN_SI" code="8#finsi"/>
                    </item>
                    <item algoitem="FIN_SINON" code="11#finsinon"/>
                </item>
            </item>
            <item algoitem="FIN_POUR" code="14#finpour"/>
        </item>
        <item algoitem="AFFICHER &quot;Nombre de notes saisies : &quot;" code="4#Nombre de notes saisies : #0"/>
        <item algoitem="AFFICHER nbNotes" code="3#nbNotes#1#pasliste"/>
        <item algoitem="AFFICHER &quot;Total des notes : &quot;" code="4#Total des notes : #0"/>
        <item algoitem="AFFICHER somme" code="3#somme#1#pasliste"/>
        <item algoitem="moyenne PREND_LA_VALEUR somme/nbNotes" code="5#moyenne#somme/nbNotes#pasliste"/>
        <item algoitem="AFFICHER &quot;Votre moyenne est : &quot;" code="4#Votre moyenne est : #0"/>
        <item algoitem="AFFICHER moyenne" code="3#moyenne#1#pasliste"/>
        <item algoitem="AFFICHER &quot;Note minimale : &quot;" code="4#Note minimale : #0"/>
        <item algoitem="AFFICHER noteMin" code="3#noteMin#0#pasliste"/>
        <item algoitem="AFFICHER &quot;Note maximale : &quot;" code="4#Note maximale : #0"/>
        <item algoitem="AFFICHER noteMax" code="3#noteMax#1#pasliste"/>
        <item algoitem="SI (moyenne>=10) ALORS" code="6#moyenne>=10">
            <item algoitem="DEBUT_SI" code="7#debutsi"/>
            <item algoitem="AFFICHER &quot;Resultat : moyenne validee.&quot;" code="4#Resultat : moyenne validee.#1"/>
            <item algoitem="FIN_SI" code="8#finsi"/>
            <item algoitem="SINON" code="9#sinon">
                <item algoitem="DEBUT_SINON" code="10#debutsinon"/>
                <item algoitem="AFFICHER &quot;Resultat : moyenne non validee.&quot;" code="4#Resultat : moyenne non validee.#1"/>
                <item algoitem="FIN_SINON" code="11#finsinon"/>
            </item>
        </item>
        <item algoitem="SI (moyenne>=16) ALORS" code="6#moyenne>=16">
            <item algoitem="DEBUT_SI" code="7#debutsi"/>
            <item algoitem="AFFICHER &quot;Appreciation : Tres bien.&quot;" code="4#Appreciation : Tres bien.#1"/>
            <item algoitem="FIN_SI" code="8#finsi"/>
            <item algoitem="SINON" code="9#sinon">
                <item algoitem="DEBUT_SINON" code="10#debutsinon"/>
                <item algoitem="SI (moyenne>=14) ALORS" code="6#moyenne>=14">
                    <item algoitem="DEBUT_SI" code="7#debutsi"/>
                    <item algoitem="AFFICHER &quot;Appreciation : Bien.&quot;" code="4#Appreciation : Bien.#1"/>
                    <item algoitem="FIN_SI" code="8#finsi"/>
                    <item algoitem="SINON" code="9#sinon">
                        <item algoitem="DEBUT_SINON" code="10#debutsinon"/>
                        <item algoitem="SI (moyenne>=12) ALORS" code="6#moyenne>=12">
                            <item algoitem="DEBUT_SI" code="7#debutsi"/>
                            <item algoitem="AFFICHER &quot;Appreciation : Assez bien.&quot;" code="4#Appreciation : Assez bien.#1"/>
                            <item algoitem="FIN_SI" code="8#finsi"/>
                            <item algoitem="SINON" code="9#sinon">
                                <item algoitem="DEBUT_SINON" code="10#debutsinon"/>
                                <item algoitem="SI (moyenne>=seuilValidation) ALORS" code="6#moyenne>=seuilValidation">
                                    <item algoitem="DEBUT_SI" code="7#debutsi"/>
                                    <item algoitem="AFFICHER &quot;Appreciation : Passable.&quot;" code="4#Appreciation : Passable.#1"/>
                                    <item algoitem="FIN_SI" code="8#finsi"/>
                                    <item algoitem="SINON" code="9#sinon">
                                        <item algoitem="DEBUT_SINON" code="10#debutsinon"/>
                                        <item algoitem="AFFICHER &quot;Appreciation : Insuffisant.&quot;" code="4#Appreciation : Insuffisant.#1"/>
                                        <item algoitem="FIN_SINON" code="11#finsinon"/>
                                    </item>
                                </item>
                                <item algoitem="FIN_SINON" code="11#finsinon"/>
                            </item>
                        </item>
                        <item algoitem="FIN_SINON" code="11#finsinon"/>
                    </item>
                </item>
                <item algoitem="FIN_SINON" code="11#finsinon"/>
            </item>
        </item>
    </item>
    <item algoitem="FIN_ALGORITHME" code="102#finalgo"/>
</Algo>
