const hud = document.getElementById('hud');
const meta = document.getElementById('meta');
const elId = document.getElementById('player-id');
const elTime = document.getElementById('game-time');

const bars = {
  health: document.getElementById('bar-health'),
  armor: document.getElementById('bar-armor'),
  stamina: document.getElementById('bar-stamina'),
  hunger: document.getElementById('bar-hunger'),
  thirst: document.getElementById('bar-thirst')
};

const vals = {
  health: document.getElementById('val-health'),
  armor: document.getElementById('val-armor'),
  stamina: document.getElementById('val-stamina')
};

function setBar(k, v) {
  const pct = Math.max(0, Math.min(100, Number(v) || 0));
  if (bars[k]) bars[k].style.width = `${pct}%`;
  if (vals[k]) vals[k].textContent = `${pct}%`;
}

window.addEventListener('message', ({ data: msg }) => {
  if (!msg) return;

  if (msg.action === 'toggle') {
    hud.classList.toggle('hidden', !msg.show);
    return;
  }

  if (msg.action === 'update' && msg.data) {
    const d = msg.data;
    hud.classList.toggle('hidden', !d.show);
    meta.style.display = d.showMeta ? 'inline-flex' : 'none';
    elId.textContent = `ID: ${d.id ?? 0}`;
    elTime.textContent = d.time ?? '00:00';

    setBar('health', d.health);
    setBar('armor', d.armor);
    setBar('stamina', d.stamina);
    setBar('hunger', d.hunger);
    setBar('thirst', d.thirst);
  }
});
