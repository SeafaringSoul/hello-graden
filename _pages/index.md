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
    <h1 class="hero-title">数字花园</h1>
    <p class="hero-subtitle">让知识自然生长</p>
    <p class="hero-desc">在这里记录思考，连接想法，构建属于你的知识网络。</p>
    <div class="hero-actions">
      <a class="btn primary" href="{{ site.baseurl }}/notes/">浏览所有笔记</a>
      <a class="btn ghost" href="{{ site.baseurl }}/search/">搜索</a>
    </div>
  </div>
</section>

<section class="home-features">
  <div class="feature-grid">
    <div class="glass-card">
      <div class="card-icon">🌱</div>
      <h3>持续生长</h3>
      <p>知识在不断迭代中完善</p>
    </div>
    <div class="glass-card">
      <div class="card-icon">🔗</div>
      <h3>连接一切</h3>
      <p>双向链接构建知识网络</p>
    </div>
    <div class="glass-card">
      <div class="card-icon">✨</div>
      <h3>轻盈高效</h3>
      <p>极简设计，专注内容</p>
    </div>
    <div class="glass-card">
      <div class="card-icon">🔍</div>
      <h3>快速检索</h3>
      <p>强大的搜索功能，让知识触手可及。</p>
    </div>
    </div>
</section>

