/**
 * Global Scroll Progress Engine
 * Calculates scroll progress using requestAnimationFrame for 120fps smoothness.
 */
(() => {
  let controller = null;
  let rafId = null;

  const init = () => {
    destroy();
    controller = new AbortController();

    let bar = document.getElementById('scroll-progress-bar');
    if (!bar) {
      bar = document.createElement('div');
      bar.id = 'scroll-progress-bar';
      document.body.appendChild(bar);
    }

    let ticking = false;

    const updateProgress = () => {
      const scrollTop = window.scrollY || window.pageYOffset || document.documentElement.scrollTop || 0;
      const docHeight = document.documentElement.scrollHeight - window.innerHeight;
      const progress = docHeight > 0 ? Math.min(1, Math.max(0, scrollTop / docHeight)) : 0;

      bar.style.transform = `scaleX(${progress})`;
      ticking = false;
      rafId = null;
    };

    const scheduleUpdate = () => {
      if (!ticking) {
        ticking = true;
        rafId = requestAnimationFrame(updateProgress);
      }
    };

    window.addEventListener('scroll', scheduleUpdate, { passive: true, signal: controller.signal });
    window.addEventListener('resize', scheduleUpdate, { passive: true, signal: controller.signal });

    updateProgress();
  };

  const destroy = () => {
    if (controller) {
      controller.abort();
      controller = null;
    }
    if (rafId !== null) {
      cancelAnimationFrame(rafId);
      rafId = null;
    }
  };

  if (window.PortfolioMotion) {
    window.PortfolioMotion.register('progressBar', { init, destroy });
  } else if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', init, { once: true });
  } else {
    init();
  }
})();
