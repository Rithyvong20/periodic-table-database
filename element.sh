#!/usr/bin/env bash
set -euo pipefail

if [[ $# -eq 0 ]]; then
    printf '%s\n' 'Please provide an element as an argument.'
    exit 0
fi

result=$(psql -X -qAt -F '|' -v ON_ERROR_STOP=1 -v "element=$1" \
    --username="${PGUSER:-freecodecamp}" --dbname=periodic_table <<'SQL'
SELECT e.atomic_number, e.symbol, e.name, t.type,
       p.atomic_mass, p.melting_point_celsius, p.boiling_point_celsius
FROM elements AS e
JOIN properties AS p USING (atomic_number)
JOIN types AS t USING (type_id)
WHERE e.atomic_number::text = :'element'
   OR e.symbol = :'element'
   OR e.name = :'element';
SQL
)

if [[ -z "$result" ]]; then
    printf '%s\n' 'I could not find that element in the database.'
    exit 0
fi

IFS='|' read -r number symbol name type mass melting boiling <<< "$result"
printf "The element with atomic number %s is %s (%s). It's a %s, with a mass of %s amu. %s has a melting point of %s celsius and a boiling point of %s celsius.\n" \
    "$number" "$name" "$symbol" "$type" "$mass" "$name" "$melting" "$boiling"
