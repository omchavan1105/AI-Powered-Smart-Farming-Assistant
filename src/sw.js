import { clientsClaim } from "workbox-core";
import { cleanupOutdatedCaches, matchPrecache, precacheAndRoute } from "workbox-precaching";
import { registerRoute } from "workbox-routing";
import { CacheFirst, NetworkFirst, NetworkOnly } from "workbox-strategies";
import { CacheableResponsePlugin } from "workbox-cacheable-response";
import { ExpirationPlugin } from "workbox-expiration";

self.skipWaiting();
clientsClaim();
cleanupOutdatedCaches();

// Precache static build assets, icons, and /offline.html
precacheAndRoute(self.__WB_MANIFEST);

// 1. STRICT NETWORK-ONLY RULES:
// Never cache Supabase Auth, Postgres REST API, Edge Functions, Storage,
// live Weather APIs, AGMARKNET Market APIs, or Gemini AI endpoints.
registerRoute(
  ({ url, request }) => {
    if (request.method !== "GET") return true;
    const host = url.hostname.toLowerCase();
    return (
      host.endsWith(".supabase.co") ||
      host.includes("api.openweathermap.org") ||
      host.includes("api.open-meteo.com") ||
      host.includes("api.data.gov.in") ||
      host.includes("generativelanguage.googleapis.com") ||
      url.pathname.startsWith("/auth/") ||
      url.pathname.startsWith("/rest/") ||
      url.pathname.startsWith("/functions/") ||
      url.pathname.startsWith("/storage/")
    );
  },
  new NetworkOnly()
);

// 2. Google Fonts stylesheets & font files
registerRoute(
  ({ url }) =>
    url.origin === "https://fonts.googleapis.com" ||
    url.origin === "https://fonts.gstatic.com",
  new CacheFirst({
    cacheName: "google-fonts-cache",
    plugins: [
      new CacheableResponsePlugin({ statuses: [0, 200] }),
      new ExpirationPlugin({ maxEntries: 16, maxAgeSeconds: 60 * 60 * 24 * 365 }),
    ],
  })
);

// 3. Local static crop icons and images
registerRoute(
  ({ request, sameOrigin }) =>
    sameOrigin && (request.destination === "image" || request.destination === "font"),
  new CacheFirst({
    cacheName: "static-media-cache",
    plugins: [
      new CacheableResponsePlugin({ statuses: [0, 200] }),
      new ExpirationPlugin({ maxEntries: 100, maxAgeSeconds: 60 * 60 * 24 * 30 }),
    ],
  })
);

// 4. App Navigation (HTML): NetworkFirst so online sessions and updates stay fresh,
// falling back to cached /offline.html when the device has no connection.
const navigationStrategy = new NetworkFirst({
  cacheName: "app-pages-cache",
  networkTimeoutSeconds: 5,
  plugins: [new CacheableResponsePlugin({ statuses: [200] })],
});

registerRoute(
  ({ request }) => request.mode === "navigate",
  async ({ event, request, url }) => {
    try {
      const response = await navigationStrategy.handle({ event, request, url });
      if (response) return response;
    } catch {
      // Network error & not in runtime page cache -> fall back cleanly below
    }

    const offlineResponse =
      (await matchPrecache("/offline.html")) || (await matchPrecache("offline.html"));
    if (offlineResponse) return offlineResponse;

    return new Response("Offline — please check your internet connection.", {
      status: 503,
      headers: { "Content-Type": "text/plain; charset=utf-8" },
    });
  }
);
