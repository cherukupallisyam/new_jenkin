:root {
    --bg: #0b0f19;
    --card: rgba(255,255,255,0.06);
    --card-solid: #121a2a;
    --text: #eaf0ff;
    --muted: rgba(234,240,255,0.65);
    --primary: #6c7cff;
    --accent: #00e5ff;
    --success: #2cff9c;
    --radius: 16px;
    --shadow: 0 10px 30px rgba(0,0,0,0.35);
}

* { box-sizing: border-box; }

body {
    margin: 0;
    font-family: Inter, sans-serif;
    background: radial-gradient(circle at top, #121a2a, #070a12);
    color: var(--text);
}

/* HEADER */
header {
    position: sticky;
    top: 0;
    backdrop-filter: blur(18px);
    background: rgba(10, 15, 25, 0.6);
    border-bottom: 1px solid rgba(255,255,255,0.06);
    z-index: 50;
}

.header-inner {
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 14px 0;
}

.brand {
    font-size: 20px;
    font-weight: 800;
}

.brand .accent {
    color: var(--accent);
}

/* SEARCH */
.search {
    background: rgba(255,255,255,0.06);
    border: 1px solid rgba(255,255,255,0.08);
    border-radius: 999px;
    padding: 8px 14px;
    display: flex;
    align-items: center;
    gap: 8px;
    min-width: 260px;
}

.search input {
    background: transparent;
    border: none;
    outline: none;
    color: white;
    width: 100%;
}

/* HERO */
.hero {
    padding: 90px 20px;
    text-align: center;
    background: radial-gradient(circle at top, rgba(108,124,255,0.4), transparent 60%),
                radial-gradient(circle at bottom, rgba(0,229,255,0.2), transparent 70%);
}

.hero h1 {
    font-size: 48px;
    font-weight: 800;
    margin-bottom: 12px;
}

.hero p {
    color: var(--muted);
    max-width: 700px;
    margin: auto;
}

/* BUTTONS */
.btn {
    padding: 12px 20px;
    border-radius: 999px;
    border: none;
    cursor: pointer;
    font-weight: 600;
    transition: 0.25s;
}

.btn-primary {
    background: linear-gradient(135deg, var(--primary), var(--accent));
    color: black;
}

.btn-primary:hover {
    transform: translateY(-2px);
    box-shadow: 0 10px 20px rgba(0,229,255,0.25);
}

.btn-ghost {
    background: transparent;
    border: 1px solid rgba(255,255,255,0.2);
    color: white;
}

/* SECTIONS */
.section {
    padding: 60px 0;
}

.title {
    text-align: center;
    margin-bottom: 30px;
}

/* CATEGORY CARDS */
.categories {
    display: grid;
    grid-template-columns: repeat(6, 1fr);
    gap: 16px;
}

.cat-card {
    background: var(--card);
    backdrop-filter: blur(10px);
    border: 1px solid rgba(255,255,255,0.08);
    padding: 18px;
    border-radius: var(--radius);
    text-align: center;
    transition: 0.3s;
    cursor: pointer;
}

.cat-card:hover {
    transform: translateY(-6px);
    background: rgba(255,255,255,0.1);
}

/* PRODUCTS */
.products {
    display: grid;
    grid-template-columns: repeat(4, 1fr);
    gap: 20px;
}

.product {
    background: var(--card);
    border-radius: var(--radius);
    overflow: hidden;
    border: 1px solid rgba(255,255,255,0.08);
    transition: 0.3s;
}

.product:hover {
    transform: translateY(-8px);
    box-shadow: var(--shadow);
}

.product img {
    width: 100%;
    height: 200px;
    object-fit: cover;
}

.product-body {
    padding: 14px;
}

.price {
    font-weight: 700;
    color: var(--accent);
}

/* CART */
.cart-count {
    background: var(--accent);
    color: black;
}

/* DEAL */
.deal {
    display: flex;
    gap: 20px;
    background: rgba(255,255,255,0.05);
    border: 1px solid rgba(255,255,255,0.08);
    border-radius: var(--radius);
    overflow: hidden;
}

.deal img {
    width: 50%;
    object-fit: cover;
}

/* TESTIMONIALS */
.testimonial {
    background: rgba(255,255,255,0.06);
    padding: 18px;
    border-radius: var(--radius);
    border: 1px solid rgba(255,255,255,0.08);
}

/* RESPONSIVE */
@media (max-width: 900px) {
    .products { grid-template-columns: repeat(2, 1fr); }
    .categories { grid-template-columns: repeat(2, 1fr); }
}

@media (max-width: 600px) {
    .hero h1 { font-size: 32px; }
    .products { grid-template-columns: 1fr; }
}
