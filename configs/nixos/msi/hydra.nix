{
  config,
  ...
}:
{
  tsssni.infra.hydra = {
    kernel = config.boot.kernelPackages.kernel;
    modules = config.system.modulesTree;
    nu-completions = config.home-manager.users.tsssni.tsssni.intef.shell.completions;
  };
}
