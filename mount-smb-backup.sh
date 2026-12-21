#!/bin/bash
# Monte le partage SMB "jlm backup" (192.168.1.254)
# Le mot de passe est récupéré depuis Seahorse via secret-tool

PASS=$(secret-tool lookup user jlm)
[ -z "$PASS" ] && { echo "Aucun mot de passe pour jlm" >&2; exit 1; }

sudo mount -t cifs //192.168.1.254/jlm\ backup /mnt/jlmbackup \
  -o username=jlm,password=$PASS,uid=jlm,gid=$(id -gn),dir_mode=0775,file_mode=0664
