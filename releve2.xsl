<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    <xsl:output method="html" encoding="UTF-8" indent="yes"/>

    <xsl:template match="/">
        <html>
            <head>
                <title>Opérations de crédit</title>
                <style>
                    body { font-family: Arial, sans-serif; margin: 30px; }
                    table { border-collapse: collapse; }
                    th, td { border: 1px solid #555; padding: 6px 10px; }
                    th { background: #dff2e1; }
                    td.m { text-align: right; }
                </style>
            </head>
            <body>
                <h1>Opérations de type CREDIT</h1>
                <p>RIB : <xsl:value-of select="releve/@RIB"/></p>
                <table width="80%">
                    <tr>
                        <th>Date</th><th>Description</th><th>Montant</th>
                    </tr>
                    <xsl:for-each select="releve/operations/operation[@type='CREDIT']">
                        <tr>
                            <td><xsl:value-of select="@date"/></td>
                            <td><xsl:value-of select="@description"/></td>
                            <td class="m"><xsl:value-of select="@montant"/></td>
                        </tr>
                    </xsl:for-each>
                    <tr>
                        <td colspan="2"><b>Total (<xsl:value-of select="count(releve/operations/operation[@type='CREDIT'])"/> opérations)</b></td>
                        <td class="m"><b><xsl:value-of select="sum(releve/operations/operation[@type='CREDIT']/@montant)"/></b></td>
                    </tr>
                </table>
            </body>
        </html>
    </xsl:template>
</xsl:stylesheet>
