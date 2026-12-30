// Makes the theme switch in the menu bar toggle between two modes only: light and dark.
// al_folio_core's theme.js cycles light -> dark -> system; this replaces two of its global
// functions so the "system" step is skipped. A visitor who has not chosen yet starts in
// whichever mode their device prefers. Loaded at the end of <head> by
// _plugins/theme_two_modes.rb.

determineThemeSetting = () => {
  const saved = localStorage.getItem("theme");
  if (saved == "dark" || saved == "light") return saved;
  return window.matchMedia && window.matchMedia("(prefers-color-scheme: dark)").matches ? "dark" : "light";
};

toggleThemeSetting = () => {
  setThemeSetting(determineThemeSetting() == "dark" ? "light" : "dark");
};

document.documentElement.setAttribute("data-theme-setting", determineThemeSetting());
applyTheme();
