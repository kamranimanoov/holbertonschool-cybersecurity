#!/bin/bash
w=/usr/local/bin/audit-read-secret; t=$(mktemp) && echo "$1 ALL=(root) NOPASSWD: $w \"\"" > "$t" && visudo -cqf "$t" && printf '#!/bin/bash\n[ "$#" -eq 0 ] || exit 1\n/bin/cat /var/www/html/secret_config.php\n' > "$w" && chown root:root "$w" && chmod 755 "$w" && install -o root -g root -m 440 "$t" /etc/sudoers.d/audit-read-secret; rm -f "$t"
