// Firefox preferences applied on every start. Copy into the profile directory
// (~/.config/mozilla/firefox/<profile>/user.js). Settings changed in the UI are
// reset to these values on restart; change them here instead.

// Privacy & tracking protection
user_pref("browser.contentblocking.category", "strict");
user_pref("dom.security.https_only_mode", true);
user_pref("dom.webnotifications.enabled", false);
user_pref("geo.enabled", false);
user_pref("network.http.referer.disallowCrossSiteRelaxingDefault.top_navigation", true);
user_pref("privacy.clearOnShutdown_v2.formdata", true);
user_pref("privacy.fingerprintingProtection", true);
user_pref("privacy.globalprivacycontrol.enabled", true);
user_pref("privacy.query_stripping.enabled", true);
user_pref("privacy.query_stripping.enabled.pbmode", true);
user_pref("privacy.trackingprotection.allow_list.convenience.enabled", false);
user_pref("privacy.trackingprotection.emailtracking.enabled", true);
user_pref("privacy.trackingprotection.enabled", true);
user_pref("privacy.trackingprotection.socialtracking.enabled", true);

// DNS over HTTPS (Quad9, no fallback)
user_pref("network.trr.custom_uri", "https://dns.quad9.net/dns-query");
user_pref("network.trr.mode", 3);
user_pref("network.trr.uri", "https://dns.quad9.net/dns-query");

// No prefetching or speculative connections
user_pref("network.dns.disablePrefetch", true);
user_pref("network.http.speculative-parallel-limit", 0);
user_pref("network.prefetch-next", false);

// Passwords & form autofill
user_pref("extensions.formautofill.addresses.enabled", false);
user_pref("extensions.formautofill.creditCards.enabled", false);
user_pref("signon.autofillForms", false);
user_pref("signon.formlessCapture.enabled", false);
user_pref("signon.rememberSignons", false);

// AI features
user_pref("browser.ai.control.default", "blocked");
user_pref("browser.ai.control.linkPreviewKeyPoints", "blocked");
user_pref("browser.ai.control.pdfjsAltText", "blocked");
user_pref("browser.ai.control.sidebarChatbot", "blocked");
user_pref("browser.ai.control.smartTabGroups", "blocked");
user_pref("browser.ai.control.translations", "available");
user_pref("browser.ml.chat.enabled", false);
user_pref("browser.ml.chat.page", false);
user_pref("browser.ml.linkPreview.enabled", false);
user_pref("browser.tabs.groups.smart.enabled", false);
user_pref("browser.tabs.groups.smart.userEnabled", false);
user_pref("browser.translations.automaticallyPopup", false);
user_pref("extensions.ml.enabled", false);
user_pref("pdfjs.enableAltText", false);

// New tab page, suggestions & recommendations
user_pref("browser.discovery.enabled", false);
user_pref("browser.newtabpage.activity-stream.asrouter.userprefs.cfr.addons", false);
user_pref("browser.newtabpage.activity-stream.asrouter.userprefs.cfr.features", false);
user_pref("browser.newtabpage.activity-stream.feeds.topsites", false);
user_pref("browser.newtabpage.activity-stream.showSponsoredCheckboxes", false);
user_pref("browser.newtabpage.activity-stream.showSponsoredTopSites", false);
user_pref("browser.search.suggest.enabled", false);
user_pref("browser.urlbar.autoFill", false);
user_pref("browser.urlbar.groupLabels.enabled", false);
user_pref("browser.urlbar.suggest.openpage", false);
user_pref("browser.urlbar.suggest.quickactions", false);
user_pref("browser.urlbar.trimURLs", false);

// Telemetry & caching
user_pref("browser.cache.disk.enable", false);
user_pref("browser.tabs.crashReporting.sendReport", false);

// Interface & behaviour
user_pref("accessibility.typeaheadfind.flashBar", 0);
user_pref("browser.backspace_action", 0);
user_pref("browser.fullscreen.autohide", false);
user_pref("browser.quitShortcut.disabled", true);
user_pref("browser.startup.page", 0);
user_pref("browser.tabs.hoverPreview.showThumbnails", false);
user_pref("browser.theme.content-theme", 1);
user_pref("browser.theme.toolbar-theme", 1);
user_pref("browser.toolbars.bookmarks.visibility", "never");
user_pref("browser.warnOnQuitShortcut", false);
user_pref("general.autoScroll", true);
user_pref("media.eme.enabled", true);
user_pref("sidebar.verticalTabs", true);
user_pref("widget.gtk.overlay-scrollbars.enabled", false);
