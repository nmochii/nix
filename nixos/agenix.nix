{
  config,
  inputs,
  ...
}:
{
  imports = [
    inputs.agenix.nixosModules.default
  ];

  age.identityPaths = [
    "${config.my.user.SSoT}/secrets/personal.age.txt"
  ];
}
