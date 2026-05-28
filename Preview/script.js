const foods = [
  { name: "กะเพราไข่ดาว", emoji: "🍳", category: "Thai", tags: ["quick", "comfort", "classic"], budget: "ประหยัด", serving: "กินคนเดียว", note: "เร็ว อิ่ม คุ้นเคย และเหมาะกับวันที่ไม่อยากคิดเยอะ", keywords: ["กะเพรา", "อาหารตามสั่ง", "Thai food"], color: "#f6de74" },
  { name: "ชาบู", emoji: "🥘", category: "Comfort", tags: ["sharing", "warm", "group"], budget: "จัดเต็ม", serving: "กินหลายคน", note: "ดีเวลามีหลายคน เพราะทุกคนเลือกของที่ชอบลงหม้อได้", keywords: ["ชาบู", "hot pot", "shabu"], color: "#a5e7b0" },
  { name: "ส้มตำ", emoji: "🌶️", category: "Spicy", tags: ["spicy", "fresh", "thai"], budget: "ประหยัด", serving: "กินสองคน", note: "รสจัด สด และตัดเลี่ยน เหมาะกับวันที่อยากตื่นตัว", keywords: ["ส้มตำ", "อาหารอีสาน", "papaya salad"], color: "#f4a6c9" },
  { name: "ราเมง", emoji: "🍜", category: "Japanese", tags: ["warm", "noodle", "cozy"], budget: "กลาง ๆ", serving: "กินคนเดียว", note: "ซุปอุ่น ๆ ช่วยให้มื้อเดี่ยวรู้สึกเป็นมื้อจริงขึ้น", keywords: ["ราเมง", "ramen", "Japanese noodle"], color: "#8cd8cb" },
  { name: "ข้าวหน้าเนื้อ", emoji: "🍚", category: "Japanese", tags: ["rice", "savory", "full"], budget: "กลาง ๆ", serving: "กินคนเดียว", note: "จานเดียวจบ เหมาะกับตอนหิวมากและอยากได้โปรตีนแน่น ๆ", keywords: ["ข้าวหน้าเนื้อ", "gyudon", "Japanese rice bowl"], color: "#f5b078" },
  { name: "ไก่ทอดเกาหลี", emoji: "🍗", category: "Korean", tags: ["crispy", "sharing", "sauce"], budget: "กลาง ๆ", serving: "กินสองคน", note: "กรอบ ซอสชัด แชร์ง่าย และเข้ากับวันที่อยากกินอะไรสนุก ๆ", keywords: ["ไก่ทอดเกาหลี", "Korean fried chicken"], color: "#f6de74" },
  { name: "พิซซ่า", emoji: "🍕", category: "Western", tags: ["party", "cheesy", "easy"], budget: "จัดเต็ม", serving: "กินหลายคน", note: "สั่งง่าย แบ่งง่าย เหมาะกับกลุ่มที่รสนิยมต่างกัน", keywords: ["พิซซ่า", "pizza"], color: "#a5e7b0" },
  { name: "หมูกระทะ", emoji: "🥓", category: "Comfort", tags: ["group", "grill", "fun"], budget: "จัดเต็ม", serving: "กินหลายคน", note: "เป็นมื้อกิจกรรม เหมาะกับวันที่อยากคุยยาว ๆ มากกว่ากินเร็ว", keywords: ["หมูกระทะ", "grill buffet", "bbq"], color: "#f4a6c9" },
];

const moods = [
  { key: "quick", label: "เร็ว ๆ" },
  { key: "comfort", label: "คอมฟอร์ต" },
  { key: "spicy", label: "เผ็ดแซ่บ" },
  { key: "fresh", label: "สดชื่น" },
  { key: "sharing", label: "กินด้วยกัน" },
  { key: "cozy", label: "อุ่น ๆ" },
  { key: "crispy", label: "กรอบ" },
  { key: "full", label: "อิ่มหนัก" },
];

