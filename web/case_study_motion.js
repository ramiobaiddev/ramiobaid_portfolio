/**
 * Case Study Motion Engine
 * Powered by pure JavaScript & IntersectionObserver
 * - Smooth Number Counting on Metrics & Performance Challenges (0 -> 100+, 0.0 -> 5.0, 0 -> 60 FPS)
 * - Mockup focal zoom & Wireframe hover micro-interactions
 */
(() => {
  let counterObserver = null;
  let controller = null;
  const activeRafs = new Set();

  const parseValue = (text) => {
    const cleaned = text.trim();
    const floatMatch = cleaned.match(/^([0-9]+\.[0-9]+)(.*)$/);
    if (floatMatch) {
      return { target: parseFloat(floatMatch[1]), suffix: floatMatch[2], isFloat: true };
    }
    const intMatch = cleaned.match(/^([+-]?[0-9]+)(.*)$/);
    if (intMatch) {
      return { target: parseInt(intMatch[1], 10), suffix: intMatch[2], isFloat: false };
    }
    return null;
  };

  const animateCounter = (el) => {
    const originalText = el.dataset.targetValue || el.innerText;
    el.dataset.targetValue = originalText;

    const parsed = parseValue(originalText);
    if (!parsed) return;

    const duration = 1600;
    const startTime = performance.now();

    const updateNumber = (now) => {
      const elapsed = now - startTime;
      const progress = Math.min(1, elapsed / duration);
      const easeOut = 1 - Math.pow(1 - progress, 4);
      const current = parsed.target * easeOut;

      if (parsed.isFloat) {
        el.innerText = `${current.toFixed(1)}${parsed.suffix}`;
      } else {
        const rounded = Math.round(current);
        const prefix = parsed.target < 0 && rounded > 0 ? '-' : '';
        el.innerText = `${prefix}${rounded}${parsed.suffix}`;
      }

      if (progress < 1) {
        const id = requestAnimationFrame(updateNumber);
        activeRafs.add(id);
      } else {
        el.innerText = originalText;
      }
    };

    const id = requestAnimationFrame(updateNumber);
    activeRafs.add(id);
  };

  const init = ({ isReducedMotion = false } = {}) => {
    destroy();

    if (!document.querySelector('.case-study-hero, .cs-stripe-num, .cs-challenge-metric, .cs-wireframe-card')) {
      return;
    }

    controller = new AbortController();

    // 1. Animated Number Counter Engine
    const counterElements = document.querySelectorAll('.cs-stripe-num, .cs-challenge-metric');
    if (counterElements.length && !isReducedMotion) {
      counterObserver = new IntersectionObserver(
        (entries, observer) => {
          entries.forEach((entry) => {
            if (entry.isIntersecting) {
              animateCounter(entry.target);
              observer.unobserve(entry.target);
            }
          });
        },
        { threshold: 0.25 }
      );

      counterElements.forEach((el) => {
        el.dataset.targetValue = el.innerText;
        counterObserver.observe(el);
      });
    }

    // 2. Subtle Scroll-Linked Hero Mockup Parallax (desktop only)
    const mockupWrapper = document.querySelector('.cs-hero__mockup-wrapper');
    if (mockupWrapper && !isReducedMotion && window.innerWidth >= 820) {
      let ticking = false;
      const updateParallax = () => {
        const y = Math.min(40, Math.max(0, (window.scrollY || 0) * 0.08));
        mockupWrapper.style.transform = `translate3d(0, ${y.toFixed(1)}px, 0)`;
        ticking = false;
      };

      window.addEventListener(
        'scroll',
        () => {
          if (!ticking) {
            ticking = true;
            const id = requestAnimationFrame(updateParallax);
            activeRafs.add(id);
          }
        },
        { passive: true, signal: controller.signal }
      );
      updateParallax();
    }
  };

  const destroy = () => {
    if (counterObserver) {
      counterObserver.disconnect();
      counterObserver = null;
    }
    if (controller) {
      controller.abort();
      controller = null;
    }
    activeRafs.forEach((id) => cancelAnimationFrame(id));
    activeRafs.clear();
  };

  if (window.PortfolioMotion) {
    window.PortfolioMotion.register('caseStudyMotion', { init, destroy });
  } else if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', () => init(), { once: true });
  } else {
    init();
  }
})();
