---
layout: page
title: Home
id: home
permalink: /
---

<section class="home-hero">
  <div class="hero-bg">
    <div class="blob b1"></div>
    <div class="blob b2"></div>
  </div>
  <div class="hero-inner">
    <h1 class="hero-title">构建你的知识操作系统</h1>
    <p class="hero-subtitle">简洁 · 高效 · 有质感</p>
    <p class="hero-desc">在这里整理思考、沉淀洞见，让想法生长为作品。</p>
    <div class="hero-actions">
      <a class="btn primary" href="{{ site.baseurl }}/notes/">浏览所有笔记</a>
      <a class="btn ghost" href="{{ site.baseurl }}/search/">搜索</a>
    </div>
  </div>
</section>

<section class="home-features">
  <div class="feature-grid">
    <div class="glass-card">
      <div class="card-icon">✍️</div>
      <h3>持续生长</h3>
      <p>笔记不是终点，而是不断迭代的起点。</p>
    </div>
    <div class="glass-card">
      <div class="card-icon">🌐</div>
      <h3>连接一切</h3>
      <p>双向链接让知识网络自然浮现。</p>
    </div>
    <div class="glass-card">
      <div class="card-icon">⚡</div>
      <h3>轻盈高效</h3>
      <p>极简界面与顺滑动效，专注于内容本身。</p>
    </div>
  </div>
</section>

<section class="home-categories">
  <h2>热门主题</h2>
  <div class="pill-row">
  {% assign all_categories = site.categories %}
  {% for cat_pair in all_categories limit: 24 %}
    {% assign cat_name = cat_pair | first %}
    <a href="{{ site.baseurl }}/categories/#{{ cat_name | slugize }}" class="pill filter" data-cat="{{ cat_name }}">{{ cat_name }}</a>
  {% endfor %}
  </div>
</section>

<section class="home-recent">
  <h2>最新更新</h2>
  <div class="recent-grid">
    <!-- 动态渲染 -->
  </div>
</section>

