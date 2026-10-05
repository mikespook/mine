# Lessons

## Don't drop a keybinding just because its stated reason looks gone
- When removing a framework (e.g. oh-my-zsh), test the real terminal behaviour before deleting bindings whose comment blames that framework.
- Terminals may send keypad application-mode sequences (`^[OM`, `^[Oo`, `^[Oj`, `^[Om`, `^[Ok`) regardless of the shell; keep or add bindings for them.
- If a key can't be tested from a non-interactive shell, keep the existing binding rather than removing it.
