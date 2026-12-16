/**
 * Tactile Interactions Engine
 * - Subtle 3D pointer tilt on desktop (pointer: fine) for project cards & hero mockups
 * - Accessible click-to-expand lightbox for case study wireframes & gallery screens
 */
(() => {
  let controller = null;
  let lightboxEl = null;
  const activeTimers = new Set();

  const isDesktopPointer = () =>
    Boolean(window.matchMedia && window.matchMedia('(pointer: fine)').matches) &&
    window.innerWidth >= 820;

  // ---------------------------------------------------------------------------
  // 1. 3D Pointer Tilt
  // ---------------------------------------------------------------------------
  const bindTilt = (el, maxDeg, signal) => {
    let rafId = null;
    let targetRx = 0;
    let targetRy = 0;

    const applyTilt = () => {
      el.style.setProperty('--pm-rx', `${targetRx.toFixed(2)}deg`);
      el.style.setProperty('--pm-ry', `${targetRy.toFixed(2)}deg`);
      rafId = null;
    };

    el.classList.add('pm-tilt');

    el.addEventListener(
      'mousemove',
      (e) => {
        const rect = el.getBoundingClientRect();
        if (!rect.width || !rect.height) return;
        const nx = (e.clientX - rect.left) / rect.width - 0.5;
        const ny = (e.clientY - rect.top) / rect.height - 0.5;

        targetRy = nx * maxDeg * 2;
        targetRx = -ny * maxDeg * 2;

        el.style.setProperty('--pm-gx', `${((nx + 0.5) * 100).toFixed(1)}%`);
        el.style.setProperty('--pm-gy', `${((ny + 0.5) * 100).toFixed(1)}%`);

        if (!rafId) {
          rafId = requestAnimationFrame(applyTilt);
        }
      },
      { passive: true, signal }
    );

    el.addEventListener(
      'mouseleave',
      () => {
        targetRx = 0;
        targetRy = 0;
        if (!rafId) {
          rafId = requestAnimationFrame(applyTilt);
        }
      },
      { signal }
    );
  };

  // ---------------------------------------------------------------------------
  // 2. Case Study Screen Lightbox
  // ---------------------------------------------------------------------------
  const initLightbox = (signal) => {
    const screens = Array.from(
      document.querySelectorAll('.cs-wireframe-item img, .cs-gallery-item img, .cs-visual__screen img')
    );
    if (!screens.length) return;

    let currentIndex = 0;

    const ensureOverlay = () => {
      if (lightboxEl && document.body.contains(lightboxEl)) return lightboxEl;

      const overlay = document.createElement('div');
      overlay.className = 'pm-lightbox';
      overlay.setAttribute('role', 'dialog');
      overlay.setAttribute('aria-modal', 'true');
      overlay.setAttribute('aria-label', 'Screen preview');
      overlay.innerHTML = `
        <button type="button" class="pm-lightbox__close" aria-label="Close preview">&times;</button>
        <button type="button" class="pm-lightbox__nav pm-lightbox__nav--prev" aria-label="Previous screen">&#8249;</button>
        <figure class="pm-lightbox__stage">
          <img class="pm-lightbox__img" src="" alt="" />
          <figcaption class="pm-lightbox__caption"></figcaption>
        </figure>
        <button type="button" class="pm-lightbox__nav pm-lightbox__nav--next" aria-label="Next screen">&#8250;</button>
      `;
      document.body.appendChild(overlay);
      lightboxEl = overlay;
      return overlay;
    };

    const overlay = ensureOverlay();
    const imgEl = overlay.querySelector('.pm-lightbox__img');
    const captionEl = overlay.querySelector('.pm-lightbox__caption');
    const closeBtn = overlay.querySelector('.pm-lightbox__close');
    const prevBtn = overlay.querySelector('.pm-lightbox__nav--prev');
    const nextBtn = overlay.querySelector('.pm-lightbox__nav--next');

    const renderSlide = (index) => {
      currentIndex = (index + screens.length) % screens.length;
      const source = screens[currentIndex];
      imgEl.src = source.currentSrc || source.src;
      imgEl.alt = source.alt || 'Case study screen';
      captionEl.textContent = source.alt ? `${source.alt} (${currentIndex + 1} / ${screens.length})` : `${currentIndex + 1} / ${screens.length}`;
      const showNav = screens.length > 1;
      prevBtn.hidden = !showNav;
      nextBtn.hidden = !showNav;
    };

    const openAt = (index) => {
      renderSlide(index);
      overlay.classList.add('is-open');
      document.documentElement.style.overflow = 'hidden';
    };

    const close = () => {
      overlay.classList.remove('is-open');
      document.documentElement.style.overflow = '';
    };

    screens.forEach((img, index) => {
      img.classList.add('pm-inspectable');
      img.setAttribute('tabindex', '0');
      img.addEventListener('click', () => openAt(index), { signal });
      img.addEventListener(
        'keydown',
        (e) => {
          if (e.key === 'Enter' || e.key === ' ') {
            e.preventDefault();
            openAt(index);
          }
        },
        { signal }
      );
    });

    closeBtn.addEventListener('click', close, { signal });
    prevBtn.addEventListener('click', () => renderSlide(currentIndex - 1), { signal });
    nextBtn.addEventListener('click', () => renderSlide(currentIndex + 1), { signal });

    overlay.addEventListener(
      'click',
      (e) => {
        if (e.target === overlay) close();
      },
      { signal }
    );

    document.addEventListener(
      'keydown',
      (e) => {
        if (!overlay.classList.contains('is-open')) return;
        if (e.key === 'Escape') close();
        if (e.key === 'ArrowLeft') renderSlide(currentIndex - 1);
        if (e.key === 'ArrowRight') renderSlide(currentIndex + 1);
      },
      { signal }
    );
  };

  // ---------------------------------------------------------------------------
  // 3. Action Button Morphs (Download CV & Mailto Copy)
  // ---------------------------------------------------------------------------
  const initActionButtonMorphs = (isReducedMotion, signal) => {
    const schedule = (fn, ms) => {
      const id = setTimeout(() => {
        activeTimers.delete(id);
        fn();
      }, ms);
      activeTimers.add(id);
    };

    const spinnerSvg =
      '<svg class="pm-dl-spinner" viewBox="0 0 24 24" width="22" height="22" aria-hidden="true">' +
      '<circle cx="12" cy="12" r="9" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-dasharray="42 18" />' +
      '</svg>';

    const checkSvg =
      '<svg class="pm-dl-check" viewBox="0 0 24 24" width="20" height="20" aria-hidden="true">' +
      '<path d="M5 13l4 4L19 7" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round" />' +
      '</svg>';

    const prepButton = (btn) => {
      btn.classList.add('button--morph');
      if (!btn.dataset.originalHtml) {
        btn.dataset.originalHtml = btn.innerHTML;
      }
    };

    const showCompleteState = (btn, label, startWidth) => {
      btn.classList.remove('is-morphing');
      btn.classList.add('is-complete');
      btn.style.width = `${startWidth}px`;
      btn.innerHTML = `${checkSvg}<span>${label}</span>`;

      schedule(() => {
        btn.classList.remove('is-complete');
        btn.innerHTML = btn.dataset.originalHtml;
        btn.style.width = '';
        delete btn.dataset.morphing;
      }, 1800);
    };

    // A. Download CV buttons
    document.querySelectorAll('a.button[download]').forEach((btn) => {
      prepButton(btn);
      btn.addEventListener(
        'click',
        () => {
          if (btn.dataset.morphing === 'true') return;
          btn.dataset.morphing = 'true';
          const startWidth = Math.ceil(btn.getBoundingClientRect().width);
          btn.style.width = `${startWidth}px`;

          if (isReducedMotion) {
            showCompleteState(btn, 'Downloaded', startWidth);
            return;
          }

          btn.classList.add('is-morphing');
          btn.innerHTML = `${spinnerSvg}<span>Downloading...</span>`;
          schedule(() => showCompleteState(btn, 'Downloaded', startWidth), 550);
        },
        { signal }
      );
    });

    // B. Mailto ("Let's Talk") buttons: copy email + morph confirmation
    document.querySelectorAll('a.button[href^="mailto:"]').forEach((btn) => {
      prepButton(btn);
      btn.addEventListener(
        'click',
        () => {
          const email = (btn.getAttribute('href') || '').replace(/^mailto:/i, '').split('?')[0];
          if (email && navigator.clipboard && navigator.clipboard.writeText) {
            navigator.clipboard.writeText(email).catch(() => {});
          }

          if (btn.dataset.morphing === 'true') return;
          btn.dataset.morphing = 'true';
          const startWidth = Math.ceil(btn.getBoundingClientRect().width);

          const plane = btn.closest('.lets-ship-it')?.querySelector('.lsi-plane');
          if (plane && !isReducedMotion) {
            plane.classList.add('is-launching');
            schedule(() => plane.classList.remove('is-launching'), 700);
          }

          showCompleteState(btn, 'Email Copied', startWidth);
        },
        { signal }
      );
    });

    // C. Paper plane self-click takeoff
    if (!isReducedMotion) {
      document.querySelectorAll('.lsi-plane').forEach((plane) => {
        plane.addEventListener(
          'click',
          () => {
            if (plane.classList.contains('is-launching')) return;
            plane.classList.add('is-launching');
            schedule(() => plane.classList.remove('is-launching'), 700);
          },
          { signal }
        );
      });
    }
  };

  // ---------------------------------------------------------------------------
  // 4. Mobile Menu Open/Close Morph
  // ---------------------------------------------------------------------------
  const initMobileMenuMorph = (isReducedMotion, signal) => {
    const menus = document.querySelectorAll('details.mobile-menu');
    if (!menus.length || isReducedMotion) return;

    menus.forEach((menu) => {
      const summary = menu.querySelector('summary');

      const closeSmoothly = () => {
        if (!menu.open || menu.classList.contains('is-closing')) return;
        menu.classList.add('is-closing');
        const id = setTimeout(() => {
          activeTimers.delete(id);
          menu.classList.remove('is-closing');
          menu.removeAttribute('open');
        }, 240);
        activeTimers.add(id);
      };

      if (summary) {
        summary.addEventListener(
          'click',
          (e) => {
            if (menu.open) {
              e.preventDefault();
              closeSmoothly();
            }
          },
          { signal }
        );
      }

      menu.addEventListener(
        'click',
        (e) => {
          if (!menu.open) return;
          const backdrop = e.target.closest('.mobile-backdrop');
          const navLink = e.target.closest('.mobile-nav a');

          if (backdrop || navLink) {
            e.stopPropagation();
            closeSmoothly();
          }
        },
        { capture: true, signal }
      );
    });
  };

  // ---------------------------------------------------------------------------
  // Lifecycle
  // ---------------------------------------------------------------------------
  const init = ({ isReducedMotion = false } = {}) => {
    destroy();
    controller = new AbortController();

    if (!isReducedMotion && isDesktopPointer()) {
      document.querySelectorAll('.project-card').forEach((card) => {
        bindTilt(card, 2.5, controller.signal);
      });
      document.querySelectorAll('.cs-hero__mockup-img').forEach((mockup) => {
        bindTilt(mockup, 4, controller.signal);
      });
    }

    initLightbox(controller.signal);
    initActionButtonMorphs(isReducedMotion, controller.signal);
    initMobileMenuMorph(isReducedMotion, controller.signal);
  };

  const destroy = () => {
    activeTimers.forEach((id) => clearTimeout(id));
    activeTimers.clear();
    if (controller) {
      controller.abort();
      controller = null;
    }
    document.documentElement.style.overflow = '';
    if (lightboxEl) {
      lightboxEl.classList.remove('is-open');
    }
  };

  if (window.PortfolioMotion) {
    window.PortfolioMotion.register('tactileInteractions', { init, destroy });
  } else if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', () => init(), { once: true });
  } else {
    init();
  }
})();