const budgets = ["ประหยัด", "กลาง ๆ", "จัดเต็ม"];
const radiuses = [1, 3, 5, 10];

const app = document.querySelector(".screen");

let couple = {
  index: 0,
  turn: 1,
  p1: new Set(),
  p2: new Set(),
  match: null,
};

let group = {
  picks: [],
  playerCount: 3,
  currentPlayer: 1,
  playerPicks: {},
  phase: "setup",
  rotation: 0,
};

let soloState = {
  mood: null,
  budget: null,
  selected: null,
  recent: [],
};

let mapState = {
  radius: 3,
};

function shell(content) {
  app.innerHTML = content;
  bindGlobalButtons();
  bindPressFeedback();
}

function home() {
  shell(`
    <header class="top-row">
      <span class="pill">WHAT TO EAT?</span>
      <span class="pill butter">☰</span>
    </header>

    <section class="hero">
      <h1>วันนี้กินอะไรดี?</h1>
      <p>Pick a playful mode and let one phone help everyone decide faster.</p>
    </section>

    <section class="illustration-card" aria-label="Soft illustration of a cozy food choice scene">
      <div class="art-tile tile-window"><span></span><i></i><b></b></div>
      <div class="art-tile tile-table"><span></span><i></i><b></b></div>
      <div class="art-tile tile-street"><span></span><i></i><b></b></div>
      <div class="art-tile tile-bowl"><span></span><i></i><b>🍜</b></div>
    </section>

    <section class="decision-kit">
      <div class="library-head">
        <h2>Decision kit</h2>
        <span>less debating</span>
      </div>
      <div class="kit-grid">
        ${kitItem("Mood", "8 filters", "☺")}
        ${kitItem("Budget", "3 tiers", "฿")}
        ${kitItem("Solo", "avoid repeats", "↻")}
        ${kitItem("Maps", "nearby search", "⌖")}
      </div>
    </section>

    <section class="modes">
      <h2>Choose your mood</h2>
      ${modeButton("solo", "🍳", "Solo Mode", "ฉายเดี่ยว", "Tap once and let the app pick a menu for you.", "butter-card")}
      ${modeButton("couple", "💞", "Couple Mode", "คู่รัก", "Take turns swiping food cards on one device until you match.", "pink-card")}
      ${modeButton("group", "🎡", "Group Mode", "แก๊งเพื่อน / ครอบครัว", "Pass the phone around, collect picks, then spin the roulette.", "mint-card")}
    </section>

    <section class="food-library">
      <div class="library-head">
        <h2>Mock menu library</h2>
        <span>Ready for Step 2</span>
      </div>
      <div class="food-grid">
        ${foods.map(food => `<span>${food.emoji} ${food.name}</span>`).join("")}
      </div>
    </section>
  `);
}

function modeButton(mode, emoji, title, thai, desc, colorClass) {
  return `
    <button class="mode-card ${colorClass}" data-mode="${mode}">
      <span class="emoji">${emoji}</span>
      <span>
        <strong>${title}</strong>
        <b>${thai}</b>
        <small>${desc}</small>
      </span>
      <i>›</i>
    </button>
  `;
}

function backButton() {
  return `<button class="back-button" data-back>‹ Home</button>`;
}

function bindGlobalButtons() {
  document.querySelectorAll("[data-mode]").forEach((button) => {
    button.addEventListener("click", () => {
      button.classList.add("is-pressed");
      setTimeout(() => {
        if (button.dataset.mode === "solo") solo();
        if (button.dataset.mode === "couple") {
          couple = { index: 0, turn: 1, p1: new Set(), p2: new Set(), match: null };
          coupleScreen();
        }
        if (button.dataset.mode === "group") groupScreen();
      }, 160);
    });
  });

  document.querySelectorAll("[data-back]").forEach((button) => {
    button.addEventListener("click", home);
  });
}

