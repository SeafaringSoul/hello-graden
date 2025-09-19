---
layout: page
title: 所有笔记
permalink: /notes/
---

<section class="notes-hero">
  <h1>所有笔记</h1>
  <p class="subtitle">按更新时间倒序浏览</p>
  <div class="notes-actions">
    <a class="category-chip" href="{{ site.baseurl }}/categories/">查看分类</a>
  </div>
  
</section>

<section class="all-notes-grid" id="notes-list"></section>

<nav class="notes-pager" id="notes-pager" aria-label="分页"></nav>

<script>
  (function(){
    var listEl = document.getElementById('notes-list');
    var pagerEl = document.getElementById('notes-pager');
    var pageSize = 12;
    var data = [];
    var page = 1;

    function escapeHtml(str){ return (str||'').replace(/[&<>"']/g, function(s){ return ({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;','\'':'&#39;'}[s]); }); }
    function card(n){
      var title = escapeHtml(n.title||'未命名');
      var date = escapeHtml(n.last_modified_at||'');
      var excerpt = n.excerpt ? '<p class="note-card-excerpt">'+ escapeHtml(n.excerpt).slice(0,140) +'</p>' : '';
      var tags = (n.categories||[]).map(function(c){ return '<span class="tag">'+ escapeHtml(c) +'</span>'; }).join('');
      var tagsHtml = tags ? '<div class="note-card-tags">'+ tags +'</div>' : '';
      return '<a href="'+ (n.url) +'" class="note-card">'
            +   '<div class="note-card-head">'
            +     '<h3 class="note-card-title">'+ title +'</h3>'
            +     '<time class="note-card-date">'+ date +'</time>'
            +   '</div>'
            +   excerpt
            +   tagsHtml
            + '</a>';
    }

    function render(){
      var total = data.length;
      var totalPages = Math.max(1, Math.ceil(total / pageSize));
      if(page < 1) page = 1; if(page > totalPages) page = totalPages;
      var start = (page - 1) * pageSize;
      var items = data.slice(start, start + pageSize);
      listEl.innerHTML = items.map(card).join('');

      // pager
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
    }

    function sortByRecent(a,b){
      return (b.last_modified_at||'').localeCompare(a.last_modified_at||'');
    }

    pagerEl.addEventListener('click', function(e){
      var btn = e.target.closest('button[data-page]');
      if(!btn) return;
      var p = parseInt(btn.getAttribute('data-page'), 10);
      if(!isNaN(p)){ page = p; render(); window.scrollTo({ top: 0, behavior: 'smooth' }); }
    });

    fetch('{{ site.baseurl }}/search.json').then(function(r){ return r.json(); }).then(function(json){
      // 仅保留 notes（search.json 本就只含 notes）
      data = (json||[]).slice().sort(sortByRecent);
      render();
    });
  })();
</script>

<style>
  .notes-hero { text-align: center; margin: 2rem 0 1rem 0; }
  .notes-hero .subtitle { color: var(--text-light); }
  .notes-actions { margin-top: 0.5rem; }

  .all-notes-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(300px, 1fr)); gap: 1.5rem; }

  .note-card { background: var(--card-bg); border-radius: 16px; padding: 1.1rem 1.25rem; text-decoration: none; color: inherit; border: 1px solid rgba(0,0,0,0.06); box-shadow: var(--shadow); transition: var(--transition); display: flex; flex-direction: column; min-height: 170px; }
  .note-card:hover { transform: translateY(-4px); box-shadow: 0 12px 30px rgba(0,0,0,0.12); }

  .note-card-head { display: flex; align-items: baseline; justify-content: space-between; gap: 0.75rem; margin-bottom: 0.2rem; }
  .note-card-title { margin: 0; color: var(--text-color); font-size: 1.08rem; font-weight: 700; line-height: 1.35; display: -webkit-box; -webkit-line-clamp: 2; -webkit-box-orient: vertical; overflow: hidden; }
  .note-card-date { color: var(--text-light); font-size: 0.85rem; white-space: nowrap; }
  .note-card-excerpt { margin: 0.4rem 0 0.6rem 0; color: var(--text-light); font-size: 0.94rem; line-height: 1.65; display: -webkit-box; -webkit-line-clamp: 3; -webkit-box-orient: vertical; overflow: hidden; position: relative; }
  .note-card-excerpt::before { content: ""; display: block; height: 1px; width: 100%; background: rgba(0,0,0,0.06); margin-bottom: 0.4rem; }

  .note-card-tags { display: flex; flex-wrap: wrap; gap: 0.35rem; margin-top: auto; }
  .note-card-tags .tag { display: inline-flex; align-items: center; padding: 0.12rem 0.55rem; border-radius: 999px; font-size: 0.78rem; font-weight: 500; color: #1f2937; border: 1px solid rgba(0,0,0,0.06); background: linear-gradient(135deg, hsl(var(--h,220) 85% 97%) 0%, #ffffff 100%); box-shadow: 0 1px 2px rgba(17,24,39,0.06), inset 0 0 0 4px hsl(var(--h,220) 90% 98% / 0.6); }
  .note-card-tags .tag:nth-child(6n+1){ --h: 250; }
  .note-card-tags .tag:nth-child(6n+2){ --h: 200; }
  .note-card-tags .tag:nth-child(6n+3){ --h: 160; }
  .note-card-tags .tag:nth-child(6n+4){ --h: 120; }
  .note-card-tags .tag:nth-child(6n+5){ --h: 35; }
  .note-card-tags .tag:nth-child(6n+6){ --h: 340; }

  .notes-pager { display: flex; justify-content: center; gap: 0.4rem; margin: 1.5rem 0 2rem 0; }
  .notes-pager .pager-btn, .notes-pager .pager-num { appearance: none; border: 1px solid rgba(0,0,0,0.08); background: rgba(255,255,255,0.8); color: #111827; border-radius: 10px; padding: 0.4rem 0.75rem; cursor: pointer; transition: all 0.2s ease; }
  .notes-pager .pager-num.active { background: #111827; color: #fff; border-color: #111827; }
  .notes-pager .pager-btn[disabled] { opacity: 0.4; cursor: not-allowed; }
  .notes-pager button:hover:not([disabled]) { transform: translateY(-1px); box-shadow: 0 8px 20px rgba(0,0,0,0.08); }

  @media (max-width: 768px) {
    .all-notes-grid { grid-template-columns: 1fr; }
  }
</style>
