<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    <xsl:output method="html" encoding="UTF-8" indent="yes"/>

    <xsl:template match="/">
        <html>
            <head>
                <title>Relevé de compte</title>
                <style>
                    body { font-family: Arial, sans-serif; margin: 30px; }
                    table { border-collapse: collapse; }
                    th, td { border: 1px solid #555; padding: 6px 10px; }
                    th { background: #e6e6f5; }
                    td.m { text-align: right; }
                    .total { background: #f4f4f4; font-weight: bold; }
                </style>
            </head>
            <body>
                <xsl:apply-templates select="releve"/>
            </body>
        </html>
    </xsl:template>

    <xsl:template match="releve">
        <h1>Relevé de compte</h1>
        <ul>
            <li>RIB : <xsl:value-of select="@RIB"/></li>
            <li>Date du relevé : <xsl:value-of select="dateReleve"/></li>
            <li>Solde : <xsl:value-of select="solde"/></li>
        </ul>
        <h3>Opérations du <xsl:value-of select="operations/@dateDebut"/> au <xsl:value-of select="operations/@dateFin"/></h3>
        <table width="80%">
            <tr>
                <th>Type</th><th>Date</th><th>Description</th><th>Montant</th>
            </tr>
            <xsl:for-each select="operations/operation">
                <tr>
                    <td><xsl:value-of select="@type"/></td>
                    <td><xsl:value-of select="@date"/></td>
                    <td><xsl:value-of select="@description"/></td>
                    <td class="m"><xsl:value-of select="@montant"/></td>
                </tr>
            </xsl:for-each>
            <tr class="total">
                <td colspan="3">Total des débits</td>
                <td class="m"><xsl:value-of select="sum(operations/operation[@type='DEBIT']/@montant)"/></td>
            </tr>
            <tr class="total">
                <td colspan="3">Total des crédits</td>
                <td class="m"><xsl:value-of select="sum(operations/operation[@type='CREDIT']/@montant)"/></td>
            </tr>
        </table>
    </xsl:template>
</xsl:stylesheet>
