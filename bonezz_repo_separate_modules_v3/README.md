
# [bonezz] – Separate Modules Pack (txAdmin/QBCore Ready)

Place this whole folder at `/resources/[bonezz]/` and ensure what you want in `server.cfg`.

Order:
```
ensure qb-core
ensure qb-menu
ensure qb-input
ensure qb-target
ensure PolyZone
ensure qb-inventory

ensure bonezz_spawn_protect
ensure bonezz_blips
ensure bonezz_drug_items
ensure bonezz_rehab
ensure bonezz_overdose
ensure bonezz_farming
ensure bonezz_labs
ensure bonezz_loot
ensure bonezz_safehouses
ensure bonezz_blackmarket
ensure bonezz_street_dealers
ensure bonezz_turfs
ensure bonezz_icons
```
- Spawn fall-death is prevented by `bonezz_spawn_protect` (does not replace qb-spawn).
- Items are injected at runtime so `/giveitem coke_bag 1` works.
- Coords are **hardcoded** and static. Edit each `shared.lua` to move.
