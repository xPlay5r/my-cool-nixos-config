{
  lib,
  username,
  ...
}:
{
  services.postgresql = {
    enable = true;
  };

  # https://discourse.nixos.org/t/postgresql-user-permission-setup-for-database-tables-access/5897
  systemd.services.postgresql.postStart = lib.mkAfter ''
    $PSQL mydb -tAc 'GRANT ALL ON ALL TABLES IN SCHEMA public TO ${username}' || true
    $PSQL mydb -tAc 'GRANT ALL ON ALL SEQUENCES IN SCHEMA public TO ${username}' || true
  '';
}