function kitItem(title, value, icon) {
  return `
    <div class="kit-item">
      <span>${icon}</span>
      <b>${title}</b>
      <small>${value}</small>
    </div>
  `;
}

function bindPressFeedback() {
  document.querySelectorAll("button").forEach((button) => {
    if (button.dataset.pressBound) return;
    button.dataset.pressBound = "true";

    const release = () => button.classList.remove("is-pressed");

    button.addEventListener("pointerdown", () => {
      if (button.disabled) return;
      button.classList.add("is-pressed");
    });
    button.addEventListener("pointerup", release);
    button.addEventListener("pointercancel", release);
    button.addEventListener("pointerleave", release);
    button.addEventListener("blur", release);
  });
}

function filteredSoloFoods() {
  return foods.filter((food) => {
    const moodMatches = soloState.mood ? food.tags.includes(soloState.mood) : true;
    const budgetMatches = soloState.budget ? food.budget === soloState.budget : true;
    return moodMatches && budgetMatches;
  });
}

function randomFrom(items) {
  return items[Math.floor(Math.random() * items.length)];
}

function solo(rolling = false) {
  const food = soloState.selected;
  const matches = filteredSoloFoods();
  shell(`
    ${backButton()}
    <section class="play-screen solo-screen">
      <h1>Solo Mode</h1>
      <p>Pick a mood and budget first, then FoodMood chooses from a smarter shortlist.</p>
      <div class="filter-panel">
        <div class="library-head">
          <h2>Decision filters</h2>
          <span>${matches.length} matches</span>
        </div>
        <small>Mood</small>
        <div class="chip-row">
          ${filterButton("mood", "", "อะไรก็ได้", soloState.mood === null)}
          ${moods.map(mood => filterButton("mood", mood.key, mood.label, soloState.mood === mood.key)).join("")}
        </div>
        <small>Budget</small>
        <div class="chip-row">
          ${filterButton("budget", "", "ทุกงบ", soloState.budget === null)}
          ${budgets.map(budget => filterButton("budget", budget, budget, soloState.budget === budget)).join("")}
        </div>
      </div>
      <div class="result-card" style="background:${food?.color || "#f6de74"}">
        <div class="result-emoji ${rolling ? "rolling" : ""}">${food?.emoji || (matches.length ? "🎲" : "🫙")}</div>
        <h2>${food?.name || (matches.length ? "Ready to decide" : "No menu fits yet")}</h2>
        <p>${food?.category || (matches.length ? "FoodMood will avoid the last few picks when it can." : "Try loosening one filter so the shortlist has room to breathe.")}</p>
      </div>
      <button class="primary-button" id="randomButton" ${matches.length === 0 ? "disabled" : ""}>${rolling ? "Rolling..." : `Pick from ${matches.length} menus`}</button>
      ${food ? `
        <div class="why-card">
          <strong>Why this fits</strong>
          <p>${food.note}</p>
          <div class="tag-row">
            <span>${food.budget}</span>
            <span>${food.serving}</span>
            ${food.tags.map(tag => `<span>${tag}</span>`).join("")}
          </div>
        </div>
        <div class="nearby-card">
          <div class="library-head">
            <h2>Find nearby</h2>
            <span>${mapState.radius} km</span>
          </div>
          <p>Open Google Maps with this food type and your preferred search radius.</p>
          <div class="chip-row">
            ${radiuses.map(radius => radiusButton(radius)).join("")}
          </div>
          <a class="map-button" href="${googleMapsUrl(food)}" target="_blank" rel="noopener">
            <span>⌖</span>
            Open Maps
            <b>${mapState.radius} km</b>
          </a>
        </div>
      ` : ""}
    </section>
  `);

  document.querySelectorAll("[data-filter]").forEach(button => {
    button.addEventListener("click", () => {
      const type = button.dataset.filter;
      const value = button.dataset.value || null;
      if (type === "mood") soloState.mood = value;
      if (type === "budget") soloState.budget = value;
      soloState.selected = null;
      solo(false);
    });
  });

  document.querySelectorAll("[data-radius]").forEach(button => {
    button.addEventListener("click", () => {
      mapState.radius = Number(button.dataset.radius);
      solo(false);
    });
  });

  document.querySelector("#randomButton").addEventListener("click", () => {
    if (matches.length === 0) return;
    let count = 0;
    const interval = setInterval(() => {
      soloState.selected = randomFrom(filteredSoloFoods());
      solo(true);
      count += 1;
      if (count > 10) {
        clearInterval(interval);
        const fresh = filteredSoloFoods().filter(food => !soloState.recent.includes(food.name));
        const candidates = fresh.length ? fresh : filteredSoloFoods();
        soloState.selected = randomFrom(candidates);
        soloState.recent = [...soloState.recent, soloState.selected.name].slice(-3);
        solo(false);
      }
    }, 80);
  });
}

