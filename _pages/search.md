---
layout: page
title: 搜索
permalink: /search/
---

<section class="search-hero">
  <h1>搜索</h1>
  <p class="subtitle">快速找到你要的笔记</p>
  <div class="search-box">
    <input id="search-input" type="search" placeholder="输入关键字..." autocomplete="off" />
  </div>
</section>

<section class="search-results" id="search-results"></section>

<script>
  (function(){
    var input = document.getElementById('search-input');
    var list = document.getElementById('search-results');
    var data = [];

    function escapeHtml(str){
      return str.replace(/[&<>\"']/g, function(s){ return ({'&':'&amp;','<':'&lt;','>':'&gt;','\"':'&quot;','\'':'&#39;'}[s]); });
    }

    function highlight(text, q){
      if(!q) return text;
      try {
        var words = q.trim().split(/\s+/).filter(Boolean).map(function(w){ return w.replace(/[.*+?^${}()|[\]\\]/g, '\\$&'); });
        if(!words.length) return text;
        var re = new RegExp('(' + words.join('|') + ')', 'ig');
        return text.replace(re, '<mark>$1</mark>');
      } catch(e){ return text; }
    }

    function render(results){
      if(!results.length){ list.innerHTML = '<p class="empty">未找到结果</p>'; return; }
      var q = (input.value||'').trim();
      list.innerHTML = results.map(function(item){
        var cats = (item.categories||[]).map(function(c){ return '<span class="tag">'+escapeHtml(c)+'</span>'; }).join('');
        var snippet = item._snippet || item.excerpt || '';
        return (
          '<a class="result-card" href="'+ item.url +'">'
          + '<div class="rc-head">'
          +   '<h3 class="rc-title">'+ highlight(escapeHtml(item.title||'未命名'), q) +'</h3>'
          +   '<time class="rc-date">'+ escapeHtml(item.last_modified_at||'') +'</time>'
          + '</div>'
          + (snippet ? '<p class="rc-excerpt">'+ highlight(escapeHtml(snippet), q) +'</p>' : '')
          + (cats ? '<div class="rc-tags">'+ cats +'</div>' : '')
          + '</a>'
        );
      }).join('');
    }

    function buildSnippet(item, words){
      var text = (item.excerpt || item.content || '').replace(/\s+/g, ' ').trim();
      if(!text) return '';
      var idx = -1, hit = '';
      for(var i=0;i<words.length;i++){
        var w = words[i];
        var p = text.toLowerCase().indexOf(w);
        if(p !== -1 && (idx === -1 || p < idx)){ idx = p; hit = w; }
      }
      if(idx === -1){ return text.slice(0, 140) + (text.length>140?'...':''); }
      var start = Math.max(0, idx - 60);
      var end = Math.min(text.length, idx + 80);
      var prefix = start>0 ? '... ' : '';
      var suffix = end<text.length ? ' ...' : '';
      return prefix + text.slice(start, end) + suffix;
    }

    function search(q){
      q = (q||'').trim().toLowerCase();
      if(!q){ render([]); return; }
      var words = q.split(/\s+/);
      var res = data.filter(function(item){
        var hay = ((item.title||'')+' '+(item.excerpt||'')+' '+(item.content||'')+' '+(item.categories||[]).join(' ')).toLowerCase();
        var ok = words.every(function(w){ return hay.indexOf(w) !== -1; });
        if(ok){ item._snippet = buildSnippet(item, words); }
        return ok;
      }).slice(0, 50);
      render(res);
    }

    fetch('{{ site.baseurl }}/search.json')
      .then(function(r){ return r.json(); })
      .then(function(json){ data = json; });

    var timer;
    input.addEventListener('input', function(){
      clearTimeout(timer);
      var v = this.value;
      timer = setTimeout(function(){ search(v); }, 120);
    });
  })();
</script>

<style>
  .search-hero { text-align: center; margin: 2rem 0 1rem 0; }
  .search-hero .subtitle { color: var(--text-light); }
  .search-box { display: flex; justify-content: center; margin-top: 0.75rem; }
  #search-input { width: min(720px, 92%); padding: 0.9rem 1rem; border-radius: 12px; border: 1px solid rgba(0,0,0,0.08); background: rgba(255,255,255,0.7); backdrop-filter: blur(10px); box-shadow: var(--shadow); outline: none; }
  #search-input:focus { border-color: rgba(17,24,39,0.2); }

  .search-results { display: grid; gap: 1rem; margin: 1.5rem 0 2rem 0; }
  .result-card { display: block; background: var(--card-bg); border: 1px solid rgba(0,0,0,0.06); border-radius: 14px; padding: 1rem 1.1rem; text-decoration: none; color: inherit; box-shadow: var(--shadow); transition: var(--transition); }
  .result-card:hover { transform: translateY(-3px); box-shadow: 0 12px 30px rgba(0,0,0,0.12); }
  .rc-head { display: flex; align-items: baseline; justify-content: space-between; gap: 0.6rem; }
  .rc-title { margin: 0 0 0.25rem 0; font-weight: 600; color: var(--text-color); }
  .rc-date { color: var(--text-light); font-size: 0.9rem; }
  .rc-excerpt { margin: 0.25rem 0 0.5rem 0; color: var(--text-light); }
  .rc-tags { display: flex; flex-wrap: wrap; gap: 0.4rem; }
  .rc-tags .tag { background: var(--bg-light); border: 1px solid rgba(0,0,0,0.06); border-radius: 999px; padding: 0.15rem 0.6rem; font-size: 0.8rem; color: var(--text-light); }
</style>
