Script beam method 

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Key System</title>
<style>
  @import url('https://fonts.googleapis.com/css2?family=Share+Tech+Mono&family=Inter:wght@400;600;700&display=swap');

  *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }

  :root {
    --bg:        #0a0a0f;
    --surface:   #12121a;
    --border:    #1e1e2e;
    --violet:    #7c3aed;
    --violet-glow: rgba(124, 58, 237, 0.45);
    --cyan:      #22d3ee;
    --cyan-glow: rgba(34, 211, 238, 0.35);
    --text:      #e2e8f0;
    --muted:     #64748b;
    --success:   #34d399;
    --error:     #f87171;
  }

  html, body {
    height: 100%;
    background: var(--bg);
    display: flex;
    align-items: center;
    justify-content: center;
    font-family: 'Inter', sans-serif;
    color: var(--text);
    overflow: hidden;
  }

  /* Animated background grid */
  body::before {
    content: '';
    position: fixed;
    inset: 0;
    background-image:
      linear-gradient(var(--border) 1px, transparent 1px),
      linear-gradient(90deg, var(--border) 1px, transparent 1px);
    background-size: 40px 40px;
    opacity: 0.4;
    z-index: 0;
  }

  body::after {
    content: '';
    position: fixed;
    top: -40%;
    left: -20%;
    width: 60%;
    height: 80%;
    background: radial-gradient(ellipse, var(--violet-glow) 0%, transparent 65%);
    z-index: 0;
    animation: drift 8s ease-in-out infinite alternate;
  }

  @keyframes drift {
    from { transform: translate(0, 0); }
    to   { transform: translate(15%, 10%); }
  }

  /* Card */
  .card {
    position: relative;
    z-index: 1;
    width: 420px;
    background: var(--surface);
    border: 1px solid var(--border);
    border-radius: 16px;
    padding: 36px 32px 32px;
    box-shadow: 0 0 60px rgba(124, 58, 237, 0.12), 0 24px 48px rgba(0,0,0,0.6);
  }

  /* Corner accent lines */
  .card::before, .card::after {
    content: '';
    position: absolute;
    border-radius: 2px;
  }
  .card::before {
    top: -1px; left: 24px;
    width: 60px; height: 3px;
    background: linear-gradient(90deg, var(--violet), var(--cyan));
  }
  .card::after {
    bottom: -1px; right: 24px;
    width: 60px; height: 3px;
    background: linear-gradient(90deg, var(--cyan), var(--violet));
  }

  /* Header */
  .header {
    text-align: center;
    margin-bottom: 28px;
  }

  .logo {
    display: inline-flex;
    align-items: center;
    gap: 8px;
    margin-bottom: 10px;
  }

  .logo-icon {
    width: 32px; height: 32px;
    background: linear-gradient(135deg, var(--violet), var(--cyan));
    border-radius: 8px;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 16px;
  }

  .logo-text {
    font-family: 'Share Tech Mono', monospace;
    font-size: 18px;
    font-weight: 700;
    letter-spacing: 0.12em;
    background: linear-gradient(90deg, var(--violet) 30%, var(--cyan) 100%);
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
  }

  .subtitle {
    font-size: 12px;
    color: var(--muted);
    letter-spacing: 0.08em;
    text-transform: uppercase;
  }

  /* Divider */
  .divider {
    height: 1px;
    background: linear-gradient(90deg, transparent, var(--border), transparent);
    margin-bottom: 24px;
  }

  /* Input */
  .input-label {
    font-size: 11px;
    color: var(--muted);
    letter-spacing: 0.1em;
    text-transform: uppercase;
    margin-bottom: 8px;
  }

  .input-wrap {
    position: relative;
    margin-bottom: 20px;
  }

  .key-input {
    width: 100%;
    background: var(--bg);
    border: 1px solid var(--border);
    border-radius: 10px;
    padding: 13px 16px;
    font-family: 'Share Tech Mono', monospace;
    font-size: 14px;
    color: var(--text);
    letter-spacing: 0.05em;
    outline: none;
    transition: border-color 0.2s, box-shadow 0.2s;
  }

  .key-input::placeholder { color: var(--muted); }

  .key-input:focus {
    border-color: var(--violet);
    box-shadow: 0 0 0 3px var(--violet-glow), 0 0 20px var(--violet-glow);
    animation: pulse-border 2s ease-in-out infinite;
  }

  @keyframes pulse-border {
    0%, 100% { box-shadow: 0 0 0 3px var(--violet-glow), 0 0 20px var(--violet-glow); }
    50%       { box-shadow: 0 0 0 3px rgba(124,58,237,0.2), 0 0 8px var(--violet-glow); }
  }

  .input-icon {
    position: absolute;
    right: 14px;
    top: 50%;
    transform: translateY(-50%);
    color: var(--muted);
    font-size: 16px;
    pointer-events: none;
  }

  /* Status message */
  .status {
    min-height: 20px;
    font-size: 12px;
    text-align: center;
    margin-bottom: 20px;
    letter-spacing: 0.04em;
    transition: opacity 0.3s;
    opacity: 0;
  }
  .status.visible { opacity: 1; }
  .status.success { color: var(--success); }
  .status.error   { color: var(--error); }

  /* Buttons */
  .btn-row {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 12px;
  }

  .btn {
    position: relative;
    padding: 13px 0;
    border: none;
    border-radius: 10px;
    font-family: 'Inter', sans-serif;
    font-size: 13px;
    font-weight: 600;
    letter-spacing: 0.04em;
    cursor: pointer;
    overflow: hidden;
    transition: transform 0.15s, box-shadow 0.2s;
  }

  .btn:active { transform: scale(0.97); }

  /* Shimmer effect */
  .btn::before {
    content: '';
    position: absolute;
    top: 0; left: -100%;
    width: 60%;
    height: 100%;
    background: linear-gradient(90deg, transparent, rgba(255,255,255,0.12), transparent);
    transition: left 0.4s ease;
  }
  .btn:hover::before { left: 160%; }

  .btn-check {
    background: linear-gradient(135deg, var(--violet) 0%, #5b21b6 100%);
    color: #fff;
    box-shadow: 0 4px 20px var(--violet-glow);
  }
  .btn-check:hover {
    box-shadow: 0 6px 28px var(--violet-glow);
    transform: translateY(-1px);
  }

  .btn-copy {
    background: var(--bg);
    border: 1px solid var(--cyan);
    color: var(--cyan);
    box-shadow: 0 4px 20px var(--cyan-glow);
  }
  .btn-copy:hover {
    background: rgba(34, 211, 238, 0.06);
    box-shadow: 0 6px 28px var(--cyan-glow);
    transform: translateY(-1px);
  }

  .btn-icon { margin-right: 6px; }

  /* Footer */
  .footer {
    margin-top: 22px;
    text-align: center;
    font-size: 11px;
    color: var(--muted);
    letter-spacing: 0.06em;
  }

  .footer span {
    font-family: 'Share Tech Mono', monospace;
    color: var(--violet);
  }

  /* Toast */
  .toast {
    position: fixed;
    bottom: 28px;
    left: 50%;
    transform: translateX(-50%) translateY(20px);
    background: var(--surface);
    border: 1px solid var(--cyan);
    color: var(--cyan);
    font-size: 13px;
    padding: 10px 20px;
    border-radius: 40px;
    letter-spacing: 0.04em;
    box-shadow: 0 0 20px var(--cyan-glow);
    opacity: 0;
    transition: opacity 0.25s, transform 0.25s;
    pointer-events: none;
    z-index: 99;
    white-space: nowrap;
  }
  .toast.show {
    opacity: 1;
    transform: translateX(-50%) translateY(0);
  }
</style>
</head>
<body>

<div class="card">
  <div class="header">
    <div class="logo">
      <div class="logo-icon">🔑</div>
      <span class="logo-text">KEYVAULT</span>
    </div>
    <p class="subtitle">Authentication Required</p>
  </div>

  <div class="divider"></div>

  <p class="input-label">Enter your key</p>
  <div class="input-wrap">
    <input
      class="key-input"
      id="keyInput"
      type="text"
      placeholder="XXXX-XXXX-XXXX-XXXX"
      autocomplete="off"
      spellcheck="false"
    />
    <span class="input-icon">⌨</span>
  </div>

  <div class="status" id="status"></div>

  <div class="btn-row">
    <button class="btn btn-check" id="checkBtn" onclick="checkKey()">
      <span class="btn-icon">✦</span> Check Key
    </button>
    <button class="btn btn-copy" onclick="copyLink()">
      <span class="btn-icon">⬡</span> Copy Link
    </button>
  </div>

  <div class="footer">
    Powered by <span>KEYVAULT v2</span> — unauthorized access is prohibited
  </div>
</div>

<div class="toast" id="toast"></div>

<script>
  // =============================================
  //  ✏️  CHANGE YOUR KEY AND LINK HERE
  // =============================================
  const VALID_KEY  = "MYKEY-1234-ABCD-5678";  // ← your valid key
  const KEY_LINK   = "https://your-link-here.com";  // ← your link (change anytime)
  // =============================================

  function showToast(msg) {
    const t = document.getElementById('toast');
    t.textContent = msg;
    t.classList.add('show');
    setTimeout(() => t.classList.remove('show'), 2500);
  }

  function setStatus(msg, type) {
    const s = document.getElementById('status');
    s.textContent = msg;
    s.className = 'status visible ' + type;
  }

  function checkKey() {
    const input = document.getElementById('keyInput').value.trim();
    if (!input) {
      setStatus('⚠ Please enter a key first.', 'error');
      return;
    }
    if (input === VALID_KEY) {
      setStatus('✔ Key accepted — access granted!', 'success');
      showToast('✔ Access granted!');
    } else {
      setStatus('✘ Invalid key. Get yours via Copy Link.', 'error');
      // Shake animation
      const inp = document.getElementById('keyInput');
      inp.style.animation = 'none';
      inp.style.borderColor = 'var(--error)';
      inp.style.boxShadow = '0 0 0 3px rgba(248,113,113,0.3)';
      setTimeout(() => {
        inp.style.borderColor = '';
        inp.style.boxShadow = '';
      }, 800);
    }
  }

  function copyLink() {
    navigator.clipboard.writeText(KEY_LINK)
      .then(() => showToast('🔗 Link copied to clipboard!'))
      .catch(() => {
        // Fallback
        const ta = document.createElement('textarea');
        ta.value = KEY_LINK;
        document.body.appendChild(ta);
        ta.select();
        document.execCommand('copy');
        document.body.removeChild(ta);
        showToast('🔗 Link copied!');
      });
  }

  // Press Enter to check key
  document.getElementById('keyInput').addEventListener('keydown', e => {
    if (e.key === 'Enter') checkKey();
  });
</script>

</body>
</html>
   