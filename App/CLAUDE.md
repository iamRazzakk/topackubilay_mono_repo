@AGENTS.md

For screen requirements, role-based user flows, and screen inventory, reference `docs/Belwork_System_Flow.md` (focusing exclusively on mobile app sections §3, §4, §5, §6 and ignoring web dashboard sections §7 & §8).

Follow the Form Validation & Best Practices guidelines in `AGENTS.md` for all input screens (Login, Sign Up, Edit Profile, Password Manage, Add Asset, Add Category, Create Devis, Task Evidence).

For any change that adds, moves, renames or removes a screen, feature, route, model, widget or folder, use the `structure-keeper` agent (`.claude/agents/structure-keeper.md`). It keeps `lib/` in the layout described in `docs/FOLDER_STRUCTURE.md` and updates that doc in the same change.
