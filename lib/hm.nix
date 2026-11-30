# Home-manager wiring shared by mkHome and mkSystem.
{ inputs }:
{
  system,
  user,
}:
{
  extraSpecialArgs = { inherit inputs system; };
  modules = [
    inputs.agenix.homeManagerModules.default
    ../home-manager
    user
  ];
}
