window.onload = function() {
  //<editor-fold desc="Changeable Configuration Block">

  // the following lines will be replaced by docker/configurator, when it runs in a docker-container
  window.ui = SwaggerUIBundle({
    urls: [
      { url: "./dados.swagger.json", name: "Skywatch - Gerais" },
      { url: "./sso.swagger.json", name: "Skywatch - Empresas" },
      { url: "./fabrica.swagger.json", name: "Fabrica - Gerais" },
      { url: "./auth.swagger.json", name: "Fabrica - Auth" },
      { url: "./empresa.swagger.json", name: "Fabrica - Empresa" },
      { url: "./usuario.swagger.json", name: "Fabrica - Usuarios" },
    ],
    dom_id: '#swagger-ui',
    deepLinking: true,
    presets: [
      SwaggerUIBundle.presets.apis,
      SwaggerUIStandalonePreset
    ],
    plugins: [
      SwaggerUIBundle.plugins.DownloadUrl
    ],
    layout: "StandaloneLayout"
  });

  //</editor-fold>
};
