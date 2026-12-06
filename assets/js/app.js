(() => {
  "use strict";
  const P = window.CC_PRODUCTS, SIZES = window.CC_SIZES;
  const byId = id => P.find(p => p.id === id);
  const sizesFor = p => p.group === "Pantry" ? SIZES : ["Jar"];
  const $ = s => document.querySelector(s);
  const esc = s => String(s).replace(/[&<>"']/g, c => ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;" }[c]));

  // ---- iPhone-only gate: iPhone user agent AND a phone-width screen ----
  function isIPhone() {
    const ua = navigator.userAgent || "";
    const iphoneUA = /iPhone|iPod/.test(ua);
    const narrow = Math.min(window.innerWidth, screen.width || window.innerWidth) <= 500;
    return iphoneUA && narrow;
  }

  // ---- storage (stays on the phone) ----
  const store = {
    get(k, d) { try { const v = localStorage.getItem("cc." + k); return v ? JSON.parse(v) : d; } catch { return d; } },
    set(k, v) { try { localStorage.setItem("cc." + k, JSON.stringify(v)); } catch {} }
  };
  let favs = store.get("favs", []);
  let order = store.get("order", []).filter(l => byId(l.id)); // [{id,size,qty}]
  let meta = store.get("meta", { name: "", pickup: "", notes: "" });
  const saveFavs = () => store.set("favs", favs);
  const saveOrder = () => { store.set("order", order); badge(); };
  const saveMeta = () => store.set("meta", meta);

  // ---- navigation ----
  let tab = "shop", stack = [], filter = "All", query = "";
  const titles = { shop: "Shop", favorites: "Favorites", order: "Build an Order", about: "About" };

  function setTab(t) {
    tab = t; stack = [];
    document.querySelectorAll(".tab").forEach(b => b.classList.toggle("active", b.dataset.tab === t));
    render(); window.scrollTo(0, 0);
  }
  function push(view) { stack.push(view); render(); window.scrollTo(0, 0); }
  function pop() { stack.pop(); render(); }

  function toast(msg) {
    const t = $("#toast"); t.textContent = msg; t.classList.add("show");
    clearTimeout(toast.h); toast.h = setTimeout(() => t.classList.remove("show"), 1600);
  }
  function badge() {
    const n = order.reduce((s, l) => s + l.qty, 0), b = $("#badge");
    b.textContent = n; b.hidden = n === 0;
  }

  // ---- views ----
  function row(p) {
    const on = favs.includes(p.id);
    return `<div class="row" data-open="${p.id}" role="button" tabindex="0">
      <div class="sym" aria-hidden="true">${p.symbol}</div>
      <div class="txt"><div class="nm">${esc(p.name)}</div><div class="sub">${esc(p.tagline)}</div></div>
      <button class="heart ${on ? "on" : ""}" data-fav="${p.id}" aria-label="${on ? "Remove from" : "Add to"} favorites">${on ? "♥" : "♡"}</button>
      <span class="chev" aria-hidden="true">›</span></div>`;
  }

  function shopView() {
    const q = query.trim().toLowerCase();
    const list = P.filter(p => (filter === "All" || p.group === filter) &&
      (!q || (p.name + " " + p.tagline + " " + p.description).toLowerCase().includes(q)));
    const groups = filter === "All" ? ["Pantry", "Home"] : [filter];
    let html = `<div class="hero"><img src="icons/icon-192.webp" alt="" width="192" height="192"><div><h2>Cosmic Cowboy</h2><p>Homestead goods with a little stardust.</p></div></div>
      <div class="seg" role="tablist">${["All", "Pantry", "Home"].map(f => `<button data-filter="${f}" class="${f === filter ? "on" : ""}">${f === "Home" ? "House" : f}</button>`).join("")}</div>
      <input class="search" id="search" type="search" placeholder="Search mixes" value="${esc(query)}" autocomplete="off">`;
    let any = false;
    for (const g of groups) {
      const items = list.filter(p => p.group === g);
      if (!items.length) continue; any = true;
      html += `<div class="section-h">${g === "Pantry" ? "From the pantry" : "Around the house"}</div><div class="list">${items.map(row).join("")}</div>`;
    }
    if (!any) html += `<div class="empty"><div class="big">🔭</div>Nothing matches “${esc(query)}”.</div>`;
    return html;
  }

  function favoritesView() {
    const items = favs.map(byId).filter(Boolean);
    if (!items.length) return `<div class="empty"><div class="big">♡</div><p>No favorites yet.</p><p>Tap the heart on any mix to keep it here.</p></div>`;
    return `<div class="list">${items.map(row).join("")}</div>`;
  }

  function detailView(id) {
    const p = byId(id), sizes = sizesFor(p), on = favs.includes(id);
    const st = detailView.state = { id, size: sizes[Math.min(1, sizes.length - 1)], qty: 1 };
    return `<div class="detail-top"><div class="sym" aria-hidden="true">${p.symbol}</div><h2>${esc(p.name)}</h2><p class="tag">${esc(p.tagline)}</p></div>
      <div class="card"><p>${esc(p.description)}</p></div>
      <div class="card"><h3>How to use</h3><ol>${p.steps.map(s => `<li>${esc(s)}</li>`).join("")}</ol>
        <p class="note">General tips only. Always follow the directions on your jar label.</p></div>
      <div class="card"><h3>Cowboy tips</h3><ul>${p.tips.map(s => `<li>${esc(s)}</li>`).join("")}</ul></div>
      <div class="card"><h3>Add to your order</h3>
        <div class="sizes">${sizes.map(s => `<button class="chip ${s === st.size ? "on" : ""}" data-size="${s}">${s}</button>`).join("")}</div>
        <div class="qty"><button data-q="-1" aria-label="Fewer">−</button><output id="dq">1</output><button data-q="1" aria-label="More">+</button></div>
        <button class="btn primary" id="addBtn">Add to Order</button>
      </div>
      <button class="btn ghost fav ${on ? "on" : ""}" data-fav="${id}">${on ? "♥ In Favorites" : "♡ Add to Favorites"}</button>`;
  }

  function orderText() {
    const lines = order.map(l => { const p = byId(l.id); return `• ${l.qty} × ${p.name}${l.size !== "Jar" ? " (" + l.size + ")" : ""}`; });
    let t = "Cosmic Cowboy order request\n\n" + lines.join("\n");
    const name = meta.name.trim(), pickup = meta.pickup.trim(), notes = meta.notes.trim();
    if (name || pickup || notes) t += "\n";
    if (name) t += `\nName: ${name}`;
    if (pickup) t += `\nPreferred pickup: ${pickup}`;
    if (notes) t += `\nNotes: ${notes}`;
    t += "\n\nPickup in Greendale, Indiana. Sent from the Cosmic Cowboy app.";
    return t;
  }

  function orderView() {
    if (!order.length) return `<div class="empty"><div class="big">🧾</div><p>Your order is empty.</p><p>Open any mix and tap <b>Add to Order</b>.</p>
      <button class="btn primary" data-goto="shop">Browse mixes</button></div>`;
    return `<div class="list">${order.map((l, i) => { const p = byId(l.id); return `<div class="oline">
        <div class="sym">${p.symbol}</div>
        <div class="txt"><div class="nm">${esc(p.name)}</div><div class="osub">${esc(l.size)}</div></div>
        <div class="qty"><button data-oq="${i}" data-d="-1" aria-label="Fewer">−</button><output>${l.qty}</output><button data-oq="${i}" data-d="1" aria-label="More">+</button></div>
      </div>`; }).join("")}</div>
      <div class="card"><h3>Details (optional)</h3>
        <label class="lbl" for="mName">Your name</label><input class="field" id="mName" value="${esc(meta.name)}" autocomplete="name">
        <label class="lbl" for="mPickup">Preferred pickup day</label><input class="field" id="mPickup" value="${esc(meta.pickup)}" placeholder="e.g. Saturday morning">
        <label class="lbl" for="mNotes">Notes</label><textarea class="field" id="mNotes">${esc(meta.notes)}</textarea>
      </div>
      <div class="card"><h3>Order note preview</h3><div class="preview" id="preview">${esc(orderText())}</div></div>
      <button class="btn primary" id="shareBtn">Share Order Note</button>
      <button class="btn ghost" id="clearBtn">Clear Order</button>
      <p class="note center">No payment happens in the app. Share the note by Messages, Mail or any app.</p>`;
  }

  function aboutView() {
    return `<img class="about-logo" src="icons/icon-512.webp" width="512" height="512" alt="Cosmic Cowboy logo">
      <div class="card"><h3>Cosmic Cowboy</h3><p>A small homestead-goods brand from Greater Cincinnati. Jarred dry mixes for the kitchen, plus laundry and simmer-pot blends for around the house.</p></div>
      <div class="card"><h3>Jar sizes</h3><p>Kitchen mixes are typically packed in 8 oz, 32 oz and 64 oz jars.</p></div>
      <div class="card"><h3>Pickup</h3><p>Pickup in Greendale, Indiana.</p></div>
      <div class="card"><h3>Using the app</h3><ul><li>Browse and search every mix.</li><li>Tap ♡ to save favorites.</li><li>Build an order and share it as a note. No payments in the app.</li><li>Works offline once added to your Home Screen.</li></ul></div>
      <p class="note center">Brand marks belong to Cosmic Cowboy. Favorites and orders stay on this iPhone.</p>`;
  }

  function render() {
    const top = stack[stack.length - 1];
    let html, title;
    if (top && top.type === "detail") { html = detailView(top.id); title = byId(top.id).name; }
    else { html = { shop: shopView, favorites: favoritesView, order: orderView, about: aboutView }[tab](); title = titles[tab]; }
    $("#view").innerHTML = html; $("#title").textContent = title; $("#backBtn").hidden = !stack.length;
    const s = $("#search");
    if (s) s.addEventListener("input", e => {
      query = e.target.value; const pos = e.target.selectionStart; render();
      const n = $("#search"); n.focus(); try { n.setSelectionRange(pos, pos); } catch {}
    });
    const keys = { mName: "name", mPickup: "pickup", mNotes: "notes" };
    Object.keys(keys).forEach(id => {
      const el = document.getElementById(id);
      if (el) el.addEventListener("input", () => { meta[keys[id]] = el.value; saveMeta(); $("#preview").textContent = orderText(); });
    });
  }

  async function share() {
    const text = orderText();
    if (navigator.share) {
      try { await navigator.share({ title: "Cosmic Cowboy order", text }); return; }
      catch (e) { if (e && e.name === "AbortError") return; }
    }
    try { await navigator.clipboard.writeText(text); toast("Order note copied"); }
    catch { toast("Copy the preview above to share"); }
  }

  function restoreDetail(st) {
    detailView.state = st;
    document.querySelectorAll("[data-size]").forEach(b => b.classList.toggle("on", b.dataset.size === st.size));
    const q = $("#dq"); if (q) q.textContent = st.qty;
  }

  // ---- events ----
  document.addEventListener("click", e => {
    const t = e.target.closest("button, [data-open]"); if (!t) return;
    if (t.dataset.tab) return setTab(t.dataset.tab);
    if (t.id === "backBtn") return pop();
    if (t.dataset.fav) {
      e.stopPropagation(); const id = t.dataset.fav;
      favs = favs.includes(id) ? favs.filter(x => x !== id) : [...favs, id]; saveFavs();
      toast(favs.includes(id) ? "Added to Favorites" : "Removed from Favorites");
      const st = detailView.state; render(); if (stack.length && st) restoreDetail(st); return;
    }
    if (t.dataset.filter) { filter = t.dataset.filter; return render(); }
    if (t.dataset.goto) return setTab(t.dataset.goto);
    if (t.dataset.size) { detailView.state.size = t.dataset.size; document.querySelectorAll("[data-size]").forEach(b => b.classList.toggle("on", b === t)); return; }
    if (t.dataset.q) { const st = detailView.state; st.qty = Math.max(1, Math.min(99, st.qty + +t.dataset.q)); $("#dq").textContent = st.qty; return; }
    if (t.id === "addBtn") {
      const st = detailView.state, ex = order.find(l => l.id === st.id && l.size === st.size);
      if (ex) ex.qty = Math.min(99, ex.qty + st.qty); else order.push({ id: st.id, size: st.size, qty: st.qty });
      saveOrder(); toast(`Added ${st.qty} to order`); return;
    }
    if (t.dataset.oq !== undefined) {
      const i = +t.dataset.oq, l = order[i]; l.qty = Math.min(99, l.qty + +t.dataset.d); if (l.qty <= 0) order.splice(i, 1);
      saveOrder(); return render();
    }
    if (t.id === "shareBtn") return share();
    if (t.id === "clearBtn") { if (confirm("Clear your whole order?")) { order = []; saveOrder(); render(); } return; }
    if (t.dataset.open) return push({ type: "detail", id: t.dataset.open });
  });
  document.addEventListener("keydown", e => {
    if (e.key === "Enter" && e.target.dataset && e.target.dataset.open) push({ type: "detail", id: e.target.dataset.open });
  });

  // ---- boot ----
  if (!isIPhone()) { $("#gate").hidden = false; document.title = "Cosmic Cowboy · iPhone app"; }
  else { $("#app").hidden = false; badge(); render(); }
  if ("serviceWorker" in navigator && location.protocol !== "file:") navigator.serviceWorker.register("sw.js").catch(() => {});
  window.CCApp = { orderText, isIPhone };
})();