<style>
  /* 全局变量和重置 */
  :root {
    --primary-color: #6366f1;
    --primary-light: #818cf8;
    --secondary-color: #10b981;
    --text-color: #374151;
    --text-light: #6b7280;
    --bg-light: #f5f7fb;
    --card-bg: #ffffff;
    --border-radius: 12px;
    --shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1), 0 2px 4px -1px rgba(0, 0, 0, 0.06);
    --transition: all 0.3s ease;
  }
  /* 首页 · 科技感设计 */
  .home-hero {
    position: relative;
    padding: 6rem 1rem 5rem;
    border-radius: 20px;
    overflow: hidden;
    background: radial-gradient(1200px 600px at 50% -10%, rgba(99,102,241,0.25), transparent),
                linear-gradient(180deg, #ffffff, #f7f8fc);
    margin-bottom: 2rem;
  }

  .hero-bg .blob {
    position: absolute;
    width: 520px;
    height: 520px;
    filter: blur(60px);
    border-radius: 50%;
    opacity: 0.45;
    animation: float 12s ease-in-out infinite;
  }

  .hero-bg .b1 { background: #a78bfa; top: -120px; left: -80px; }
  .hero-bg .b2 { background: #34d399; bottom: -140px; right: -60px; animation-delay: -3s; }
  @media (prefers-color-scheme: dark) {
    /* 移除深色覆写，保持明亮风格 */
  }

  @keyframes float {
    0%, 100% { transform: translateY(0) }
    50% { transform: translateY(-18px) }
  }

  .hero-inner { text-align: center; position: relative; }
  .hero-title { font-size: 3rem; font-weight: 800; letter-spacing: -0.02em; color: #0f172a; margin: 0 0 0.5rem 0; }
  .hero-subtitle { color: var(--primary-color); font-weight: 600; margin: 0 0 0.5rem 0; }
  .hero-desc { color: var(--text-light); max-width: 700px; margin: 0.5rem auto 1.25rem; font-size: 1.05rem; }
  .hero-actions { display: flex; gap: 0.75rem; justify-content: center; }
  .btn { display: inline-block; padding: 0.7rem 1.1rem; border-radius: 12px; text-decoration: none; font-weight: 600; transition: var(--transition); }
  .btn.primary { background: #111827; color: #fff; }
  .btn.primary:hover { transform: translateY(-2px); box-shadow: 0 10px 25px rgba(0,0,0,0.15); }
  .btn.ghost { background: rgba(255,255,255,0.6); backdrop-filter: blur(10px); color: #111827; border: 1px solid rgba(0,0,0,0.06); }
  .btn.ghost:hover { transform: translateY(-2px); box-shadow: 0 10px 25px rgba(0,0,0,0.10); }

  /* 移除首页搜索框样式 */

  .home-features { margin: 2.5rem 0; }
  .feature-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(240px, 1fr)); gap: 1rem; }
  .glass-card { background: rgba(255,255,255,0.6); border: 1px solid rgba(0,0,0,0.06); backdrop-filter: blur(10px); border-radius: 16px; padding: 1.25rem 1.1rem; box-shadow: var(--shadow); transition: var(--transition); }
  .glass-card:hover { transform: translateY(-4px); box-shadow: 0 12px 30px rgba(0,0,0,0.12); }
  .glass-card .card-icon { font-size: 1.3rem; }
  .glass-card h3 { margin: 0.35rem 0 0.25rem 0; }
  .glass-card p { margin: 0; color: var(--text-light); }

  .home-categories { margin: 2.5rem 0; text-align: center; }
  .home-categories h2 { margin: 0 0 1rem 0; }
  .pill-row { display: flex; gap: 0.6rem; overflow-x: auto; -webkit-overflow-scrolling: touch; padding: 0.25rem 0.5rem; justify-content: flex-start; scroll-snap-type: x mandatory; mask-image: linear-gradient(to right, rgba(0,0,0,0.0) 0, rgba(0,0,0,1) 24px, rgba(0,0,0,1) calc(100% - 24px), rgba(0,0,0,0.0) 100%); }
  .pill { display: inline-block; padding: 0.4rem 1rem; border-radius: 999px; background: #111827; color: #fff; text-decoration: none; transition: var(--transition); }
  .pill:hover { transform: translateY(-2px); box-shadow: 0 10px 25px rgba(0,0,0,0.15); }
  .pill.active { background: #0f172a; }
  .pill { scroll-snap-align: start; white-space: nowrap; opacity: 0; transform: translateY(6px); animation: fadeInUp 0.4s ease forwards; }
  .pill:nth-child(1){ animation-delay: 0.02s }
  .pill:nth-child(2){ animation-delay: 0.04s }
  .pill:nth-child(3){ animation-delay: 0.06s }
  .pill:nth-child(4){ animation-delay: 0.08s }
  .pill:nth-child(5){ animation-delay: 0.10s }
  .pill:nth-child(6){ animation-delay: 0.12s }
  @keyframes fadeInUp { to { opacity: 1; transform: translateY(0); } }

  .home-recent { margin: 3rem 0; }
  .home-recent h2 { text-align: center; margin: 0 0 1.5rem 0; }
  .recent-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(280px, 1fr)); gap: 1rem; }
  .recent-card { background: var(--card-bg); border: 1px solid rgba(0,0,0,0.06); border-radius: 14px; padding: 1rem 1.1rem; text-decoration: none; color: inherit; box-shadow: var(--shadow); transition: var(--transition); }
  .recent-card:hover { transform: translateY(-3px); box-shadow: 0 12px 30px rgba(0,0,0,0.12); }
  .rc-head { display: flex; align-items: baseline; justify-content: space-between; gap: 0.6rem; }
  .rc-title { margin: 0 0 0.25rem 0; font-weight: 600; color: var(--text-color); }
  .rc-date { color: var(--text-light); font-size: 0.9rem; }
  .rc-excerpt { margin: 0.25rem 0 0 0; color: var(--text-light); }

  /* 响应式设计 */
  @media (max-width: 768px) {
    .hero-title { font-size: 2.2rem; }
    .feature-grid { grid-template-columns: 1fr; }
    .recent-grid { grid-template-columns: 1fr; }
  }

  .wrapper {
    max-width: 1200px;
  }


  /* 旧首页块样式移除，改为新设计 */
</style>

<script>
  (function(){
    var grid = document.querySelector('.recent-grid');
    var pills = document.querySelectorAll('.pill.filter');
    var notes = [];
    function escapeHtml(str){ return (str||'').replace(/[&<>\"']/g, function(s){ return ({'&':'&amp;','<':'&lt;','>':'&gt;','\"':'&quot;','\'':'&#39;'}[s]); }); }
    function card(n){
      var title = escapeHtml(n.title||'未命名');
      var date = escapeHtml(n.last_modified_at||'');
      var excerpt = n.excerpt ? '<p class="rc-excerpt">'+ escapeHtml(n.excerpt).slice(0,110) +'</p>' : '';
      return '<a class="recent-card" href="'+ n.url +'">'
            + '<div class="rc-head"><h3 class="rc-title">'+ title +'</h3><time class="rc-date">'+ date +'</time></div>'
            + excerpt
            + '</a>';
    }
    function render(list){ grid.innerHTML = list.map(card).join(''); }
    function byRecent(a,b){ return (b.last_modified_at||'').localeCompare(a.last_modified_at||''); }
    function filterByCategory(cat){
      if(!cat){ return notes.slice().sort(byRecent).slice(0,6); }
      return notes.filter(function(n){ return (n.categories||[]).indexOf(cat) !== -1; }).sort(byRecent).slice(0,12);
    }
    // 移除首页查询函数
    function setActivePill(el){ pills.forEach(function(p){ p.classList.remove('active'); }); if(el) el.classList.add('active'); }

    fetch('{{ site.baseurl }}/search.json').then(function(r){ return r.json(); }).then(function(json){
      notes = json;
      render(filterByCategory(null));
    });

    pills.forEach(function(p){
      p.addEventListener('click', function(e){
        e.preventDefault();
        var isActive = p.classList.contains('active');
        if(isActive){ setActivePill(null); render(filterByCategory(null)); return; }
        setActivePill(p);
        var cat = p.getAttribute('data-cat');
        render(filterByCategory(cat));
      });
    });

    // 添加轻微视差
    var hero = document.querySelector('.hero-inner');
    var b1 = document.querySelector('.hero-bg .b1');
    var b2 = document.querySelector('.hero-bg .b2');
    window.addEventListener('scroll', function(){
      var y = window.scrollY || 0;
      if(hero){ hero.style.transform = 'translateY(' + (y * -0.03) + 'px)'; }
      if(b1){ b1.style.transform = 'translateY(' + (y * 0.04) + 'px)'; }
      if(b2){ b2.style.transform = 'translateY(' + (y * -0.02) + 'px)'; }
    }, { passive: true });
  })();
</script>
