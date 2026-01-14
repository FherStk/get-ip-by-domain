#!/bin/bash

# --- Lista de dominios a consultar ---
DOMAINS=(
    "dmoj.elpuig.xeill.net"
    "www.gravatar.com"
    "cdnjs.cloudflare.com"
    "resources.jetbrains.com"
    "repo.maven.apache.org"
    "repo1.maven.org"
    "repository.jboss.org"
    "cdn.jsdelivr.net"
    "cdn.jsdelivr.net.cdn.cloudflare.net"
    "translate.google.com"
    "www.gstatic.com"
    "fonts.googleapis.com"
    "ssl.gstatic.com"
    "fonts.gstatic.com"
    "consent.google.com"
)

OUTPUT_FILE="ips.txt"
#REGEX_FILE="ips.regex"

echo "Iniciando consulta de IPs..."

# Limpia el archivo de IPs al inicio
> "$OUTPUT_FILE"

# Itera sobre cada dominio y obtiene sus IPs (registros A)
for domain in "${DOMAINS[@]}"; do
    echo "Consultando: $domain"
    # dig +short maneja CNAMEs y devuelve las IPs finales
    # Filtramos solo líneas que parezcan IPs IPv4 para estar seguros
    dig +short "$domain" A | grep -E '^[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+$' >> "$OUTPUT_FILE"
done

# Elimina IPs duplicadas y ordena el archivo
sort -u "$OUTPUT_FILE" -o "$OUTPUT_FILE"

# Convierte el archivo de lista en una sola línea separada por comas
paste -sd "," "$OUTPUT_FILE" > "$OUTPUT_FILE".tmp
mv "$OUTPUT_FILE".tmp "$OUTPUT_FILE"

echo "--- ¡Listo! ---"
echo "Archivo de IPs guardado en: $OUTPUT_FILE"

# --- BONUS: Formatear para Grafana ---
# Convierte la lista de IPs en una sola línea de Regex (ej: ip1|ip2|ip3)
#GRAFANA_REGEX=$(cat "$OUTPUT_FILE" | paste -sd "|")

# Guarda la regex en un archivo
#echo "($GRAFANA_REGEX)" > "$REGEX_FILE"

#echo "Regex para Grafana guardada en: $REGEX_FILE"
#echo "Puedes copiar el contenido de ese archivo en tu consulta."
