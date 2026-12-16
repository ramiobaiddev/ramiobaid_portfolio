/**
 * Scroll Reveal Engine
 * Uses the browser's native IntersectionObserver for buttery smooth 60-120fps performance.
 * Supports both section-level reveals and staggered child choreography.
 */
(() => {
  let observer = null;

  const STAGGER_GROUPS = [
    '.cs-vision__card',
    '.cs-challenge-card',
    '.cs-gallery-item',
    '.cs-wireframe-item',
  ];

  const applyStaggerIndices = () => {
    STAGGER_GROUPS.forEach((selector) => {
      const items = document.querySelectorAll(selector);
      if (!items.length) return;

      const parentCounters = new WeakMap();
      items.forEach((el) => {
        const parent = el.parentElement || document.body;
        const idx = parentCounters.get(parent) || 0;
        parentCounters.set(parent, idx + 1);
        el.style.setProperty('--pm-stagger', String(idx));
        el.classList.add('pm-reveal');
      });
    });
  };

  const init = ({ isReducedMotion = false } = {}) => {
    destroy();

    applyStaggerIndices();

    const targets = [
      '.about-me',
      '.projects-heading',
      '.projects-eyebrow',
      '.project-card',
      '.lets-ship-it',
      '.pm-reveal',
    ];

    const elementsToReveal = document.querySelectorAll(targets.join(', '));
    if (!elementsToReveal.length) return;

    elementsToReveal.forEach((el) => {
      if (el.classList.contains('projects-heading') || el.classList.contains('projects-eyebrow')) {
        el.classList.add('reveal');
      }
      if (isReducedMotion) {
        el.classList.add('is-revealed');
      }
    });

    if (isReducedMotion || !('IntersectionObserver' in window)) {
      elementsToReveal.forEach((el) => el.classList.add('is-revealed'));
      return;
    }

    observer = new IntersectionObserver(
      (entries, obs) => {
        entries.forEach((entry) => {
          if (entry.isIntersecting) {
            entry.target.classList.add('is-revealed');
            obs.unobserve(entry.target);
          }
        });
      },
      {
        root: null,
        rootMargin: '0px 0px -8% 0px',
        threshold: 0.1,
      }
    );

    elementsToReveal.forEach((el) => {
      if (!el.classList.contains('is-revealed')) {
        observer.observe(el);
      }
    });
  };

  const destroy = () => {
    if (observer) {
      observer.disconnect();
      observer = null;
    }
  };

  if (window.PortfolioMotion) {
    window.PortfolioMotion.register('scrollReveal', { init, destroy });
  } else if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', () => init(), { once: true });
  } else {
    init();
  }
})();