function filterButton(type, value, label, active) {
  return `<button class="filter-chip ${active ? "active" : ""}" data-filter="${type}" data-value="${value}">${label}</button>`;
}

function radiusButton(radius) {
  return `<button class="filter-chip ${mapState.radius === radius ? "active" : ""}" data-radius="${radius}">${radius} km</button>`;
}

function googleMapsUrl(food) {
  const query = `${food.keywords.join(" ")} near me within ${mapState.radius} km`;
  return `https://www.google.com/maps/search/?api=1&query=${encodeURIComponent(query)}`;
}

function nearbyCard(food, copy = "Open Google Maps with this food type and your preferred search radius.") {
  return `
    <div class="nearby-card">
      <div class="library-head">
        <h2>Find nearby</h2>
        <span>${mapState.radius} km</span>
      </div>
      <p>${copy}</p>
      <div class="chip-row">
        ${radiuses.map(radius => radiusButton(radius)).join("")}
      </div>
      <a class="map-button" href="${googleMapsUrl(food)}" target="_blank" rel="noopener">
        <span>⌖</span>
        Open Maps
        <b>${mapState.radius} km</b>
      </a>
    </div>
  `;
}

function bindRadiusButtons(render) {
  document.querySelectorAll("[data-radius]").forEach(button => {
    button.addEventListener("click", () => {
      mapState.radius = Number(button.dataset.radius);
      render();
    });
  });
}

function coupleScreen() {
  if (couple.match) {
    shell(`
      ${backButton()}
      <section class="play-screen">
        <h1>It's a match!</h1>
        <div class="result-card pink-card">
          <div class="result-emoji">${couple.match.emoji}</div>
          <h2>${couple.match.name}</h2>
          <p>${couple.match.category}</p>
        </div>
        ${nearbyCard(couple.match, "Both of you matched this menu. Pick a radius and open nearby restaurants.")}
        <button class="primary-button" id="coupleRestart">Play again</button>
      </section>
    `);
    bindRadiusButtons(coupleScreen);
    document.querySelector("#coupleRestart").addEventListener("click", () => {
      couple = { index: 0, turn: 1, p1: new Set(), p2: new Set(), match: null };
      coupleScreen();
    });
    return;
  }

  if (couple.index >= foods.length) {
    shell(`
      ${backButton()}
      <section class="play-screen">
        <h1>No match yet 🥲</h1>
        <p>Try again with a different mood.</p>
        <button class="primary-button" id="coupleRestart">Restart swipes</button>
      </section>
    `);
    document.querySelector("#coupleRestart").addEventListener("click", () => {
      couple = { index: 0, turn: 1, p1: new Set(), p2: new Set(), match: null };
      coupleScreen();
    });
    return;
  }

  const food = foods[couple.index];
  shell(`
    ${backButton()}
    <section class="play-screen">
      <h1>Couple Mode</h1>
      <p>Player ${couple.turn} swipe • ${couple.index + 1}/${foods.length}</p>
      <p class="gesture-hint">Drag right to like • Drag left to skip</p>
      <div class="swipe-card draggable-card" id="coupleCard" style="background:${food.color}">
        <div class="result-emoji">${food.emoji}</div>
        <h2>${food.name}</h2>
        <p>${food.category}</p>
        <div class="tag-row">${food.tags.map(tag => `<span>${tag}</span>`).join("")}</div>
        <strong class="swipe-label" id="swipeLabel"></strong>
      </div>
      <div class="choice-row hint-row">
        <span>← skip</span>
        <span>like →</span>
      </div>
    </section>
  `);

  bindSwipeCard();
}

