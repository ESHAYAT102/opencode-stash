// Prompt stash: Ctrl+S sets the draft aside, Ctrl+S on an empty prompt brings it back.
const plugin = require("@opencode/plugin");
const ui = require("@opencode/ui");

module.exports = plugin.defineWindow((ctx) => {
  const Composer = ctx.GetService("Composer");
  const Store = ctx.GetService("Store");
  const Layout = ctx.GetService("Layout");

  // Newest first. Saved by the app, so drafts survive a restart.
  const drafts = Store.Value("drafts", []);
  // The highlighted row while the list is open, or -1.
  const row = Store.Memory("row", -1);

  const isOpen = () => row.Get() >= 0 && drafts.Get().length > 0;
  const close = () => row.Set(-1);
  // Close and give the prompt the keyboard back.
  const leave = () => {
    close();
    Composer.Focus();
  };
  const active = () => Math.min(row.Get(), drafts.Get().length - 1);

  const save = () => {
    const text = Composer.Text();
    if (!text.trim()) return false;
    const list = drafts.Get();
    const id = list.reduce((max, draft) => Math.max(max, draft.id), 0) + 1;
    drafts.Set([{ id, text }, ...list]);
    Composer.SetText("");
    return true;
  };

  const remove = (id) => {
    const at = active();
    const next = drafts.Get().filter((draft) => draft.id !== id);
    drafts.Set(next);
    if (isOpen()) row.Set(Math.min(at, next.length - 1));
    if (next.length === 0) close();
  };

  // Whatever is typed now is stashed in the restored draft's place, so nothing is lost.
  const restore = (id) => {
    const draft = drafts.Get().find((item) => item.id === id);
    if (!draft) return;
    close();
    remove(id);
    save();
    Composer.SetText(draft.text);
    Composer.Focus();
  };

  const open = () => {
    if (drafts.Get().length === 0) return;
    row.Set(0);
    // The keyboard goes to the list, so Enter does not reach the prompt.
    Layout.Focus("list");
  };

  const pick = () => {
    const list = drafts.Get();
    if (list.length === 1) restore(list[0].id);
    else if (isOpen()) leave();
    else open();
  };

  ctx.AddCommand({
    id: "toggle",
    title: "Stash or restore prompt",
    section: "prompt",
    bind: "ctrl+s",
    editable: true,
    enabled: () => Composer.Active(),
    run: () => {
      if (!Composer.Active()) return false;
      close();
      if (Composer.Text().trim()) save();
      else if (drafts.Get().length === 1) restore(drafts.Get()[0].id);
      else open();
    },
  });

  ctx.AddCommand({
    id: "open",
    title: "Open stashed prompts",
    section: "prompt",
    enabled: () => Composer.Active() && drafts.Get().length > 0,
    run: open,
  });

  const step = (by) => {
    const count = drafts.Get().length;
    row.Set((active() + by + count) % count);
  };
  const onKey = (event) => {
    if (!isOpen()) return;
    const draft = drafts.Get()[active()];
    switch (event.keyName) {
      case "ArrowUp": return step(-1);
      case "ArrowDown": return step(1);
      case "Enter": return restore(draft.id);
      case "Delete":
      case "Backspace":
        remove(draft.id);
        if (!isOpen()) Composer.Focus();
        return;
      case "Escape": return leave();
    }
  };

  // Typing carries on in the prompt, with the list out of the way.
  Composer.TextChanged.Connect((text) => {
    if (text && isOpen()) close();
  });

  const preview = (text) => text.trim().replace(/\s+/g, " ").slice(0, 200);

  ctx.AddSlot({
    id: "badge",
    at: "composer.before",
    render: (view) => {
      const list = drafts.Get();
      if (list.length === 0) return null;
      const at = isOpen() ? active() : -1;

      const rows = list.map((draft, index) =>
        ui.row({
          key: `row-${draft.id}`,
          w: "full",
          h: 28,
          px: 8,
          gap: 8,
          align: "center",
          radius: 4,
          fill: index === at ? "surface-hover" : undefined,
          // The pointer moves the same selection the arrow keys do, so only one row is lit.
          onHover: view.Handler((event) => {
            if (event.entered) row.Set(index);
          }),
          onPress: view.Handler(() => restore(draft.id)),
        }, [
          ui.col({ key: `text-${draft.id}`, grow: 1, shrink: true, minW: 0, clip: true, h: 20, justify: "center" }, [
            ui.text(preview(draft.text), { truncate: true }),
          ]),
          ui.button({
            key: `remove-${draft.id}`,
            text: "Remove",
            size: "small",
            variant: "ghost-muted",
            onPress: view.Handler(() => remove(draft.id)),
          }),
        ]));

      return ui.col({ key: "stash", w: "full", gap: 8, align: "end", pb: 8 }, [
        at >= 0 && ui.listbox({
          key: "list",
          w: 420,
          maxH: 240,
          scrollY: true,
          pad: 4,
          radius: 8,
          fill: "surface-1",
          shadow: "floating",
          focusGroup: true,
          label: "Stashed prompts",
          keys: ["ArrowUp", "ArrowDown", "Enter", "Delete", "Backspace", "Escape"],
          onKey: view.Handler(onKey),
        }, rows),
        ui.button({
          key: "badge",
          text: `${list.length} stashed`,
          variant: "neutral",
          onPress: view.Handler(pick),
        }),
      ]);
    },
  });
});
