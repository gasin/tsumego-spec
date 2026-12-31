(() => {
  'use strict';
  const host = document.getElementById('example-board');
  const root = host.attachShadow({ mode: 'open' });
  root.append(document.getElementById('example-panel').content.cloneNode(true));
  const problems = JSON.parse(document.getElementById('example-data').textContent);
  const ui = JSON.parse(document.getElementById('example-labels').textContent);
  const ja = document.documentElement.lang === 'ja';
  const separator = ja ? '、' : ', ';
  const toPlay = (color) => ui[color] + (ja ? '番' : ' to play');
  const $ = (id) => root.getElementById(id);
  const text = (id, value) => {
    $(id).textContent = value;
  };
  const icon = (d) => '<svg viewBox="0 0 24 24" aria-hidden="true"><path d="' + d + '"/></svg>';
  const prev = 'M15 5L8 12L15 19',
    next = 'M9 5L16 12L9 19';
  for (const [id, d] of Object.entries({
    prev,
    next,
    before: prev,
    after: next,
    start: 'M6 5V19 M18 5L11 12L18 19',
    end: 'M18 5V19 M6 5L13 12L6 19',
  }))
    $(id).innerHTML = icon(d);
  let index = 0,
    mode = 0,
    step = 0;
  const game = () => problems[index],
    line = () => game().lines[mode],
    last = () => line().length - 1;
  const letters = 'abcdefghijklmnopqrs',
    columns = 'ABCDEFGHJKLMNOPQRST';
  function coord(p) {
    return p === 'pass'
      ? ui.pass
      : columns[letters.indexOf(p[0])] + (game().size - letters.indexOf(p[1]));
  }
  function draw(s) {
    const g = game(),
      n = g.size,
      u = 42,
      pad = 40,
      w = 2 * pad + u * (n - 1),
      board = $('board');
    board.setAttribute('viewBox', '0 0 ' + w + ' ' + w);
    const pos = (p) => [pad + u * letters.indexOf(p[0]), pad + u * letters.indexOf(p[1])];
    let t =
      '<defs><radialGradient id="black" cx="32%" cy="24%" r="80%"><stop stop-color="#45494a"/><stop offset=".55" stop-color="#23292b"/><stop offset="1" stop-color="#101516"/></radialGradient><radialGradient id="white" cx="36%" cy="23%" r="80%"><stop stop-color="#fff"/><stop offset=".7" stop-color="#fffef8"/><stop offset="1" stop-color="#dedad2"/></radialGradient><linearGradient id="wood" x2="1" y2="0.8"><stop stop-color="#f8dfb1"/><stop offset="1" stop-color="#edc588"/></linearGradient></defs><rect width="100%" height="100%" fill="url(#wood)"/>';
    for (let i = 0; i < n; i++) {
      let a = pad + i * u,
        b = w - pad;
      t +=
        '<path d="M' +
        a +
        ' ' +
        pad +
        'V' +
        b +
        ' M' +
        pad +
        ' ' +
        a +
        'H' +
        b +
        '" stroke="#85643d" stroke-width="' +
        (i === 0 || i === n - 1 ? 1.45 : 1) +
        '"/>';
      t +=
        '<g class="letter" text-anchor="middle"><text x="' +
        a +
        '" y="15">' +
        columns[i] +
        '</text><text x="11" y="' +
        (a + 4) +
        '">' +
        (n - i) +
        '</text></g>';
    }
    if (n === 9)
      for (const p of ['cc', 'cg', 'gc', 'gg', 'ee']) {
        let [x, y] = pos(p);
        t += '<circle cx="' + x + '" cy="' + y + '" r="2.9" fill="#664723"/>';
      }
    for (let [p, c] of Object.entries(s.b)) {
      let [x, y] = pos(p);
      t +=
        '<circle cx="' +
        x +
        '" cy="' +
        (y + 1.8) +
        '" r="19.5" fill="#382309" opacity=".23"/><circle cx="' +
        x +
        '" cy="' +
        y +
        '" r="19.2" fill="url(#' +
        c +
        ')" stroke="' +
        (c === 'black' ? '#181c1c' : '#b6a88d') +
        '" stroke-width=".85"/>';
    }
    for (let p of g.q) {
      let [x, y] = pos(p),
        r = s.b[p] ? 11 : 14;
      t +=
        '<rect x="' +
        (x - r) +
        '" y="' +
        (y - r) +
        '" width="' +
        2 * r +
        '" height="' +
        2 * r +
        '" rx="3" stroke="' +
        (s.b[p] === 'black' ? '#99dbba' : '#167155') +
        '" stroke-dasharray="3 3" fill="none" stroke-width="' +
        (s.b[p] ? 1 : 1.35) +
        '"/>';
    }
    for (let p of s.target) {
      let [x, y] = pos(p);
      t +=
        '<path d="M' +
        x +
        ' ' +
        (y - 10) +
        'l-9 16h18Z" stroke="' +
        (s.b[p] === 'black' ? 'white' : '#223938') +
        '" stroke-width="2" fill="none"/>';
    }
    for (let p of s.ko) {
      let [x, y] = pos(p);
      t +=
        '<circle cx="' +
        x +
        '" cy="' +
        y +
        '" r="10" fill="#f6d6a1"/><text x="' +
        x +
        '" y="' +
        (y + 6) +
        '" fill="#a6341f" font-weight="bold" text-anchor="middle" font-size="17">K</text>';
    }
    if (s.move && s.move !== 'pass') {
      let [x, y] = pos(s.move);
      t +=
        '<circle cx="' +
        x +
        '" cy="' +
        y +
        '" r="6" fill="none" stroke="' +
        (s.b[s.move] === 'black' ? '#ff805a' : '#c34125') +
        '" stroke-width="3"/>';
    }
    board.innerHTML = t;
    const points = (list) => list.map(coord).join(separator) || ui.none;
    const stones = Object.entries(s.b).map(([p, c]) => ui[c] + (ja ? '' : ' ') + coord(p));
    const describe = (name, value) => name + (ja ? 'は' : ' – ') + value;
    const description = [
      g.title,
      s.move ? $('move').textContent : ui.start,
      toPlay(s.turn),
      describe(ui.target, points(s.target)),
      describe(ui.ko, points(s.ko)),
      describe(ui.region, points(g.q)),
      describe(ui.stones, stones.join(separator) || ui.none),
    ];
    board.setAttribute('aria-label', description.join(ja ? '。' : '. ') + (ja ? '。' : '.'));
  }
  function paint() {
    const g = game(),
      frames = line(),
      s = frames[step],
      who = step ? frames[step - 1].turn : s.turn;
    text('move', step ? ui[who] + ' ' + coord(s.move) : toPlay(who));
    $('stone').style.background = who === 'black' ? '#232b2b' : '#fff';
    text(
      'tag',
      s.paid
        ? ui.paid
        : !s.target.length
          ? ui.capture
          : step === last()
            ? ui.cycle
            : step === 0
              ? ui.start
              : '',
    );
    text('number', step + ' / ' + last() + (ja ? ' 手' : ''));
    text('comment', s.comment);
    $('track').max = last();
    $('track').value = step;
    const moveNumber = ja ? step + '手目 ' : 'Move ' + step + ', ';
    $('track').setAttribute('aria-valuetext', moveNumber + $('move').textContent);
    $('start').disabled = $('prev').disabled = step === 0;
    $('end').disabled = $('next').disabled = step === last();
    draw(s);
    const hash = '#' + g.id + (step || mode ? '/' + (mode ? 'aux' : 'main') + '/' + step : '');
    const edition = document.querySelector('a.edition[hreflang]');
    if (edition) edition.hash = hash;
    if (location.hash !== hash && (location.hash || step || index || mode)) {
      try {
        history.replaceState(history.state, '', hash);
      } catch {
        /* Offline reader */
      }
    }
  }

  function seek(i) {
    step = Math.min(last(), Math.max(0, i));
    paint();
  }

  function select(i, variation = 0, ply = 0) {
    index = Math.min(problems.length - 1, Math.max(i, 0));
    const g = game();
    mode = variation && g.lines.length > 1 ? 1 : 0;
    $('choose').value = index;
    $('before').disabled = index === 0;
    $('after').disabled = index === problems.length - 1;
    $('golver').href = g.link;
    $('aux').hidden = g.lines.length < 2;
    $('main').setAttribute('aria-pressed', mode === 0);
    $('aux').setAttribute('aria-pressed', mode === 1);
    text('best', g.best.map(coord).join(separator));
    text('result', g.value);
    seek(ply);
    for (const a of document.querySelectorAll('#mdbook-sidebar a[href*="examples.html#"]')) {
      if (a.hash === '#' + g.id) a.setAttribute('aria-current', 'location');
      else a.removeAttribute('aria-current');
    }
  }

  problems.forEach((g, i) => {
    const label = String(i + 1).padStart(2, '0') + (ja ? '　' : ' · ') + g.title;
    $('choose').add(new Option(label, i));
  });
  $('choose').onchange = (e) => select(Number(e.target.value));
  $('before').onclick = () => select(index - 1);
  $('after').onclick = () => select(index + 1);
  $('main').onclick = () => select(index);
  $('aux').onclick = () => select(index, 1);
  $('start').onclick = () => seek(0);
  $('prev').onclick = () => seek(step - 1);
  $('end').onclick = () => seek(last());
  $('next').onclick = () => seek(step + 1);
  $('track').oninput = (e) => seek(Number(e.target.value));

  // mdBook also uses the arrow keys to switch chapters.
  // When a native control has focus, allow its own key behavior without bubbling.
  root.addEventListener('keydown', (e) => {
    if (e.altKey || e.ctrlKey || e.metaKey || e.shiftKey) return;
    if (e.key !== 'ArrowRight' && e.key !== 'ArrowLeft') return;
    e.stopPropagation();
    if (['INPUT', 'SELECT'].includes(e.target.tagName)) return;
    e.preventDefault();
    seek(step + (e.key === 'ArrowRight' ? 1 : -1));
  });

  // Touching the slider should not open or close the book's navigation drawer.
  $('track').addEventListener('touchstart', (event) => event.stopPropagation(), { passive: true });

  // Handle chapter links locally even on hosts that strip .html from the URL.
  document.getElementById('mdbook-sidebar')?.addEventListener('click', (event) => {
    const link = event.target.closest('a');
    if (
      !link ||
      event.button !== 0 ||
      event.metaKey ||
      event.ctrlKey ||
      event.shiftKey ||
      event.altKey
    )
      return;
    const i = problems.findIndex((g) => '#' + g.id === link.hash);
    if (i < 0 || !link.pathname.endsWith('/v3/examples.html')) return;
    event.preventDefault();
    if (link.hash !== location.hash) history.pushState(null, '', link.hash);
    select(i);
    const drawer = document.getElementById('mdbook-sidebar-toggle-anchor');
    if (window.innerWidth < 620 && drawer?.checked) drawer.click();
    window.scrollTo(0, 0);
  });

  function loadPosition() {
    const [id, variation, ply] = location.hash.slice(1).split('/');
    const i = problems.findIndex((g) => g.id === id);
    select(i < 0 ? 0 : i, variation === 'aux' ? 1 : 0, /^\d+$/.test(ply) ? Number(ply) : 0);
  }
  window.addEventListener('hashchange', loadPosition);
  loadPosition();
  host.hidden = false;
})();
