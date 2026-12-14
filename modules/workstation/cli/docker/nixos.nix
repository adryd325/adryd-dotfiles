{
  config,
  ...
}:
{
  virtualisation.docker.enable = true;

  users.groups.docker.members = config._changeMe.users.users;
}
