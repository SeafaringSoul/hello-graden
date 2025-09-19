---
layout: page
title: 文章分类
permalink: /categories/
---

<section class="categories-hero">
  <h1>分类目录</h1>
  <p class="subtitle">按主题探索我的数字花园</p>
</section>

<div class="categories-layout">
  <aside class="cat-aside">
    <div class="cat-search">
      <input id="cat-search-input" type="search" placeholder="搜索分类…" autocomplete="off">
    </div>
    {% comment %} 从 notes 集合提取分类，兼容非 posts 集合 {% endcomment %}
    {% assign all_cats = site.notes | map: 'categories' | join: ',' | split: ',' | uniq | sort %}
    <nav class="cat-list" id="cat-cloud">
      {% for category_name in all_cats %}
        {% assign posts_in_category = site.notes | where_exp: 'n', 'n.categories contains category_name' %}
        <a class="category-chip filter" href="#{{ category_name | slugize }}" data-cat="{{ category_name }}">
      <span class="name">{{ category_name }}</span>
      <span class="count">{{ posts_in_category | size }}</span>
    </a>
  {% endfor %}
      {% if all_cats == empty %}
    <p class="empty-hint">暂无分类</p>
  {% endif %}
    </nav>
  </aside>

  <main class="cat-main">
    <section class="categories-result">
      <div class="result-head">
        <h2 id="current-cat-title">请选择一个分类</h2>
        <span id="current-cat-count" class="badge" hidden>0</span>
        </div>
      <div id="cat-grid" class="category-grid"></div>
      <p id="empty-msg" class="empty-hint" hidden>该分类下暂无内容</p>
      <nav class="notes-pager" id="cat-pager" aria-label="分页"></nav>
      <div class="load-more-wrap"><button id="cat-loadmore" class="pager-btn" hidden>加载更多</button></div>
    </section>
  </main>
    </div>

