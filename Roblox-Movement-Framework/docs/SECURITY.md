# Security

This initial version changes character velocity on the client. It is suitable for learning and prototyping, but it is not authoritative anti-cheat protection.

For competitive gameplay, route dash requests through a RemoteEvent and validate on the server:
- character and Humanoid are alive;
- direction is valid and within allowed bounds;
- cooldown and stamina are enforced server-side;
- requests are rate-limited;
- match-state rules are respected.

Do not trust client Player attributes as authoritative. This repository does not currently include server networking.