function bindSwipeCard() {
  const card = document.querySelector("#coupleCard");
  const label = document.querySelector("#swipeLabel");
  let startX = 0;
  let currentX = 0;
  let dragging = false;

  const start = (clientX) => {
    startX = clientX;
    currentX = 0;
    dragging = true;
    card.style.transition = "none";
  };

  const move = (clientX) => {
    if (!dragging) return;
    currentX = clientX - startX;
    const rotate = currentX / 18;
    card.style.transform = `translateX(${currentX}px) rotate(${rotate}deg)`;
    if (Math.abs(currentX) > 40) {
      label.textContent = currentX > 0 ? "LIKE" : "SKIP";
      label.className = `swipe-label ${currentX > 0 ? "like" : "skip"}`;
    } else {
      label.textContent = "";
    }
  };

  const end = () => {
    if (!dragging) return;
    dragging = false;
    card.style.transition = "transform 240ms cubic-bezier(.18,.84,.25,1.04)";
    if (currentX > 90) {
      card.style.transform = "translateX(460px) rotate(24deg)";
      setTimeout(() => chooseCouple(true), 150);
    } else if (currentX < -90) {
      card.style.transform = "translateX(-460px) rotate(-24deg)";
      setTimeout(() => chooseCouple(false), 150);
    } else {
      card.style.transform = "translateX(0) rotate(0)";
      label.textContent = "";
    }
  };

  card.addEventListener("pointerdown", (event) => {
    card.setPointerCapture(event.pointerId);
    start(event.clientX);
  });
  card.addEventListener("pointermove", (event) => move(event.clientX));
  card.addEventListener("pointerup", end);
  card.addEventListener("pointercancel", end);
}

function chooseCouple(liked) {
  const food = foods[couple.index];
  if (liked) {
    if (couple.turn === 1) couple.p1.add(food.name);
    if (couple.turn === 2) couple.p2.add(food.name);
  }
  if (couple.p1.has(food.name) && couple.p2.has(food.name)) {
    couple.match = food;
    coupleScreen();
    return;
  }
  if (couple.turn === 2) couple.index += 1;
  couple.turn = couple.turn === 1 ? 2 : 1;
  coupleScreen();
}

function groupScreen(winner = null) {
  if (group.phase === "setup") {
    groupSetup();
    return;
  }
  if (group.phase === "picking") {
    groupPicking();
    return;
  }
  groupRoulette(winner);
}

function groupSetup() {
  shell(`
    ${backButton()}
    <section class="play-screen">
      <h1>Group Mode</h1>
      <p>How many people are eating together?</p>
      <div class="player-count-card">
        <button class="round-button" id="minusPlayer">−</button>
        <strong>${group.playerCount}</strong>
        <button class="round-button" id="plusPlayer">+</button>
      </div>
      <small class="gesture-hint">Minimum 2 • Maximum 12</small>
      <button class="primary-button" id="startGroup">Start picking</button>
    </section>
  `);
  document.querySelector("#minusPlayer").addEventListener("click", () => {
    group.playerCount = Math.max(2, group.playerCount - 1);
    groupSetup();
  });
  document.querySelector("#plusPlayer").addEventListener("click", () => {
    group.playerCount = Math.min(12, group.playerCount + 1);
    groupSetup();
  });
  document.querySelector("#startGroup").addEventListener("click", () => {
    group.currentPlayer = 1;
    group.playerPicks = {};
    group.phase = "picking";
    groupPicking();
  });
}

