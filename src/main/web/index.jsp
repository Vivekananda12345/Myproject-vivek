<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Vivek Watches — Watches for Every Wrist</title>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@500;600;700;800&family=Inter:wght@400;500;600&family=IBM+Plex+Mono:wght@400;500&display=swap" rel="stylesheet">
<style>
  :root{
    --bg:#ffffff;
    --surface-alt:#f4f2ee;
    --header-dark:#12181f;
    --header-mid:#232b35;
    --brass:#c88a3b;
    --brass-light:#e0a85c;
    --text-dark:#0f1111;
    --text-muted:#565959;
    --price-red:#b12704;
    --star-gold:#de9a1f;
    --border:#d5d9d9;
    --green:#067d62;
  }

  *{margin:0;padding:0;box-sizing:border-box;}
  html{scroll-behavior:smooth;}
  body{
    font-family:'Inter', sans-serif;
    color:var(--text-dark);
    background:var(--bg);
    font-size:14px;
    line-height:1.5;
  }
  @media (prefers-reduced-motion: reduce){
    *{animation-duration:0.01ms !important; transition-duration:0.01ms !important;}
  }
  a{color:inherit; text-decoration:none;}
  ul{list-style:none;}
  button{font-family:inherit; cursor:pointer;}
  img,svg{display:block;}

  h1,h2,h3{font-family:'Poppins', sans-serif;}

  /* ===================== TOP BAR ===================== */
  .topbar{
    background:var(--header-dark);
    color:#fff;
    display:flex;
    align-items:center;
    gap:18px;
    padding:11px 16px;
    flex-wrap:wrap;
  }
  .logo{
    display:flex;
    align-items:center;
    gap:8px;
    font-family:'Poppins', sans-serif;
    font-weight:800;
    font-size:20px;
    letter-spacing:-0.01em;
    padding:6px 8px;
    border:1px solid transparent;
    border-radius:3px;
  }
  .logo:hover{border-color:#fff;}
  .logo .dot{color:var(--brass-light);}
  .logo-mark{width:26px; height:26px;}

  .deliver{
    display:flex;
    align-items:center;
    gap:6px;
    font-size:12px;
    padding:6px 8px;
    border:1px solid transparent;
    border-radius:3px;
    white-space:nowrap;
  }
  .deliver:hover{border-color:#fff;}
  .deliver strong{font-size:13px; font-weight:600; display:block;}
  .deliver .muted{color:#c7c9ca;}

  .search-bar{
    flex:1;
    display:flex;
    min-width:220px;
    border-radius:4px;
    overflow:hidden;
    height:38px;
  }
  .search-cat{
    background:#e7e9ec;
    color:var(--text-dark);
    border:none;
    padding:0 10px;
    font-size:12px;
    border-right:1px solid var(--border);
  }
  .search-input{
    flex:1;
    border:none;
    padding:0 12px;
    font-size:14px;
    outline:none;
  }
  .search-btn{
    width:44px;
    background:var(--brass-light);
    border:none;
    display:flex;
    align-items:center;
    justify-content:center;
    transition:background 0.2s ease;
  }
  .search-btn:hover{background:var(--brass);}

  .top-actions{
    display:flex;
    align-items:center;
    gap:6px;
  }
  .top-action{
    display:flex;
    flex-direction:column;
    padding:6px 10px;
    border:1px solid transparent;
    border-radius:3px;
    font-size:12px;
    line-height:1.3;
  }
  .top-action:hover{border-color:#fff;}
  .top-action strong{font-size:13px; font-weight:600;}

  .cart-action{
    display:flex;
    align-items:flex-end;
    gap:5px;
    padding:6px 10px;
    border:1px solid transparent;
    border-radius:3px;
    position:relative;
  }
  .cart-action:hover{border-color:#fff;}
  .cart-count{
    position:absolute;
    top:-2px;
    left:14px;
    background:var(--brass-light);
    color:var(--header-dark);
    font-weight:700;
    font-size:12px;
    width:18px;height:18px;
    border-radius:50%;
    display:flex;align-items:center;justify-content:center;
  }
  .cart-label{font-size:13px; font-weight:600;}

  /* ===================== SECOND NAV ===================== */
  .subnav{
    background:var(--header-mid);
    color:#fff;
    display:flex;
    align-items:center;
    gap:4px;
    padding:8px 14px;
    overflow-x:auto;
    white-space:nowrap;
  }
  .subnav a{
    font-size:13px;
    padding:6px 9px;
    border:1px solid transparent;
    border-radius:3px;
  }
  .subnav a:hover{border-color:#fff;}
  .subnav a.all{font-weight:700;}

  /* ===================== HERO ===================== */
  .hero{
    position:relative;
    background:linear-gradient(135deg, #1a2129 0%, #2b3542 55%, #3d4a58 100%);
    color:#fff;
    padding:56px 6vw 90px;
    overflow:hidden;
  }
  .hero-inner{
    max-width:640px;
    position:relative;
    z-index:2;
  }
  .hero-eyebrow{
    font-family:'IBM Plex Mono', monospace;
    font-size:11px;
    letter-spacing:0.2em;
    text-transform:uppercase;
    color:var(--brass-light);
    margin-bottom:14px;
  }
  .hero h1{
    font-size:clamp(30px,4.4vw,48px);
    font-weight:700;
    line-height:1.12;
    margin-bottom:16px;
  }
  .hero p{
    color:#d7dade;
    font-size:16px;
    max-width:46ch;
    margin-bottom:26px;
  }
  .hero-btn{
    display:inline-block;
    background:var(--brass-light);
    color:var(--header-dark);
    font-weight:700;
    font-size:14px;
    padding:13px 26px;
    border-radius:4px;
    transition:background 0.2s ease;
  }
  .hero-btn:hover{background:var(--brass);}

  .hero-watch{
    position:absolute;
    right:4vw;
    top:50%;
    transform:translateY(-50%);
    width:min(320px, 38vw);
    opacity:0.95;
  }
  @media (max-width:760px){ .hero-watch{display:none;} }

  /* card that overlaps hero bottom, amazon-style */
  .hero-shelf{
    max-width:1400px;
    margin:-56px auto 0;
    padding:0 6vw;
    position:relative;
    z-index:3;
  }
  .shelf-card{
    background:#fff;
    border-radius:6px;
    box-shadow:0 2px 10px rgba(0,0,0,0.12);
    padding:20px 20px 16px;
  }
  .shelf-title{
    font-family:'Poppins', sans-serif;
    font-weight:700;
    font-size:17px;
    margin-bottom:14px;
  }
  .shelf-grid{
    display:grid;
    grid-template-columns:repeat(4, 1fr);
    gap:16px;
  }
  @media (max-width:900px){ .shelf-grid{grid-template-columns:repeat(2,1fr);} }
  @media (max-width:520px){ .shelf-grid{grid-template-columns:1fr;} }

  .shelf-item{
    display:flex;
    flex-direction:column;
    gap:8px;
  }
  .shelf-thumb{
    background:var(--surface-alt);
    border-radius:4px;
    aspect-ratio:1/0.85;
    display:flex;
    align-items:center;
    justify-content:center;
    padding:14px;
    transition:box-shadow 0.2s ease;
  }
  .shelf-item:hover .shelf-thumb{box-shadow:0 0 0 2px var(--brass-light) inset;}
  .shelf-thumb svg{width:60%; height:auto;}
  .shelf-item h3{font-size:13px; font-weight:600; color:var(--text-dark);}
  .shelf-item .link-cta{font-size:12.5px; color:#0066c0;}
  .shelf-item .link-cta:hover{color:var(--price-red); text-decoration:underline;}

  /* ===================== CATEGORY TILES ===================== */
  .section{
    max-width:1400px;
    margin:0 auto;
    padding:36px 6vw;
  }
  .section-title{
    font-family:'Poppins', sans-serif;
    font-weight:700;
    font-size:22px;
    margin-bottom:18px;
  }
  .tiles{
    display:grid;
    grid-template-columns:repeat(4, 1fr);
    gap:18px;
  }
  @media (max-width:900px){ .tiles{grid-template-columns:repeat(2,1fr);} }
  @media (max-width:520px){ .tiles{grid-template-columns:1fr;} }

  .tile{
    background:#fff;
    border:1px solid var(--border);
    border-radius:6px;
    padding:20px;
    display:flex;
    flex-direction:column;
    gap:12px;
    transition:box-shadow 0.2s ease, transform 0.2s ease;
  }
  .tile:hover{box-shadow:0 4px 14px rgba(0,0,0,0.1); transform:translateY(-2px);}
  .tile h3{font-size:16px; font-weight:700;}
  .tile-thumb{
    background:var(--surface-alt);
    border-radius:4px;
    aspect-ratio:1/0.75;
    display:flex;align-items:center;justify-content:center;
  }
  .tile-thumb svg{width:56%; height:auto;}
  .tile-link{font-size:13px; color:#0066c0; font-weight:600;}
  .tile-link:hover{color:var(--price-red);}

  /* ===================== PRODUCT GRID ===================== */
  .product-section{
    background:var(--surface-alt);
    padding:44px 6vw 60px;
  }
  .product-section-inner{max-width:1400px; margin:0 auto;}

  .filter-bar{
    display:flex;
    gap:10px;
    flex-wrap:wrap;
    margin-bottom:24px;
  }
  .filter-chip{
    background:#fff;
    border:1px solid var(--border);
    border-radius:20px;
    padding:8px 16px;
    font-size:13px;
    font-weight:500;
    color:var(--text-dark);
    transition:border-color 0.2s ease, background 0.2s ease;
  }
  .filter-chip:hover{border-color:var(--brass);}
  .filter-chip.active{
    background:var(--header-dark);
    color:#fff;
    border-color:var(--header-dark);
  }

  .product-grid{
    display:grid;
    grid-template-columns:repeat(4, 1fr);
    gap:18px;
  }
  @media (max-width:1080px){ .product-grid{grid-template-columns:repeat(3,1fr);} }
  @media (max-width:760px){ .product-grid{grid-template-columns:repeat(2,1fr);} }
  @media (max-width:480px){ .product-grid{grid-template-columns:1fr;} }

  .product-card{
    background:#fff;
    border-radius:6px;
    padding:16px;
    display:flex;
    flex-direction:column;
    gap:8px;
    border:1px solid transparent;
    transition:box-shadow 0.2s ease, border-color 0.2s ease;
    position:relative;
  }
  .product-card:hover{box-shadow:0 4px 14px rgba(0,0,0,0.1); border-color:var(--border);}

  .badge{
    position:absolute;
    top:14px; left:14px;
    background:var(--price-red);
    color:#fff;
    font-size:10.5px;
    font-weight:700;
    padding:3px 8px;
    border-radius:3px;
    letter-spacing:0.03em;
    z-index:2;
  }
  .badge.new{background:var(--green);}

  .product-thumb{
    background:var(--surface-alt);
    border-radius:4px;
    aspect-ratio:1/0.9;
    display:flex;
    align-items:center;
    justify-content:center;
    padding:16px;
    margin-bottom:6px;
  }
  .product-thumb svg{width:62%; height:auto;}

  .product-title{
    font-size:14px;
    font-weight:600;
    color:var(--text-dark);
    display:-webkit-box;
    -webkit-line-clamp:2;
    -webkit-box-orient:vertical;
    overflow:hidden;
    min-height:36px;
  }

  .rating{
    display:flex;
    align-items:center;
    gap:6px;
    font-size:12.5px;
  }
  .stars{color:var(--star-gold); letter-spacing:1px; font-size:13px;}
  .rating-count{color:#0066c0;}

  .price-row{
    display:flex;
    align-items:baseline;
    gap:8px;
    margin-top:2px;
  }
  .price-now{
    font-family:'IBM Plex Mono', monospace;
    font-size:19px;
    font-weight:600;
    color:var(--text-dark);
  }
  .price-was{
    font-size:12.5px;
    color:var(--text-muted);
    text-decoration:line-through;
  }
  .price-off{
    font-size:12.5px;
    color:var(--price-red);
    font-weight:600;
  }

  .delivery-note{font-size:12px; color:var(--text-muted);}
  .delivery-note strong{color:var(--text-dark);}

  .add-cart-btn{
    margin-top:8px;
    background:var(--brass-light);
    border:1px solid var(--brass);
    border-radius:20px;
    padding:9px 0;
    font-size:13px;
    font-weight:600;
    color:var(--header-dark);
    transition:background 0.2s ease;
  }
  .add-cart-btn:hover{background:var(--brass);}
  .add-cart-btn.added{background:var(--green); border-color:var(--green); color:#fff;}

  /* ===================== TRUST STRIP ===================== */
  .trust-strip{
    display:grid;
    grid-template-columns:repeat(4,1fr);
    gap:1px;
    background:var(--border);
    border-top:1px solid var(--border);
    border-bottom:1px solid var(--border);
  }
  @media (max-width:760px){ .trust-strip{grid-template-columns:repeat(2,1fr);} }
  .trust-item{
    background:#fff;
    padding:24px 22px;
    display:flex;
    gap:14px;
    align-items:flex-start;
  }
  .trust-icon{
    width:34px; height:34px;
    flex-shrink:0;
    color:var(--brass);
  }
  .trust-item h4{font-size:14px; font-weight:700; margin-bottom:3px;}
  .trust-item p{font-size:12.5px; color:var(--text-muted);}

  /* ===================== FOOTER ===================== */
  .back-top{
    background:#37475a;
    color:#fff;
    text-align:center;
    padding:16px;
    font-size:13px;
    transition:background 0.2s ease;
  }
  .back-top:hover{background:#41556d;}

  footer{
    background:var(--header-dark);
    color:#dfe3e6;
    padding:44px 6vw 24px;
  }
  .footer-grid{
    max-width:1400px;
    margin:0 auto;
    display:grid;
    grid-template-columns:repeat(4, 1fr);
    gap:28px;
    padding-bottom:30px;
    border-bottom:1px solid #3a4553;
  }
  @media (max-width:760px){ .footer-grid{grid-template-columns:repeat(2,1fr);} }
  .footer-col h4{
    font-family:'Poppins', sans-serif;
    font-size:14px;
    font-weight:600;
    color:#fff;
    margin-bottom:14px;
  }
  .footer-col li{margin-bottom:9px;}
  .footer-col a{font-size:12.5px; color:#c7ccd1;}
  .footer-col a:hover{text-decoration:underline; color:#fff;}

  .footer-bottom{
    max-width:1400px;
    margin:20px auto 0;
    display:flex;
    justify-content:space-between;
    align-items:center;
    flex-wrap:wrap;
    gap:12px;
    font-size:12px;
    color:#8f98a3;
  }

  a:focus-visible, button:focus-visible, input:focus-visible{
    outline:2px solid var(--brass-light);
    outline-offset:2px;
  }
</style>
</head>
<body>

<!-- ===================== TOP BAR ===================== -->
<header class="topbar">
  <a href="#" class="logo">
    <svg class="logo-mark" viewBox="0 0 40 40" fill="none">
      <circle cx="20" cy="20" r="17" stroke="#e0a85c" stroke-width="2"/>
      <line x1="20" y1="20" x2="20" y2="10" stroke="#ffffff" stroke-width="2" stroke-linecap="round"/>
      <line x1="20" y1="20" x2="27" y2="20" stroke="#ffffff" stroke-width="2" stroke-linecap="round"/>
    </svg>
    vivek<span class="dot">.</span>watches
  </a>

  <a href="#" class="deliver">
    <span>📍</span>
    <span>
      <span class="muted">Deliver to</span>
      <strong>Hyderabad 500001</strong>
    </span>
  </a>

  <form class="search-bar" role="search" onsubmit="return false;">
    <select class="search-cat" aria-label="Search category">
      <option>All</option>
      <option>Men's Watches</option>
      <option>Women's Watches</option>
      <option>Vintage &amp; Antique</option>
      <option>Smart Watches</option>
      <option>Straps &amp; Accessories</option>
    </select>
    <input class="search-input" type="text" placeholder="Search watches, brands, styles...">
    <button class="search-btn" aria-label="Search" type="submit">🔍</button>
  </form>

  <a href="#" class="top-action">
    <span class="muted" style="color:#c7c9ca;">Hello, sign in</span>
    <strong>Account &amp; Lists ▾</strong>
  </a>
  <a href="#" class="top-action">
    <span class="muted" style="color:#c7c9ca;">Returns</span>
    <strong>&amp; Orders</strong>
  </a>
  <a href="#cart" class="cart-action" id="cartAction">
    <span style="font-size:26px;">🛒</span>
    <span class="cart-count" id="cartCount">0</span>
    <span class="cart-label">Cart</span>
  </a>
</header>

<!-- ===================== SECOND NAV ===================== -->
<nav class="subnav">
  <a href="#collection" class="all">☰ All Categories</a>
  <a href="#collection">Today's Deals</a>
  <a href="#collection">Men's Watches</a>
  <a href="#collection">Women's Watches</a>
  <a href="#collection">Vintage &amp; Antique</a>
  <a href="#collection">Smart Watches</a>
  <a href="#collection">Straps &amp; Accessories</a>
  <a href="#collection">New Arrivals</a>
  <a href="#collection">Best Sellers</a>
</nav>

<!-- ===================== HERO ===================== -->
<section class="hero">
  <div class="hero-inner">
    <span class="hero-eyebrow">Big Watch Sale · Live Now</span>
    <h1>Timepieces for every wrist, every budget.</h1>
    <p>From everyday minimalist dials to vintage automatics, shop Vivek Watches' full collection — new arrivals dropping weekly, free delivery on orders over ₹2,000.</p>
    <a href="#collection" class="hero-btn">Shop the Collection</a>
  </div>

  <svg class="hero-watch" viewBox="0 0 300 300" fill="none" xmlns="http://www.w3.org/2000/svg" aria-hidden="true">
    <circle cx="150" cy="150" r="130" stroke="#e0a85c" stroke-width="1.5" opacity="0.7"/>
    <circle cx="150" cy="150" r="108" stroke="#4a5666" stroke-width="1"/>
    <circle cx="150" cy="150" r="3" fill="#e0a85c"/>
    <g stroke="#6b7684" stroke-width="1.2">
      <line x1="150" y1="34" x2="150" y2="48"/>
      <line x1="150" y1="252" x2="150" y2="266"/>
      <line x1="34" y1="150" x2="48" y2="150"/>
      <line x1="252" y1="150" x2="266" y2="150"/>
    </g>
    <line x1="150" y1="150" x2="150" y2="66" stroke="#fff" stroke-width="2" stroke-linecap="round" transform="rotate(150 150 150)"/>
    <line x1="150" y1="150" x2="150" y2="100" stroke="#fff" stroke-width="3" stroke-linecap="round" transform="rotate(40 150 150)"/>
    <line id="heroSec" x1="150" y1="150" x2="150" y2="55" stroke="#e0a85c" stroke-width="1" stroke-linecap="round"/>
  </svg>
</section>

<div class="hero-shelf">
  <div class="shelf-card">
    <div class="shelf-title">Explore watches by style</div>
    <div class="shelf-grid">
      <div class="shelf-item">
        <div class="shelf-thumb">
          <svg viewBox="0 0 100 100" fill="none"><circle cx="50" cy="50" r="40" stroke="#c88a3b" stroke-width="2.5"/><line x1="50" y1="50" x2="50" y2="26" stroke="#0f1111" stroke-width="2.5"/><line x1="50" y1="50" x2="68" y2="50" stroke="#0f1111" stroke-width="2"/></svg>
        </div>
        <h3>Classic Analog</h3>
        <a href="#collection" class="link-cta">Shop now</a>
      </div>
      <div class="shelf-item">
        <div class="shelf-thumb">
          <svg viewBox="0 0 100 100" fill="none"><rect x="26" y="26" width="48" height="48" rx="6" stroke="#c88a3b" stroke-width="2.5"/><line x1="50" y1="50" x2="50" y2="34" stroke="#0f1111" stroke-width="2.5"/><line x1="50" y1="50" x2="62" y2="50" stroke="#0f1111" stroke-width="2"/></svg>
        </div>
        <h3>Smart &amp; Digital</h3>
        <a href="#collection" class="link-cta">Shop now</a>
      </div>
      <div class="shelf-item">
        <div class="shelf-thumb">
          <svg viewBox="0 0 100 100" fill="none"><circle cx="50" cy="50" r="40" stroke="#c88a3b" stroke-width="2.5" stroke-dasharray="3 4"/><circle cx="50" cy="50" r="3" fill="#0f1111"/><line x1="50" y1="50" x2="50" y2="30" stroke="#0f1111" stroke-width="2"/></svg>
        </div>
        <h3>Vintage &amp; Antique</h3>
        <a href="#collection" class="link-cta">Shop now</a>
      </div>
      <div class="shelf-item">
        <div class="shelf-thumb">
          <svg viewBox="0 0 100 100" fill="none"><circle cx="50" cy="50" r="34" stroke="#c88a3b" stroke-width="2.5"/><circle cx="50" cy="50" r="34" stroke="#0f1111" stroke-width="1" stroke-dasharray="1 5"/></svg>
        </div>
        <h3>Women's Collection</h3>
        <a href="#collection" class="link-cta">Shop now</a>
      </div>
    </div>
  </div>
</div>

<!-- ===================== CATEGORY TILES ===================== -->
<section class="section">
  <h2 class="section-title">Shop by category</h2>
  <div class="tiles">
    <div class="tile">
      <h3>Men's Watches</h3>
      <div class="tile-thumb">
        <svg viewBox="0 0 100 80" fill="none"><circle cx="50" cy="40" r="30" stroke="#232b35" stroke-width="3"/><line x1="50" y1="40" x2="50" y2="20" stroke="#c88a3b" stroke-width="3"/></svg>
      </div>
      <a href="#collection" class="tile-link">See all →</a>
    </div>
    <div class="tile">
      <h3>Women's Watches</h3>
      <div class="tile-thumb">
        <svg viewBox="0 0 100 80" fill="none"><circle cx="50" cy="40" r="26" stroke="#232b35" stroke-width="3"/><circle cx="50" cy="40" r="26" stroke="#c88a3b" stroke-width="1" stroke-dasharray="1 4"/></svg>
      </div>
      <a href="#collection" class="tile-link">See all →</a>
    </div>
    <div class="tile">
      <h3>Vintage &amp; Antique</h3>
      <div class="tile-thumb">
        <svg viewBox="0 0 100 80" fill="none"><rect x="30" y="15" width="40" height="50" rx="4" stroke="#232b35" stroke-width="3"/><line x1="50" y1="40" x2="50" y2="26" stroke="#c88a3b" stroke-width="3"/></svg>
      </div>
      <a href="#collection" class="tile-link">See all →</a>
    </div>
    <div class="tile">
      <h3>Straps &amp; Accessories</h3>
      <div class="tile-thumb">
        <svg viewBox="0 0 100 80" fill="none"><rect x="35" y="10" width="30" height="60" rx="8" stroke="#232b35" stroke-width="3"/></svg>
      </div>
      <a href="#collection" class="tile-link">See all →</a>
    </div>
  </div>
</section>

<!-- ===================== PRODUCT GRID ===================== -->
<section class="product-section" id="collection">
  <div class="product-section-inner">
    <h2 class="section-title">Watches picked for you</h2>

    <div class="filter-bar">
      <button class="filter-chip active" data-filter="all">All</button>
      <button class="filter-chip" data-filter="men">Men's</button>
      <button class="filter-chip" data-filter="women">Women's</button>
      <button class="filter-chip" data-filter="vintage">Vintage</button>
      <button class="filter-chip" data-filter="smart">Smart</button>
      <button class="filter-chip" data-filter="deal">On Sale</button>
    </div>

    <div class="product-grid" id="productGrid">

      <article class="product-card" data-cat="men deal">
        <span class="badge">-18%</span>
        <div class="product-thumb">
          <svg viewBox="0 0 100 90" fill="none"><circle cx="50" cy="45" r="34" stroke="#232b35" stroke-width="3"/><line x1="50" y1="45" x2="50" y2="24" stroke="#0f1111" stroke-width="3" stroke-linecap="round"/><line x1="50" y1="45" x2="66" y2="45" stroke="#0f1111" stroke-width="2.5" stroke-linecap="round"/><circle cx="50" cy="45" r="3" fill="#c88a3b"/></svg>
        </div>
        <div class="product-title">Steel Chronograph — Classic Round Dial, Men's</div>
        <div class="rating"><span class="stars">★★★★☆</span><span class="rating-count">1,284</span></div>
        <div class="price-row">
          <span class="price-now">₹3,299</span>
          <span class="price-was">₹4,000</span>
          <span class="price-off">18% off</span>
        </div>
        <div class="delivery-note">Free delivery <strong>tomorrow</strong></div>
        <button class="add-cart-btn">Add to Cart</button>
      </article>

      <article class="product-card" data-cat="women">
        <div class="product-thumb">
          <svg viewBox="0 0 100 90" fill="none"><circle cx="50" cy="45" r="28" stroke="#232b35" stroke-width="3"/><circle cx="50" cy="45" r="28" stroke="#c88a3b" stroke-width="1" stroke-dasharray="1 4"/><line x1="50" y1="45" x2="50" y2="28" stroke="#0f1111" stroke-width="2.5" stroke-linecap="round"/><line x1="50" y1="45" x2="60" y2="45" stroke="#0f1111" stroke-width="2" stroke-linecap="round"/></svg>
        </div>
        <div class="product-title">Rose Gold Minimalist Watch — Women's Mesh Strap</div>
        <div class="rating"><span class="stars">★★★★★</span><span class="rating-count">932</span></div>
        <div class="price-row">
          <span class="price-now">₹2,799</span>
        </div>
        <div class="delivery-note">Free delivery <strong>Fri, 15 Aug</strong></div>
        <button class="add-cart-btn">Add to Cart</button>
      </article>

      <article class="product-card" data-cat="vintage">
        <span class="badge new">Rare Find</span>
        <div class="product-thumb">
          <svg viewBox="0 0 100 90" fill="none"><circle cx="50" cy="45" r="32" stroke="#232b35" stroke-width="3"/><circle cx="50" cy="45" r="22" stroke="#3a2f22" stroke-width="1"/><line x1="50" y1="45" x2="50" y2="27" stroke="#0f1111" stroke-width="2.5" stroke-linecap="round"/><line x1="50" y1="45" x2="63" y2="53" stroke="#0f1111" stroke-width="2" stroke-linecap="round"/></svg>
        </div>
        <div class="product-title">1960s Hand-Wound Vintage Watch — Restored, Steel Case</div>
        <div class="rating"><span class="stars">★★★★☆</span><span class="rating-count">211</span></div>
        <div class="price-row">
          <span class="price-now">₹6,850</span>
        </div>
        <div class="delivery-note"><strong>Only 2 left</strong> in stock</div>
        <button class="add-cart-btn">Add to Cart</button>
      </article>

      <article class="product-card" data-cat="smart deal">
        <span class="badge">-25%</span>
        <div class="product-thumb">
          <svg viewBox="0 0 100 90" fill="none"><rect x="26" y="14" width="48" height="62" rx="10" stroke="#232b35" stroke-width="3"/><line x1="50" y1="45" x2="50" y2="30" stroke="#0f1111" stroke-width="2.5" stroke-linecap="round"/><line x1="50" y1="45" x2="60" y2="45" stroke="#0f1111" stroke-width="2" stroke-linecap="round"/></svg>
        </div>
        <div class="product-title">FitTrack Smart Watch — Heart Rate &amp; Sleep Monitor</div>
        <div class="rating"><span class="stars">★★★★☆</span><span class="rating-count">3,410</span></div>
        <div class="price-row">
          <span class="price-now">₹2,249</span>
          <span class="price-was">₹2,999</span>
          <span class="price-off">25% off</span>
        </div>
        <div class="delivery-note">Free delivery <strong>tomorrow</strong></div>
        <button class="add-cart-btn">Add to Cart</button>
      </article>

      <article class="product-card" data-cat="men">
        <div class="product-thumb">
          <svg viewBox="0 0 100 90" fill="none"><circle cx="50" cy="45" r="34" stroke="#232b35" stroke-width="3"/><circle cx="50" cy="45" r="34" stroke="#c88a3b" stroke-width="1"/><line x1="50" y1="45" x2="50" y2="22" stroke="#0f1111" stroke-width="3" stroke-linecap="round"/><line x1="50" y1="45" x2="68" y2="45" stroke="#0f1111" stroke-width="2.5" stroke-linecap="round"/></svg>
        </div>
        <div class="product-title">Black Dial Automatic — Men's Leather Strap</div>
        <div class="rating"><span class="stars">★★★★★</span><span class="rating-count">1,876</span></div>
        <div class="price-row">
          <span class="price-now">₹4,599</span>
        </div>
        <div class="delivery-note">Free delivery <strong>Sat, 16 Aug</strong></div>
        <button class="add-cart-btn">Add to Cart</button>
      </article>

      <article class="product-card" data-cat="women deal">
        <span class="badge">-12%</span>
        <div class="product-thumb">
          <svg viewBox="0 0 100 90" fill="none"><circle cx="50" cy="45" r="26" stroke="#232b35" stroke-width="3"/><circle cx="50" cy="45" r="2.5" fill="#c88a3b"/><line x1="50" y1="45" x2="50" y2="30" stroke="#0f1111" stroke-width="2" stroke-linecap="round"/><line x1="50" y1="45" x2="58" y2="45" stroke="#0f1111" stroke-width="1.5" stroke-linecap="round"/></svg>
        </div>
        <div class="product-title">Pearl Dial Bracelet Watch — Women's Steel</div>
        <div class="rating"><span class="stars">★★★★☆</span><span class="rating-count">654</span></div>
        <div class="price-row">
          <span class="price-now">₹1,999</span>
          <span class="price-was">₹2,270</span>
          <span class="price-off">12% off</span>
        </div>
        <div class="delivery-note">Free delivery <strong>tomorrow</strong></div>
        <button class="add-cart-btn">Add to Cart</button>
      </article>

      <article class="product-card" data-cat="vintage">
        <div class="product-thumb">
          <svg viewBox="0 0 100 90" fill="none"><rect x="28" y="16" width="44" height="58" rx="5" stroke="#232b35" stroke-width="3"/><line x1="50" y1="45" x2="50" y2="28" stroke="#0f1111" stroke-width="2.5" stroke-linecap="round"/><line x1="50" y1="45" x2="61" y2="45" stroke="#0f1111" stroke-width="2" stroke-linecap="round"/></svg>
        </div>
        <div class="product-title">Art Deco Rectangular Dress Watch — Gold Tone, Restored</div>
        <div class="rating"><span class="stars">★★★★★</span><span class="rating-count">98</span></div>
        <div class="price-row">
          <span class="price-now">₹5,450</span>
        </div>
        <div class="delivery-note">Ships in <strong>3–5 days</strong></div>
        <button class="add-cart-btn">Add to Cart</button>
      </article>

      <article class="product-card" data-cat="smart">
        <span class="badge new">New</span>
        <div class="product-thumb">
          <svg viewBox="0 0 100 90" fill="none"><rect x="24" y="12" width="52" height="66" rx="14" stroke="#232b35" stroke-width="3"/><circle cx="50" cy="45" r="15" stroke="#0f1111" stroke-width="2"/></svg>
        </div>
        <div class="product-title">PulseWear Pro — GPS Smart Watch, 7-Day Battery</div>
        <div class="rating"><span class="stars">★★★★☆</span><span class="rating-count">512</span></div>
        <div class="price-row">
          <span class="price-now">₹3,999</span>
        </div>
        <div class="delivery-note">Free delivery <strong>tomorrow</strong></div>
        <button class="add-cart-btn">Add to Cart</button>
      </article>

    </div>
  </div>
</section>

<!-- ===================== TRUST STRIP ===================== -->
<section class="trust-strip">
  <div class="trust-item">
    <svg class="trust-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.6"><path d="M3 7h13v10H3z"/><path d="M16 10h3l2 3v4h-5z"/><circle cx="7.5" cy="18" r="1.6"/><circle cx="17.5" cy="18" r="1.6"/></svg>
    <div><h4>Free delivery</h4><p>On all orders over ₹2,000, pan-India.</p></div>
  </div>
  <div class="trust-item">
    <svg class="trust-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.6"><path d="M12 2 4 5v6c0 5 3.4 8.7 8 11 4.6-2.3 8-6 8-11V5z"/></svg>
    <div><h4>Authenticity guaranteed</h4><p>Every watch inspected before it ships.</p></div>
  </div>
  <div class="trust-item">
    <svg class="trust-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.6"><path d="M4 4h16v13H7l-3 3z"/></svg>
    <div><h4>7-day easy returns</h4><p>Not the right fit? Send it back, no questions.</p></div>
  </div>
  <div class="trust-item">
    <svg class="trust-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.6"><circle cx="12" cy="12" r="9"/><path d="M12 7v5l3 3"/></svg>
    <div><h4>1-year warranty</h4><p>Movement and case defects covered.</p></div>
  </div>
</section>

<a href="#" class="back-top">▲ Back to top</a>

<footer>
  <div class="footer-grid">
    <div class="footer-col">
      <h4>Get to Know Us</h4>
      <ul>
        <li><a href="#">About Vivek Watches</a></li>
        <li><a href="#">Careers</a></li>
        <li><a href="#">Press</a></li>
      </ul>
    </div>
    <div class="footer-col">
      <h4>Connect with Us</h4>
      <ul>
        <li><a href="#">Instagram</a></li>
        <li><a href="#">Facebook</a></li>
        <li><a href="mailto:hello@vivekwatches.example">Email us</a></li>
      </ul>
    </div>
    <div class="footer-col">
      <h4>Let Us Help You</h4>
      <ul>
        <li><a href="#">Your Account</a></li>
        <li><a href="#">Returns &amp; Orders</a></li>
        <li><a href="#">Shipping Info</a></li>
        <li><a href="#">Help Centre</a></li>
      </ul>
    </div>
    <div class="footer-col">
      <h4>Shop</h4>
      <ul>
        <li><a href="#collection">Men's Watches</a></li>
        <li><a href="#collection">Women's Watches</a></li>
        <li><a href="#collection">Vintage &amp; Antique</a></li>
        <li><a href="#collection">Smart Watches</a></li>
      </ul>
    </div>
  </div>
  <div class="footer-bottom">
    <span>© 2026 Vivek Watches. All rights reserved.</span>
    <span>Hyderabad, India</span>
  </div>
</footer>

<script>
  // cart count
  (function(){
    var count = 0;
    var countEl = document.getElementById('cartCount');
    document.querySelectorAll('.add-cart-btn').forEach(function(btn){
      btn.addEventListener('click', function(){
        count++;
        countEl.textContent = count;
        var original = btn.textContent;
        btn.textContent = 'Added ✓';
        btn.classList.add('added');
        setTimeout(function(){
          btn.textContent = original;
          btn.classList.remove('added');
        }, 1200);
      });
    });
  })();

  // filter chips
  (function(){
    var chips = document.querySelectorAll('.filter-chip');
    var cards = document.querySelectorAll('#productGrid .product-card');
    chips.forEach(function(chip){
      chip.addEventListener('click', function(){
        chips.forEach(function(c){ c.classList.remove('active'); });
        chip.classList.add('active');
        var f = chip.getAttribute('data-filter');
        cards.forEach(function(card){
          var cats = card.getAttribute('data-cat');
          if(f === 'all' || cats.indexOf(f) !== -1){
            card.style.display = '';
          } else {
            card.style.display = 'none';
          }
        });
      });
    });
  })();

  // ambient hero second hand
  (function(){
    var sec = document.getElementById('heroSec');
    if(!sec) return;
    if(window.matchMedia('(prefers-reduced-motion: reduce)').matches) return;
    function tick(){
      var now = new Date();
      var deg = (now.getSeconds() + now.getMilliseconds()/1000) * 6;
      sec.setAttribute('transform', 'rotate(' + deg + ' 150 150)');
      requestAnimationFrame(tick);
    }
    tick();
  })();
</script>

</body>
</html>
