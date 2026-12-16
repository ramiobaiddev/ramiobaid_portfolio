/**
 * PortfolioMotion — Central Motion Lifecycle Coordinator
 * Manages module registration, clean teardown, and automatic re-initialization
 * across both initial page loads and client-side jaspr_router navigations.
 */
(() => {
  const modules = new Map();
  let remountScheduled = false;
  let lastPath = window.location.pathname;

  const isReducedMotion = () =>
    Boolean(window.matchMedia && window.matchMedia('(prefers-reduced-motion: reduce)').matches);

  const destroyAll = () => {
    modules.forEach((mod) => {
      if (typeof mod.destroy === 'function') {
        try {
          mod.destroy();
        } catch (err) {
          console.error(`[PortfolioMotion] Error destroying "${mod.name}":`, err);
        }
      }
    });
  };

  const initAll = () => {
    modules.forEach((mod) => {
      if (typeof mod.init === 'function') {
        try {
          mod.init({ isReducedMotion: isReducedMotion() });
        } catch (err) {
          console.error(`[PortfolioMotion] Error initializing "${mod.name}":`, err);
        }
      }
    });
  };

  const remount = () => {
    if (remountScheduled) return;
    remountScheduled = true;
    requestAnimationFrame(() => {
      remountScheduled = false;
      destroyAll();
      initAll();
    });
  };

  const register = (name, lifecycle) => {
    modules.set(name, { name, ...lifecycle });
    if (document.readyState !== 'loading') {
      lifecycle.init?.({ isReducedMotion: isReducedMotion() });
    }
  };

  const observeRouteChanges = () => {
    const main = document.querySelector('.main') || document.body;

    // 1. Observe direct page swaps inside .main
    if (window.MutationObserver && main) {
      const observer = new MutationObserver(() => {
        const currentPath = window.location.pathname;
        if (currentPath !== lastPath) {
          lastPath = currentPath;
          remount();
        }
      });
      observer.observe(main, { childList: true, subtree: true });
    }

    // 2. Browser back/forward navigation
    window.addEventListener('popstate', () => {
      lastPath = window.location.pathname;
      remount();
    });
  };

  const boot = () => {
    initAll();
    observeRouteChanges();
  };

  if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', boot, { once: true });
  } else {
    boot();
  }

  window.PortfolioMotion = {
    register,
    remount,
    isReducedMotion,
  };
})();