<script>
  (function(){
    var chips = Array.prototype.slice.call(document.querySelectorAll('.category-chip.filter'));
    var grid = document.getElementById('cat-grid');
    var titleEl = document.getElementById('current-cat-title');
    var countEl = document.getElementById('current-cat-count');
    var emptyEl = document.getElementById('empty-msg');
    var pagerEl = document.getElementById('cat-pager');
    var loadmoreBtn = document.getElementById('cat-loadmore');
    var cloud = document.getElementById('cat-cloud');
    var searchInput = document.getElementById('cat-search-input');
    var notes = [];

    var pageSize = 12;
    var page = 1;
    var activeCat = null;

    function escapeHtml(str){ return (str||'').replace(/[&<>"']/g, function(s){ return ({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;','\'':'&#39;'}[s]); }); }
    function card(n){
      var date = (n.last_modified_at||'').slice(0,10);
      var excerpt = n.excerpt ? '<p class="card-excerpt">'+ escapeHtml(n.excerpt).slice(0,120) +'</p>' : '';
      return '<a class="category-card" href="'+ n.url +'">'
           +   '<div class="card-head">'
           +     '<h3 class="card-title">'+ escapeHtml(n.title||'未命名') +'</h3>'
           +     '<time class="card-date">'+ escapeHtml(date) +'</time>'
           +   '</div>'
           +   excerpt
           + '</a>';
    }

    function getList(cat){
      return notes.filter(function(n){ return (n.categories||[]).indexOf(cat) !== -1; });
    }

    function renderPager(total){
      var totalPages = Math.max(1, Math.ceil(total / pageSize));
      var html = '';
      if(totalPages > 1){
        html += '<button class="pager-btn" data-page="'+ (page-1) +'" '+ (page===1?'disabled':'') +'>上一页</button>';
        var windowSize = 5;
        var startPage = Math.max(1, page - Math.floor(windowSize/2));
        var endPage = Math.min(totalPages, startPage + windowSize - 1);
        if(endPage - startPage + 1 < windowSize){ startPage = Math.max(1, endPage - windowSize + 1); }
        for(var p=startPage; p<=endPage; p++){
          html += '<button class="pager-num'+ (p===page?' active':'') +'" data-page="'+p+'">'+p+'</button>';
        }
        html += '<button class="pager-btn" data-page="'+ (page+1) +'" '+ (page===totalPages?'disabled':'') +'>下一页</button>';
      }
      pagerEl.innerHTML = html;
      var hasMore = (page * pageSize) < total;
      loadmoreBtn.hidden = !hasMore;
    }

    function render(cat){
      activeCat = cat;
      var list = cat ? getList(cat) : [];
      titleEl.textContent = cat ? cat : '请选择一个分类';
      var has = list.length > 0;
      countEl.textContent = list.length;
      countEl.hidden = !has;
      emptyEl.hidden = has || !cat;

      if(!cat){ grid.innerHTML = ''; pagerEl.innerHTML=''; loadmoreBtn.hidden = true; return; }

      var total = list.length;
      var start = (page - 1) * pageSize;
      var items = list.slice(start, start + pageSize);
      grid.innerHTML = items.map(card).join('');
      renderPager(total);
      try{ document.querySelector('.categories-result').scrollIntoView({ behavior: 'smooth', block: 'start' }); }catch(e){}
    }

    function setActive(el){ chips.forEach(function(c){ c.classList.remove('active'); }); if(el) el.classList.add('active'); }

    function centerChip(el){ if(!el || !cloud) return; try{ el.scrollIntoView({ behavior: 'smooth', block: 'nearest', inline: 'center' }); }catch(e){} }

    function slugify(s){ return (s||'').toLowerCase().trim().replace(/\s+/g,'-'); }

    function initFromHash(){
      var h = (location.hash||'').replace(/^#/, '');
      if(!h) { page = 1; render(null); return; }
      var found = null;
      chips.forEach(function(c){ if(slugify(c.getAttribute('data-cat')) === h){ found = c; } });
      if(found){ setActive(found); page = 1; render(found.getAttribute('data-cat')); centerChip(found); }
      else { page = 1; render(null); }
    }

    chips.forEach(function(chip){
      chip.addEventListener('click', function(e){
        e.preventDefault();
        var isActive = chip.classList.contains('active');
        if(isActive){ setActive(null); history.replaceState(null, '', location.pathname); page = 1; render(null); return; }
        setActive(chip);
        var cat = chip.getAttribute('data-cat');
        history.replaceState(null, '', '#'+slugify(cat));
        page = 1; render(cat); centerChip(chip);
      });
    });

    pagerEl.addEventListener('click', function(e){
      var btn = e.target.closest('button[data-page]');
      if(!btn || !activeCat) return;
      var p = parseInt(btn.getAttribute('data-page'), 10);
      if(!isNaN(p)){ page = p; render(activeCat); window.scrollTo({ top: 0, behavior: 'smooth' }); }
    });

    if(loadmoreBtn){
      loadmoreBtn.addEventListener('click', function(){ if(!activeCat) return; page += 1; render(activeCat); });
    }

    var t;
    if(searchInput){
      searchInput.addEventListener('input', function(){
        clearTimeout(t);
        var q = (this.value||'').trim().toLowerCase();
        t = setTimeout(function(){
          chips.forEach(function(c){
            var name = (c.getAttribute('data-cat')||'').toLowerCase();
            var match = !q || name.indexOf(q) !== -1;
            c.style.display = match ? '' : 'none';
          });
          var active = document.querySelector('.category-chip.filter.active');
          if(active && active.style.display === 'none'){ setActive(null); history.replaceState(null, '', location.pathname); page = 1; render(null); }
        }, 120);
      });
    }

    fetch('{{ site.baseurl }}/search.json').then(function(r){ return r.json(); }).then(function(json){ notes = json||[]; initFromHash(); });
    window.addEventListener('hashchange', initFromHash, { passive: true });
  })();
</script>

<style>
  .categories-hero { text-align: center; margin: 2rem 0 1rem 0; }
  .categories-hero .subtitle { color: var(--text-light); }

  /* 新布局：左侧粘性侧栏 + 右侧结果 */
  .categories-layout { display: grid; grid-template-columns: 300px 1fr; gap: 1.75rem; align-items: start; padding: 0 0.5rem; }
  .cat-aside { position: sticky; top: 72px; align-self: start; background: #fff; border: 1px solid rgba(0,0,0,0.06); border-radius: 14px; box-shadow: 0 4px 18px rgba(0,0,0,0.04); padding: 1rem; }
  .cat-main { min-width: 0; }

  .cat-search { display: flex; justify-content: stretch; margin: 0 0 0.75rem 0; }
  #cat-search-input { width: 100%; padding: 0.7rem 0.9rem; border-radius: 12px; border: 1px solid rgba(0,0,0,0.08); background: rgba(255,255,255,0.8); backdrop-filter: blur(10px); box-shadow: 0 1px 2px rgba(0,0,0,0.04); outline: none; }
  #cat-search-input:focus { border-color: rgba(17,24,39,0.2); }

  .cat-list { display: flex; flex-direction: column; gap: 0.5rem; max-height: calc(100vh - 170px); overflow: auto; padding: 6px; }
  .cat-list .category-chip { box-sizing: border-box; justify-content: space-between; margin: 2px 0; width: 100%; max-width: 100%; padding: 0.42rem 0.7rem; }
  .cat-list .category-chip .name { overflow: hidden; text-overflow: ellipsis; white-space: nowrap; }
  .cat-list .category-chip .count { margin-left: 0.5rem; flex: 0 0 auto; }

  /* 彩色柔和渐变（为侧栏胶囊加色） */
  .cat-list .category-chip { --h: 220; background: linear-gradient(135deg, hsl(var(--h) 85% 97%) 0%, #ffffff 100%); border: 1px solid hsla(var(--h), 70%, 40%, 0.18); box-shadow: 0 1px 2px rgba(17,24,39,0.06), 0 0 0 4px hsl(var(--h) 90% 98% / 0.6) inset; }
  .cat-list .category-chip:nth-child(6n+1) { --h: 250; }
  .cat-list .category-chip:nth-child(6n+2) { --h: 200; }
  .cat-list .category-chip:nth-child(6n+3) { --h: 160; }
  .cat-list .category-chip:nth-child(6n+4) { --h: 120; }
  .cat-list .category-chip:nth-child(6n+5) { --h: 35; }
  .cat-list .category-chip:nth-child(6n+6) { --h: 340; }
  .cat-list .category-chip.active { transform: translateY(-2px) scale(1.005); border-color: hsla(var(--h), 75%, 40%, 0.28); box-shadow: 0 10px 24px rgba(17,24,39,0.10), 0 0 0 4px hsl(var(--h) 92% 98% / 0.7) inset; }

  /* 兼容小屏：回退为横向滚动 */
  @media (max-width: 900px) {
    .categories-layout { grid-template-columns: 1fr; padding: 0; }
    .cat-aside { position: static; background: transparent; border: 0; box-shadow: none; padding: 0; }
    .cat-list { flex-direction: row; overflow-x: auto; overflow-y: visible; scroll-snap-type: x mandatory; padding: 0.25rem 0.5rem; margin: 0 0 0.5rem 0; }
    .cat-list .category-chip { scroll-snap-align: start; width: auto; max-width: none; }
  }

  html { scroll-padding-top: 72px; }

  .category-chip { transition: transform 0.2s ease, box-shadow 0.2s ease, border-color 0.2s ease; will-change: transform; }
  .category-chip.active { transform: translateY(-3px) scale(1.01); box-shadow: 0 10px 24px rgba(17,24,39,0.10); border-color: rgba(17,24,39,0.18); z-index: 2; }

  .categories-result { margin: 0.5rem 0 3rem 0; position: relative; z-index: 1; }
  .result-head { display: flex; align-items: center; gap: 0.5rem; justify-content: space-between; margin-bottom: 1rem; padding: 0 0.25rem; }
  .result-head h2 { margin: 0; font-size: 1.1rem; font-weight: 600; color: #111827; }
  .badge { background: var(--bg-light); border: 1px solid rgba(0,0,0,0.06); color: var(--text-light); border-radius: 999px; padding: 0.1rem 0.6rem; font-size: 0.85rem; }

  .category-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(300px, 1fr)); gap: 1.1rem; }
  .category-card { background: var(--card-bg); border-radius: 16px; padding: 1rem 1.1rem; text-decoration: none; color: inherit; border: 1px solid rgba(0,0,0,0.06); box-shadow: var(--shadow); transition: var(--transition); }
  .category-card:hover { transform: translateY(-4px); box-shadow: 0 12px 30px rgba(0,0,0,0.12); }
  .card-head { display: flex; align-items: baseline; justify-content: space-between; gap: 0.75rem; }
  .card-title { margin: 0; font-size: 1.02rem; font-weight: 700; color: var(--text-color); display: -webkit-box; -webkit-line-clamp: 2; -webkit-box-orient: vertical; overflow: hidden; }
  .card-date { color: var(--text-light); font-size: 0.85rem; }
  .card-excerpt { margin: 0.35rem 0 0 0; color: var(--text-light); line-height: 1.6; display: -webkit-box; -webkit-line-clamp: 3; -webkit-box-orient: vertical; overflow: hidden; }

  .empty-hint { text-align: center; color: var(--text-light); }

  .notes-pager { display: flex; justify-content: center; gap: 0.4rem; margin: 1.2rem 0 0.6rem 0; }
  .notes-pager .pager-btn, .notes-pager .pager-num { appearance: none; border: 1px solid rgba(0,0,0,0.08); background: rgba(255,255,255,0.9); color: #111827; border-radius: 10px; padding: 0.45rem 0.8rem; cursor: pointer; transition: all 0.2s ease; }
  .notes-pager .pager-num.active { background: #111827; color: #fff; border-color: #111827; }
  .notes-pager .pager-btn[disabled] { opacity: 0.4; cursor: not-allowed; }
  .notes-pager button:hover:not([disabled]) { transform: translateY(-1px); box-shadow: 0 8px 20px rgba(0,0,0,0.08); }
  .load-more-wrap { display: flex; justify-content: center; margin: 0.6rem 0 1.6rem 0; }
  .load-more-wrap .pager-btn { padding: 0.5rem 0.9rem; }
</style>
