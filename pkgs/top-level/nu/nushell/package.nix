{
  nushell,
}:
nushell.override {
  withDefaultFeatures = false;
  additionalFeatures = _: [
    "lsp"
    "network"
    "rustls-tls"
  ];
}
