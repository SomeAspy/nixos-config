# Notes

## If nix decides to nuke the TPM

other
`sudo /run/current-system/systemd/lib/systemd/systemd-pcrlock remove-policy`
`sudo /run/current-system/systemd/lib/systemd/systemd-pcrlock make-policy`
`sudo systemd-cryptenroll --wipe-slot=tpm2 --tpm2-device=auto --tpm2-pcrlock=/var/lib/systemd/pcrlock.json /dev/nvme0n1p2`
