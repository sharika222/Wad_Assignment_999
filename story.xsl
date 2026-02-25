<?xml version="1.0" encoding="UTF-8"?>

<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <xsl:template match="/">

        <html>
        <head>
            <title>Harry Potter Book Series</title>
            <style>
                table {
                    border-collapse: collapse;
                    width: 100%;
                }
                th, td {
                    border: 1px solid black;
                    padding: 8px;
                    text-align: left;
                }
                th {
                    background-color: lightgray;
                }
            </style>
        </head>

        <body>
            <h2>Harry Potter Book Series</h2>

            <table>
                <tr>
                    <th>Title</th>
                    <th>Author</th>
                    <th>ISBN</th>
                    <th>Publisher</th>
                    <th>Edition</th>
                    <th>Price</th>
                </tr>

                <xsl:for-each select="stories/story">
                    <tr>
                        <td><xsl:value-of select="title"/></td>
                        <td><xsl:value-of select="author"/></td>
                        <td><xsl:value-of select="isbn"/></td>
                        <td><xsl:value-of select="publisher"/></td>
                        <td><xsl:value-of select="edition"/></td>
                        <td><xsl:value-of select="price"/></td>
                    </tr>
                </xsl:for-each>

            </table>
        </body>
        </html>

    </xsl:template>

</xsl:stylesheet>