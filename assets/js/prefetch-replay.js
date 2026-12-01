document.querySelectorAll('.prefetch-replay').forEach(figure => {
  const transcript = figure.querySelector('.step-transcript');
  const steps = [...transcript.children].map(item => item.textContent.trim());
  const caption = figure.querySelector('.step-caption');
  const controls = figure.querySelector('.step-buttons');
  const [previous, next, restart] = controls.children;
  const ticks = [...figure.querySelectorAll('.timeline-step')];
  let step = 0;

  function show(index) {
    if (index < 0 || index >= steps.length) return;
    step = index;
    ticks.forEach((tick, i) => tick.classList.toggle('active-tick', i === step));
    previous.setAttribute('aria-disabled', step === 0);
    next.setAttribute('aria-disabled', step === steps.length - 1);
    caption.textContent = `Step ${step + 1} of ${steps.length}: ${steps[step]}`;
  }

  previous.addEventListener('click', () => show(step - 1));
  next.addEventListener('click', () => show(step + 1));
  restart.addEventListener('click', () => show(0));
  show(0);
  transcript.hidden = true;
  caption.hidden = controls.hidden = false;
});
