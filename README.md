# TP XML - Partie 3 - Relevé de comptes

1. Structure graphique de l'arbre XML : `arbre.svg`
2. DTD : `releve.dtd`, exemple de document valide par la DTD : `releve.xml`
3. Schéma XML : `releve.xsd` (RIB de 24 chiffres, dates `xs:date`, type CREDIT/DEBIT, montant > 0),
   exemple de document valide par le schéma : `releve_xsd.xml`
4. `releve1.xsl` → `releve1.html` : toutes les données du relevé avec le total des débits (3520) et le total des crédits (79000)
5. `releve2.xsl` → `releve2.html` : uniquement les opérations de type CREDIT

Remarque : dans l'énoncé, l'attribut est écrit `desciption` pour trois opérations ; il a été
uniformisé en `description` pour que toutes les opérations aient la même structure.

## Tester

Avec Oxygen XML Editor : ouvrir le document XML, *Valider*, puis *Configurer le scénario de
transformation* (XML + feuille XSL, sortie HTML ou SVG) et *Appliquer*.

En ligne de commande (libxml2) :

```bash
xmllint --noout --valid releve.xml
xmllint --noout --schema releve.xsd releve_xsd.xml
xsltproc releve1.xsl releve.xml > releve1.html
```