<section class="home-categories">
  <h2>热门主题</h2>
  <div class="pill-row">
  {% assign all_categories = site.categories %}
  {% for cat_pair in all_categories limit: 24 %}
    {% assign cat_name = cat_pair | first %}
    <a href="{{ site.baseurl }}/categories/#{{ cat_name | slugize }}" class="pill filter" data-cat="{{ cat_name }}">
      <span class="pill-text">{{ cat_name }}</span>
      </a>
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
  /* 首页 · 苹果风格重设计 */
  .home-hero {
    position: relative;
    padding: 6rem 1rem 5rem;
    border-radius: 20px;
    overflow: hidden;
    background: radial-gradient(1200px 600px at 50% -10%, rgba(99,102,241,0.15), transparent),
                linear-gradient(180deg, #ffffff, #fafbfc);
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
  .hero-title { font-size: 3.5rem; font-weight: 700; letter-spacing: -0.03em; color: #1a1a1a; margin: 0 0 0.75rem 0; line-height: 1.1; }
  .hero-subtitle { color: #666; font-weight: 500; margin: 0 0 1rem 0; font-size: 1.1rem; }
  .hero-desc { color: #888; max-width: 600px; margin: 0 auto 2rem; font-size: 1rem; line-height: 1.6; }
  .hero-actions { display: flex; gap: 0.75rem; justify-content: center; }
  .btn { display: inline-block; padding: 0.8rem 1.5rem; border-radius: 12px; text-decoration: none; font-weight: 500; transition: all 0.3s ease; font-size: 0.95rem; }
  .btn.primary { background: #1a1a1a; color: #fff; border: 1px solid #1a1a1a; }
  .btn.primary:hover { transform: translateY(-1px); box-shadow: 0 8px 20px rgba(26,26,26,0.2); background: #333; }
  .btn.ghost { background: rgba(255,255,255,0.8); backdrop-filter: blur(20px); color: #1a1a1a; border: 1px solid rgba(0,0,0,0.1); }
  .btn.ghost:hover { transform: translateY(-1px); box-shadow: 0 8px 20px rgba(0,0,0,0.1); background: rgba(255,255,255,0.9); }

  /* 移除首页搜索框样式 */

  .home-features { margin: 4rem 0; }
  .feature-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(280px, 1fr)); gap: 1.5rem; }
  .glass-card { background: rgba(255,255,255,0.7); border: 1px solid rgba(0,0,0,0.05); backdrop-filter: blur(20px); border-radius: 20px; padding: 2rem 1.5rem; box-shadow: 0 4px 20px rgba(0,0,0,0.05); transition: all 0.3s ease; text-align: center; }
  .glass-card:hover { transform: translateY(-6px); box-shadow: 0 20px 40px rgba(0,0,0,0.1); background: rgba(255,255,255,0.8); }
  .glass-card .card-icon { font-size: 2rem; margin-bottom: 1rem; }
  .glass-card h3 { margin: 0 0 0.5rem 0; font-size: 1.2rem; font-weight: 600; color: #1a1a1a; }
  .glass-card p { margin: 0; color: #666; font-size: 0.95rem; line-height: 1.5; }

  .home-categories { margin: 4rem 0; text-align: center; }
  .home-categories h2 { margin: 0 0 1.5rem 0; font-size: 1.8rem; font-weight: 600; color: #1a1a1a; }
  .pill-row { display: flex; gap: 0.6rem; overflow-x: auto; -webkit-overflow-scrolling: touch; padding: 0.25rem 0.5rem; justify-content: flex-start; scroll-snap-type: x mandatory; mask-image: linear-gradient(to right, rgba(0,0,0,0.0) 0, rgba(0,0,0,1) 24px, rgba(0,0,0,1) calc(100% - 24px), rgba(0,0,0,0.0) 100%); }
  .pill { 
    display: inline-flex;
    align-items: center;
    justify-content: center;
    padding: 0.45rem 1rem; 
    border-radius: 999px; 
    color: #fff; 
    text-decoration: none;
    transition: all 0.25s ease;
    /* 取消全局 a 样式的下划线与 hover 背景 */
    border-bottom: 0 !important;
    background-clip: padding-box;
    /* 彩虹渐变 */
    background: linear-gradient(90deg,
      #ff3e3e 0%,
      #ff8a00 16%,
      #ffd300 33%,
      #00d27a 50%,
      #1ea7ff 66%,
      #8b5cf6 83%,
      #ff3e81 100%);
    background-size: 200% 100%;
    box-shadow: 0 2px 8px rgba(0,0,0,0.08);
    text-shadow: 0 1px 1px rgba(0,0,0,0.2);
    font-weight: 500;
    letter-spacing: 0.01em;
    position: relative;
    overflow: hidden;
    margin: 0 0.3rem 0.5rem 0;
  }
  
  .pill-text {
    font-weight: 500;
    letter-spacing: -0.01em;
    font-size: 0.85rem;
  }

  .pill .pill-arrow {
    margin-left: 0.4rem;
    font-size: 0.9em;
    opacity: 0.8;
    transition: transform 0.2s ease, opacity 0.2s ease;
  }
  
  .pill:hover .pill-arrow {
    transform: translateX(3px);
    opacity: 1;
  }
  
  .pill::after {
    content: "";
    position: absolute;
    top: 0;
    left: 0;
    right: 0;
    height: 50%;
    background: linear-gradient(to bottom, rgba(255,255,255,0.18) 0%, rgba(255,255,255,0) 100%);
    border-radius: 999px 999px 0 0;
    pointer-events: none;
  }
  
  .pill:hover { 
    transform: translateY(-2px); 
    box-shadow: 0 10px 20px rgba(0,0,0,0.12);
    background-position: 100% 0;
    background-color: transparent !important;
  }
  
  .pill.active { 
    transform: translateY(-3px); 
    box-shadow: 0 4px 12px rgba(0,0,0,0.15), 0 0 0 1px rgba(255,255,255,0.4) inset;
  }
  
  /* 彩色循环：为不同胶囊分配不同色相 */
  .pill:nth-child(6n+1) { --h: 250; --s: 80%; --l: 60%; } /* 紫 */
  .pill:nth-child(6n+2) { --h: 200; --s: 75%; --l: 55%; } /* 蓝 */
  .pill:nth-child(6n+3) { --h: 160; --s: 70%; --l: 50%; } /* 青绿 */
  .pill:nth-child(6n+4) { --h: 120; --s: 65%; --l: 45%; } /* 绿 */
  .pill:nth-child(6n+5) { --h: 35; --s: 90%; --l: 55%; }  /* 橙 */
  .pill:nth-child(6n+6) { --h: 340; --s: 85%; --l: 60%; } /* 粉红 */
  .pill { scroll-snap-align: start; white-space: nowrap; opacity: 0; transform: translateY(6px); animation: fadeInUp 0.4s ease forwards; }
  .pill:nth-child(1){ animation-delay: 0.02s }
  .pill:nth-child(2){ animation-delay: 0.04s }
  .pill:nth-child(3){ animation-delay: 0.06s }
  .pill:nth-child(4){ animation-delay: 0.08s }
  .pill:nth-child(5){ animation-delay: 0.10s }
  .pill:nth-child(6){ animation-delay: 0.12s }
  @keyframes fadeInUp { to { opacity: 1; transform: translateY(0); } }

  .home-recent { margin: 4rem 0; }
  .home-recent h2 { text-align: center; margin: 0 0 2rem 0; font-size: 1.8rem; font-weight: 600; color: #1a1a1a; }
  .recent-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(280px, 1fr)); gap: 1rem; }
  .recent-card { display: flex; flex-direction: column; background: var(--card-bg); border: 1px solid rgba(0,0,0,0.06); border-radius: 16px; padding: 1.1rem 1.2rem; text-decoration: none; color: inherit; box-shadow: var(--shadow); transition: var(--transition); min-height: 170px; }
  .recent-card:hover { transform: translateY(-3px); box-shadow: 0 12px 30px rgba(0,0,0,0.12); }
  .rc-head { display: flex; align-items: baseline; justify-content: space-between; gap: 0.6rem; margin-bottom: 0.2rem; }
  .recent-card { position: relative; }
  .rc-tags { display: flex; flex-wrap: wrap; gap: 0.35rem; }
  .rc-title { margin: 0; font-weight: 700; color: var(--text-color); font-size: 1.14rem; letter-spacing: -0.01em; line-height: 1.35; display: -webkit-box; -webkit-line-clamp: 2; -webkit-box-orient: vertical; overflow: hidden; }
  .rc-date { color: var(--text-light); font-size: 0.82rem; white-space: nowrap; }
  .rc-excerpt { margin: 0.4rem 0 0.6rem 0; color: var(--text-light); font-size: 0.92rem; line-height: 1.6; display: -webkit-box; -webkit-line-clamp: 3; -webkit-box-orient: vertical; overflow: hidden; position: relative; }
  .rc-excerpt::before { content: ""; display: block; height: 1px; width: 100%; background: rgba(0,0,0,0.06); margin-bottom: 0.4rem; }
  .rc-foot { margin-top: auto; display: flex; align-items: center; justify-content: space-between; gap: 0.6rem; padding-top: 0.4rem; }
  .rc-tags .tag { 
    display: inline-flex;
    align-items: center;
    background: linear-gradient(135deg, rgba(99,102,241,0.1) 0%, rgba(16,185,129,0.1) 100%); 
    border: 1px solid rgba(99,102,241,0.2); 
    color: #6366f1; 
    border-radius: 999px; 
    padding: 0.1rem 0.5rem; 
    font-size: 0.78rem;
    font-weight: 500;
  }
  
  .rc-more { 
    display: inline-flex;
    align-items: center;
    color: var(--primary-color); 
    font-size: 0.85rem; 
    font-weight: 500;
    opacity: 0.9; 
    position: relative;
  }
  
  .rc-more::after {
    content: "→";
    display: inline-block;
    margin-left: 0.15rem;
    transition: transform 0.2s ease;
  }
  
  .recent-card:hover .rc-more::after {
    transform: translateX(3px);
  }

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
      var tags = (n.categories||[]).slice(0,2).map(function(c){ return '<span class=\'tag\'>'+escapeHtml(c)+'</span>'; }).join('');
      return '<a class="recent-card" href="'+ n.url +'">'
            + '<div class="rc-head"><h3 class="rc-title">'+ title +'</h3><time class="rc-date">'+ date +'</time></div>'
            + excerpt
            + '<div class="rc-foot">'
            +   '<div class="rc-tags">'+ tags +'</div>'
            +   '<span class="rc-more">阅读</span>'
            + '</div>'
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
