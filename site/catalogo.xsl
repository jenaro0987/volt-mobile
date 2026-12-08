<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes"/>
  <xsl:decimal-format name="es" decimal-separator="," grouping-separator="."/>
  <xsl:variable name="tasa-dop" select="60"/>
  <xsl:template name="precio">
    <span class="price-dop">RD$ <xsl:value-of select="format-number(precio * $tasa-dop, '#.##0', 'es')"/></span>
    <span class="price-usd">US$ <xsl:value-of select="format-number(precio, '#.##0', 'es')"/></span>
  </xsl:template>
  <xsl:template match="/catalogo">
    <section class="catalog-models" aria-labelledby="modelos">
      <h2 id="modelos">Modelos del catálogo</h2>
      <p class="price-note">Precios orientativos. Conversión de referencia de RD$ <xsl:value-of select="$tasa-dop"/> por US$ 1.</p>
      <div class="cards">
        <xsl:for-each select="telefono">
          <xsl:sort select="precio" data-type="number"/>
          <article class="model-card">
            <p class="eyebrow"><xsl:value-of select="segmento"/></p>
            <h3><xsl:value-of select="nombre"/></h3>
            <p class="model-price"><xsl:call-template name="precio"/></p>
            <dl>
              <div><dt>Pantalla</dt><dd><xsl:value-of select="pantalla"/></dd></div>
              <div><dt>Almacenamiento</dt><dd><xsl:value-of select="memoria"/></dd></div>
              <div><dt>Batería</dt><dd><xsl:value-of select="bateria"/></dd></div>
            </dl>
          </article>
        </xsl:for-each>
      </div>
    </section>
    <section class="catalog-comparison" aria-labelledby="comparacion">
      <h2 id="comparacion">Comparación de especificaciones</h2>
      <p class="table-help" id="tabla-ayuda">Desliza hacia los lados para ver todas las columnas.</p>
    <div class="table-wrap" aria-describedby="tabla-ayuda" role="region" aria-labelledby="tabla-titulo" tabindex="0">
      <table>
        <caption id="tabla-titulo">Especificaciones de los teléfonos</caption>
        <thead>
          <tr>
            <th scope="col">Modelo</th><th scope="col">Gama</th>
            <th scope="col">Pantalla</th><th scope="col">Almacenamiento</th>
            <th scope="col">Batería</th><th scope="col">Precio</th>
          </tr>
        </thead>
        <tbody>
          <xsl:for-each select="telefono">
            <xsl:sort select="precio" data-type="number"/>
            <tr id="{@id}">
              <th scope="row"><xsl:value-of select="nombre"/></th>
              <td><xsl:value-of select="segmento"/></td>
              <td><xsl:value-of select="pantalla"/></td>
              <td><xsl:value-of select="memoria"/></td>
              <td><xsl:value-of select="bateria"/></td>
              <td class="table-price"><xsl:call-template name="precio"/></td>
            </tr>
          </xsl:for-each>
        </tbody>
      </table>
    </div>
    </section>
  </xsl:template>
</xsl:stylesheet>
