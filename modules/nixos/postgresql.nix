{
  pkgs,
  ...
}:
{
  services.postgresql = {
    enable = true;
    ensureDatabases = [ "mydatabase" ];
    package = pkgs.postgresql.pg_config;
    authentication = pkgs.lib.mkOverride 10 ''
      #type database  DBuser  auth-method
      local all       all     trust
    '';
  };
}
