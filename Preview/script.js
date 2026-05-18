const foods = [
  { name: "กะเพราไข่ดาว", emoji: "🍳", category: "Thai", tags: ["quick", "comfort", "classic"], color: "#f6de74" },
  { name: "ชาบู", emoji: "🥘", category: "Comfort", tags: ["sharing", "warm", "group"], color: "#a5e7b0" },
  { name: "ส้มตำ", emoji: "🌶️", category: "Spicy", tags: ["spicy", "fresh", "thai"], color: "#f4a6c9" },
  { name: "ราเมง", emoji: "🍜", category: "Japanese", tags: ["warm", "noodle", "cozy"], color: "#8cd8cb" },
  { name: "ข้าวหน้าเนื้อ", emoji: "🍚", category: "Japanese", tags: ["rice", "savory", "full"], color: "#f5b078" },
  { name: "ไก่ทอดเกาหลี", emoji: "🍗", category: "Korean", tags: ["crispy", "sharing", "sauce"], color: "#f6de74" },
  { name: "พิซซ่า", emoji: "🍕", category: "Western", tags: ["party", "cheesy", "easy"], color: "#a5e7b0" },
  { name: "หมูกระทะ", emoji: "🥓", category: "Comfort", tags: ["group", "grill", "fun"], color: "#f4a6c9" },
];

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

function shell(content) {
  app.innerHTML = content;
  bindGlobalButtons();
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

function randomFood() {
  return foods[Math.floor(Math.random() * foods.length)];
}

function solo(selected = null, rolling = false) {
  const food = selected || null;
  shell(`
    ${backButton()}
    <section class="play-screen solo-screen">
      <h1>Solo Mode</h1>
      <p>Tap once and let the app decide your meal mood.</p>
      <div class="result-card" style="background:${food?.color || "#ffffff"}">
        <div class="result-emoji ${rolling ? "rolling" : ""}">${food?.emoji || "🎲"}</div>
        <h2>${food?.name || "Tap to random"}</h2>
        <p>${food?.category || "Let FoodMood pick from the menu library."}</p>
      </div>
      <button class="primary-button" id="randomButton">${rolling ? "Rolling..." : "Random now"}</button>
      ${food ? `<div class="tag-row">${food.tags.map(tag => `<span>${tag}</span>`).join("")}</div>` : ""}
    </section>
  `);

  document.querySelector("#randomButton").addEventListener("click", () => {
    let count = 0;
    const interval = setInterval(() => {
      solo(randomFood(), true);
      count += 1;
      if (count > 10) {
        clearInterval(interval);
        solo(randomFood(), false);
      }
    }, 80);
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
        <button class="primary-button" id="coupleRestart">Play again</button>
      </section>
    `);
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
  couple.turn = couple.turn === 1 ? 2 : 1;
  couple.index += 1;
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

function groupRoulette(winner = null) {
  const candidates = rouletteCandidates();
  shell(`
    ${backButton()}
    <section class="play-screen">
      <h1>Group Roulette</h1>
      <p>${group.playerCount} players picked ${candidates.length} menus.</p>
      <div class="roulette" style="transform:rotate(${group.rotation}deg)">
        ${candidates.map((food, index) => `<span style="--turn:${index * (360 / Math.max(candidates.length, 1))}deg">${food.emoji}</span>`).join("")}
        <b>🎡</b>
      </div>
      ${winner ? `<div class="winner-card">Tonight's pick: <strong>${winner.emoji} ${winner.name}</strong></div>` : ""}
      <button class="primary-button" id="spinButton" ${candidates.length < 2 ? "disabled" : ""}>Spin the table</button>
      <button class="secondary-button" id="restartGroup">Start over</button>
    </section>
  `);

  document.querySelector("#spinButton").addEventListener("click", () => {
    group.rotation += 1440 + Math.floor(Math.random() * 420);
    const winner = candidates[Math.floor(Math.random() * candidates.length)];
    groupRoulette(winner);
  });
  document.querySelector("#restartGroup").addEventListener("click", () => {
    group = { picks: [], playerCount: 3, currentPlayer: 1, playerPicks: {}, phase: "setup", rotation: 0 };
    groupSetup();
  });
}

home();