function currentGroupPicks() {
  return group.playerPicks[group.currentPlayer] || [];
}

function groupPicking() {
  const picks = currentGroupPicks();
  shell(`
    ${backButton()}
    <section class="play-screen">
      <h1>Player ${group.currentPlayer}</h1>
      <p>Choose one or more menus, then pass the phone to the next person.</p>
      <div class="food-grid pick-grid">
        ${foods.map(food => `<button class="${picks.includes(food.name) ? "picked" : ""}" data-pick="${food.name}">${food.emoji} ${food.name}</button>`).join("")}
      </div>
      <button class="primary-button" id="nextPlayer" ${picks.length === 0 ? "disabled" : ""}>
        ${group.currentPlayer === group.playerCount ? "Go to roulette" : "Next player"}
      </button>
    </section>
  `);
  document.querySelectorAll("[data-pick]").forEach(button => {
    button.addEventListener("click", () => {
      const name = button.dataset.pick;
      const next = currentGroupPicks();
      if (next.includes(name)) {
        group.playerPicks[group.currentPlayer] = next.filter(item => item !== name);
      } else {
        group.playerPicks[group.currentPlayer] = [...next, name];
      }
      groupPicking();
    });
  });
  document.querySelector("#nextPlayer").addEventListener("click", () => {
    if (group.currentPlayer < group.playerCount) {
      group.currentPlayer += 1;
      groupPicking();
    } else {
      group.phase = "roulette";
      groupRoulette();
    }
  });
}

function rouletteCandidates() {
  return [...new Set(Object.values(group.playerPicks).flat())]
    .map(name => foods.find(food => food.name === name))
    .filter(Boolean);
}

function weightedRouletteCandidates() {
  return Object.values(group.playerPicks).flat()
    .map(name => foods.find(food => food.name === name))
    .filter(Boolean);
}

function voteCount(foodName) {
  return Object.values(group.playerPicks).flat().filter(name => name === foodName).length;
}

function groupRoulette(winner = null) {
  const candidates = rouletteCandidates();
  const weightedCandidates = weightedRouletteCandidates();
  shell(`
    ${backButton()}
    <section class="play-screen">
      <h1>Group Roulette</h1>
      <p>${group.playerCount} players picked ${candidates.length} menus. More votes now mean better odds.</p>
      <div class="roulette" style="transform:rotate(${group.rotation}deg)">
        ${candidates.map((food, index) => `<span style="--turn:${index * (360 / Math.max(candidates.length, 1))}deg">${food.emoji}</span>`).join("")}
        <b>🎡</b>
      </div>
      ${winner ? `
        <div class="winner-card">Tonight's pick: <strong>${winner.emoji} ${winner.name}</strong><small>${voteCount(winner.name)} vote${voteCount(winner.name) === 1 ? "" : "s"} helped this win</small></div>
        ${nearbyCard(winner, "This is the table pick. Choose a search radius and open nearby restaurants.")}
      ` : ""}
      <button class="primary-button" id="spinButton" ${candidates.length < 2 ? "disabled" : ""}>Spin the table</button>
      <button class="secondary-button" id="restartGroup">Start over</button>
    </section>
  `);

  if (winner) {
    bindRadiusButtons(() => groupRoulette(winner));
  }

  document.querySelector("#spinButton").addEventListener("click", () => {
    group.rotation += 1440 + Math.floor(Math.random() * 420);
    const winner = randomFrom(weightedCandidates);
    groupRoulette(winner);
  });
  document.querySelector("#restartGroup").addEventListener("click", () => {
    group = { picks: [], playerCount: 3, currentPlayer: 1, playerPicks: {}, phase: "setup", rotation: 0 };
    groupSetup();
  });
}

home();
