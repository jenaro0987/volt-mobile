# Volt Mobile

Catálogo de seis teléfonos Samsung Galaxy y Google Pixel con cuatro páginas en español. Los precios son orientativos. La conversión a pesos dominicanos usa una tasa ilustrativa de RD$ 60 por US$ 1, definida en la variable `tasa-dop` de `site/catalogo.xsl`.

## Probar en local

```sh
python -m pip install -r requirements.txt
python scripts/build.py
python -m http.server --directory dist 8000
```

Abre http://localhost:8000/. Modifica `site/datos.xml` y vuelve a ejecutar la compilación para actualizar el catálogo. La compilación valida el XML con `site/catalogo.dtd`, aplica `site/catalogo.xsl` y coloca la tabla resultante en `dist/catalog.html`. La transformación ocurre durante cada despliegue de GitHub Pages. El visitante recibe HTML compatible con navegadores sin soporte nativo de XSLT.

## Publicar en GitHub Pages

1. Sube el contenido de este proyecto a la raíz de un repositorio de GitHub, incluida la carpeta oculta `.github`. Usa la rama `main`.
2. En **Settings → Pages → Build and deployment**, selecciona **GitHub Actions** como origen.
3. En **Actions**, abre **Publicar en GitHub Pages** y ejecuta **Run workflow** si el primer envío ocurrió antes de habilitar Pages.
4. Abre la URL que muestra el despliegue. Recorre Inicio, Nosotros, Catálogo y Contacto desde el menú.
5. En Catálogo comprueba las seis filas. En Contacto prueba primero con campos vacíos y luego con un correo válido y un mensaje de al menos diez caracteres. El formulario es de demostración y valida sin enviar mensajes.

## Video de presentación

- Muestra la dirección real de GitHub Pages y recorre las cuatro páginas.
- En Catálogo, explica cómo comparar dos modelos y enseña la tabla a un ancho de móvil.
- Abre `datos.xml`, `catalogo.dtd` y `catalogo.xsl`. Muestra cómo el flujo genera la tabla desde el XML validado.
- Demuestra un intento de envío inválido y luego una consulta que pasa la validación.

## Evidencias para la entrega

| Requisito | Dónde comprobarlo |
| --- | --- |
| Cuatro páginas y navegación | `site/index.html`, `site/about.html`, `site/catalog.html` y `site/contact.html` |
| HTML5 semántico y formulario | Elementos de sección en las páginas y validación nativa con apoyo de `assets/contact.js` |
| Tabla accesible | `catalogo.xsl` genera el título, `thead`, `tbody` y encabezados con `scope` |
| CSS externo avanzado | `site/assets/style.css` usa variables, Grid, Flexbox, puntos de quiebre y transiciones |
| Seis registros en XML | `site/datos.xml` contiene los modelos y `site/catalogo.dtd` define su estructura |
| Transformación automática | `scripts/build.py` valida el XML y genera las tarjetas y la tabla con `site/catalogo.xsl` |
| Enlace público | Publica en GitHub Pages y verifica las cuatro páginas con la URL que devuelve el despliegue |
