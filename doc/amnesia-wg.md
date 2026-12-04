# Connect a host to Skynet
Skynet is a virtual network that connects hosts across internet providers without manual router configuration. All hosts connect through a [hub](https://github.com/ksevelyar/idempotent-server/blob/main/services/net/wireguard.nix).

## 1. Create amnesia wg secret
Generate and encrypt the private key, then print its public key for the hub:

```fish
wg genkey | agenix -e secrets/ksevelyar/amneziawg-hk47.age
agenix -d secrets/ksevelyar/amneziawg-hk47.age | wg pubkey
```

## 2. Configure the host to connect to the server
You need to change the secret, ip and publicKey for your values:

```nix
{config, ...}: {
  imports = [../services/net/wireguard.nix];
  age.secrets.amneziawg-hk47.file = ../secrets/ksevelyar/amneziawg-hk47.age;

  networking.wg-quick.interfaces.skynet = {
    type = "amneziawg";
    address = ["10.10.10.2/24"];
    privateKeyFile = config.age.secrets.amneziawg-hk47.path;
    extraOptions = {
      Jc = 4;
      Jmin = 8;
      Jmax = 80;
      S1 = 41;
      S2 = 72;
      H1 = 213421;
      H2 = 425731;
      H3 = 739391;
      H4 = 923743;
    };
    peers = [{
      publicKey = "8RzCwFfyGkZ0Yu/uoO+Du2+v+lT8fY0ERoPO0RQvlBU=";
      endpoint = "212.109.193.139:444";
      allowedIPs = ["10.10.10.0/24"];
      persistentKeepalive = 25;
    }];
  };
}
```

## 3. Add the peer to the server
Append the host to `networking.wg-quick.interfaces.skynet.peers` in the [hub configuration](https://github.com/ksevelyar/idempotent-server/blob/main/services/net/wireguard.nix):

```nix
{
  publicKey = "PmZp9vZ4OikM7ysbqbKK55a9GcSZQ86zMjfchT0s1Qw=";
  allowedIPs = ["10.10.10.2/32"];
}
```
