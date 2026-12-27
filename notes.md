# Notes

## TPM PCR Mismatch

```bash
sudo /run/current-system/systemd/lib/systemd/systemd-pcrlock remove-policy
sudo /run/current-system/systemd/lib/systemd/systemd-pcrlock make-policy
sudo systemd-cryptenroll --wipe-slot=tpm2 --tpm2-device=auto --tpm2-pcrlock=/var/lib/systemd/pcrlock.json /dev/nvme0n1p2
```

## Disable tmpfs scratch

(Applicable if builds use more than 50% RAM for some reason)

```bash
sudo umount /nix/var/nix/builds
```
