# agenix rules: which public keys each secret is encrypted to. Used only by the
# `secrets` / `agenix` CLI, never imported by the flake.
# Create the .pub files once on a host holding the identities:
#   age-keygen -y "$SSoT/secrets/personal.age.txt" > secrets/keys/personal.pub
#   age-keygen -y "$SSoT/secrets/olfeo.age.txt" > secrets/keys/olfeo.pub
let
  key = name: builtins.replaceStrings [ "\n" ] [ "" ] (builtins.readFile ./keys/${name}.pub);
  personal = [ (key "personal") ];
  olfeo = [ (key "olfeo") ];
in
{
  "clin.age".publicKeys = personal;
  "olfeo/aws_credentials.age".publicKeys = olfeo;
  "olfeo/pgpass.age".publicKeys = olfeo;
  "olfeo/vault-ansible.age".publicKeys = olfeo;
  "olfeo/vault-nexus.age".publicKeys = olfeo;
}
