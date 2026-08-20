<!DOCTYPE html>
<html lang="ar" dir="rtl">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>محلل XM الذكي - AI Trading</title>
<script src="https://cdn.tailwindcss.com"></script>
<link href="https://fonts.googleapis.com/css2?family=Cairo:wght@300;400;600;700;900&family=Orbitron:wght@400;700;900&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
<script>
tailwind.config = {
  theme: {
    extend: {
      fontFamily: {
        cairo: ['Cairo', 'sans-serif'],
        orbitron: ['Orbitron', 'monospace'],
      },
      colors: {
        neon: { green: '#00ff88', blue: '#00d4ff', purple: '#a855f7', pink: '#ff0080', cyan: '#06b6d4' },
        dark: { 900: '#0a0a0f', 800: '#12121a', 700: '#1a1a2e', 600: '#252542' }
      }
    }
  }
}
</script>
<style>
body { font-family: 'Cairo', sans-serif; background: #0a0a0f; }
.glass { background: rgba(26,26,46,0.7); backdrop-filter: blur(20px); border: 1px solid rgba(255,255,255,0.08); }
.glass-card { background: rgba(18,18,26,0.8); backdrop-filter: blur(15px); border: 1px solid rgba(0,212,255,0.1); }
.gradient-text { background: linear-gradient(135deg, #00d4ff, #a855f7, #ff0080); -webkit-background-clip: text; -webkit-text-fill-color: transparent; background-clip: text; }
.neon-border { box-shadow: 0 0 15px rgba(0,212,255,0.2), inset 0 0 15px rgba(0,212,255,0.05); }
.scan-line { position: absolute; width: 100%; height: 2px; background: linear-gradient(90deg, transparent, #00d4ff, transparent); animation: scan 2s linear infinite; pointer-events: none; }
@keyframes scan { 0% { top: 0; } 100% { top: 100%; } }
.confetti { position: fixed; width: 10px; height: 10px; animation: confetti-fall 3s ease-out forwards; z-index: 9999; }
@keyframes confetti-fall { 0% { transform: translateY(-100px) rotate(0deg); opacity: 1; } 100% { transform: translateY(100vh) rotate(720deg); opacity: 0; } }
::-webkit-scrollbar { width: 6px; }
::-webkit-scrollbar-track { background: #0a0a0f; }
::-webkit-scrollbar-thumb { background: #00d4ff; border-radius: 3px; }
</style>
</head>
<body class="bg-dark-900 text-white min-h-screen overflow-x-hidden">

<canvas id="particles" class="fixed inset-0 pointer-events-none z-0"></canvas>

<nav class="fixed top-0 w-full z-50 glass border-b border-white/5">
  <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
    <div class="flex items-center justify-between h-16">
      <div class="flex items-center gap-3">
        <div class="w-10 h-10 rounded-xl bg-gradient-to-br from-neon-blue to-neon-purple flex items-center justify-center">
          <i class="fas fa-brain text-white text-lg"></i>
        </div>
        <span class="font-orbitron font-bold text-xl tracking-wider">XM<span class="text-neon-blue">AI</span></span>
      </div>
      <div class="hidden md:flex items-center gap-6">
        <span class="text-sm text-gray-400"><i class="fas fa-circle text-green-500 text-xs mr-2 animate-pulse"></i>متصل</span>
        <span class="text-sm text-gray-400"><i class="fas fa-microchip text-neon-blue mr-2"></i>Gemini 2.5 Flash</span>
      </div>
    </div>
  </div>
</nav>

<section class="relative pt-28 pb-12 px-4 z-10">
  <div class="max-w-4xl mx-auto text-center">
    <div class="inline-flex items-center gap-2 px-4 py-2 rounded-full glass border border-neon-blue/30 mb-6">
      <span class="w-2 h-2 rounded-full bg-neon-green animate-pulse"></span>
      <span class="text-sm text-neon-blue font-semibold">أقوى محلل ذكاء اصطناعي للتداول</span>
    </div>
    <h1 class="text-4xl md:text-6xl font-bold mb-6 leading-tight">
      <span class="gradient-text">حلل صور XM</span><br>
      <span class="text-white">بذكاء اصطناعي متقدم</span>
    </h1>
    <p class="text-gray-400 text-lg max-w-2xl mx-auto mb-8">
      ارفع لقطة شاشة من منصة XM واحصل على توصية شراء أو بيع فورية باستخدام Google Gemini AI
    </p>
  </div>
</section>

<section class="relative z-10 px-4 pb-12">
  <div class="max-w-6xl mx-auto">
    <div class="grid lg:grid-cols-2 gap-8">

      <div class="glass-card rounded-3xl p-8 neon-border relative overflow-hidden">
        <div class="absolute top-0 left-0 w-full h-1 bg-gradient-to-r from-neon-blue via-neon-purple to-neon-pink"></div>
        <div class="flex items-center gap-3 mb-6">
          <div class="w-12 h-12 rounded-2xl bg-neon-blue/10 flex items-center justify-center">
            <i class="fas fa-cloud-upload-alt text-neon-blue text-xl"></i>
          </div>
          <div>
            <h2 class="text-xl font-bold">رفع الصورة</h2>
            <p class="text-sm text-gray-500">JPEG, PNG, WEBP</p>
          </div>
        </div>

        <!-- API Key Input -->
        <div class="mb-4 p-4 rounded-xl bg-dark-700/50 border border-yellow-500/20">
          <label class="text-sm text-yellow-400 font-semibold mb-2 block"><i class="fas fa-key mr-2"></i>مفتاح Gemini API</label>
          <input type="password" id="apiKey" placeholder="أدخل مفتاح API الخاص بك" class="w-full px-4 py-2 rounded-lg bg-dark-800 border border-white/10 text-white text-sm focus:border-neon-blue focus:outline-none transition-colors">
          <p class="text-xs text-gray-500 mt-2">احصل على مفتاح مجاني من <a href="https://aistudio.google.com/app/apikey" target="_blank" class="text-neon-blue hover:underline">Google AI Studio</a></p>
        </div>

        <div id="dropZone" class="border-2 border-dashed border-white/10 rounded-2xl p-12 text-center cursor-pointer hover:border-neon-blue/50 hover:bg-neon-blue/5 transition-all duration-300 group relative" onclick="document.getElementById('fileInput').click()">
          <input type="file" id="fileInput" class="hidden" accept="image/*" onchange="handleFile(this.files[0])">
          <div class="w-20 h-20 mx-auto mb-4 rounded-2xl bg-gradient-to-br from-neon-blue/20 to-neon-purple/20 flex items-center justify-center group-hover:scale-110 transition-transform">
            <i class="fas fa-image text-3xl text-neon-blue"></i>
          </div>
          <p class="text-lg font-semibold mb-2">اسحب الصورة هنا أو انقر للاختيار</p>
          <p class="text-sm text-gray-500">لقطة شاشة من منصة XM Trading</p>
        </div>

        <div id="previewContainer" class="hidden mt-6 relative rounded-2xl overflow-hidden border border-white/10">
          <img id="previewImage" class="w-full h-64 object-contain bg-dark-800" src="" alt="">
          <div class="scan-line"></div>
          <button onclick="clearImage()" class="absolute top-3 left-3 w-8 h-8 rounded-full bg-red-500/80 flex items-center justify-center hover:bg-red-500 transition-colors">
            <i class="fas fa-times text-white text-sm"></i>
          </button>
        </div>

        <button id="analyzeBtn" onclick="analyzeImage()" disabled class="w-full mt-6 py-4 rounded-xl bg-gradient-to-r from-neon-blue to-neon-purple font-bold text-lg opacity-50 cursor-not-allowed transition-all duration-300 flex items-center justify-center gap-3">
          <i class="fas fa-robot"></i>
          <span>تحليل بالذكاء الاصطناعي</span>
        </button>
      </div>

      <div class="glass-card rounded-3xl p-8 neon-border relative overflow-hidden">
        <div class="absolute top-0 right-0 w-full h-1 bg-gradient-to-l from-neon-green via-neon-cyan to-neon-blue"></div>
        <div class="flex items-center gap-3 mb-6">
          <div class="w-12 h-12 rounded-2xl bg-neon-green/10 flex items-center justify-center">
            <i class="fas fa-chart-line text-neon-green text-xl"></i>
          </div>
          <div>
            <h2 class="text-xl font-bold">نتائج التحليل</h2>
            <p class="text-sm text-gray-500">Google Gemini AI</p>
          </div>
        </div>

        <div id="emptyState" class="flex flex-col items-center justify-center py-16 text-center">
          <div class="w-24 h-24 rounded-full bg-dark-700 flex items-center justify-center mb-4" style="animation: float 3s ease-in-out infinite;">
            <i class="fas fa-brain text-4xl text-gray-600"></i>
          </div>
          <p class="text-gray-500 text-lg">ارفع صورة وادخل مفتاح API لبدء التحليل</p>
          <p class="text-sm text-gray-600 mt-2">سيتم تحليلها بـ Google Gemini 2.5 Flash</p>
        </div>

        <div id="loadingState" class="hidden py-12">
          <div class="flex flex-col items-center">
            <div class="relative w-24 h-24 mb-6">
              <div class="absolute inset-0 rounded-full border-4 border-dark-600"></div>
              <div class="absolute inset-0 rounded-full border-4 border-neon-blue border-t-transparent animate-spin"></div>
              <div class="absolute inset-2 rounded-full border-4 border-neon-purple border-b-transparent animate-spin" style="animation-direction: reverse; animation-duration: 1.5s;"></div>
              <div class="absolute inset-0 flex items-center justify-center">
                <i class="fas fa-brain text-neon-blue text-2xl animate-pulse"></i>
              </div>
            </div>
            <p id="loadingText" class="text-neon-blue font-semibold text-lg animate-pulse">جاري تحليل الرسم البياني...</p>
            <div class="w-64 h-2 bg-dark-700 rounded-full mt-4 overflow-hidden">
              <div id="progressBar" class="h-full bg-gradient-to-r from-neon-blue to-neon-purple rounded-full transition-all duration-300" style="width: 0%"></div>
            </div>
          </div>
        </div>

        <div id="resultsState" class="hidden space-y-4">
          <div id="verdictBanner" class="rounded-2xl p-6 text-center relative overflow-hidden">
            <div class="absolute inset-0 opacity-20"></div>
            <div class="relative z-10">
              <div id="verdictIcon" class="text-5xl mb-3"></div>
              <h3 id="verdictTitle" class="text-2xl font-bold mb-1"></h3>
              <p id="verdictSub" class="text-sm opacity-80"></p>
            </div>
          </div>

          <div class="glass rounded-2xl p-5">
            <div class="flex justify-between items-center mb-3">
              <span class="text-sm font-semibold text-gray-400">نسبة الثقة</span>
              <span id="confidenceValue" class="text-lg font-bold text-neon-blue"></span>
            </div>
            <div class="w-full h-3 bg-dark-700 rounded-full overflow-hidden">
              <div id="confidenceBar" class="h-full rounded-full transition-all duration-1000"></div>
            </div>
          </div>

          <div class="glass rounded-2xl p-5">
            <h4 class="text-sm font-semibold text-gray-400 mb-3">التحليل الفني</h4>
            <div id="analysisText" class="text-sm text-gray-300 leading-relaxed whitespace-pre-line"></div>
          </div>

          <div class="glass rounded-2xl p-5">
            <h4 class="text-sm font-semibold text-gray-400 mb-4">الأهداف السعرية</h4>
            <div class="flex items-center justify-between" id="priceTargets"></div>
          </div>

          <div class="grid grid-cols-2 gap-3 pt-2">
            <button onclick="newAnalysis()" class="py-3 rounded-xl border border-white/10 hover:bg-white/5 transition-colors text-sm font-semibold">
              <i class="fas fa-redo mr-2"></i>تحليل جديد
            </button>
            <button onclick="copyAnalysis()" class="py-3 rounded-xl bg-neon-blue/10 border border-neon-blue/30 text-neon-blue hover:bg-neon-blue/20 transition-colors text-sm font-semibold">
              <i class="fas fa-copy mr-2"></i>نسخ التحليل
            </button>
          </div>
        </div>
      </div>
    </div>
  </div>
</section>

<section class="relative z-10 px-4 pb-16">
  <div class="max-w-6xl mx-auto">
    <h2 class="text-2xl font-bold text-center mb-8 gradient-text">كيف تحصل على مفتاح API مجاني؟</h2>
    <div class="grid md:grid-cols-3 gap-6">
      <div class="glass-card rounded-2xl p-6">
        <div class="w-10 h-10 rounded-xl bg-neon-blue/10 flex items-center justify-center mb-4 text-neon-blue font-bold">1</div>
        <h3 class="font-bold mb-2">ادخل Google AI Studio</h3>
        <p class="text-sm text-gray-500">افتح الرابط <a href="https://aistudio.google.com/app/apikey" target="_blank" class="text-neon-blue hover:underline">aistudio.google.com/app/apikey</a> وسجل دخول بحساب Google</p>
      </div>
      <div class="glass-card rounded-2xl p-6">
        <div class="w-10 h-10 rounded-xl bg-neon-purple/10 flex items-center justify-center mb-4 text-neon-purple font-bold">2</div>
        <h3 class="font-bold mb-2">أنشئ مفتاح API</h3>
        <p class="text-sm text-gray-500">انقر "Create API Key" واختر "Gemini API" — المفتاح مجاني ولا يحتاج بطاقة ائتمان</p>
      </div>
      <div class="glass-card rounded-2xl p-6">
        <div class="w-10 h-10 rounded-xl bg-neon-green/10 flex items-center justify-center mb-4 text-neon-green font-bold">3</div>
        <h3 class="font-bold mb-2">انسخ المفتاح</h3>
        <p class="text-sm text-gray-500">انسخ المفتاح والصقه في الموقع أعلاه. تحصل على 500 طلب يومياً مجاناً</p>
      </div>
    </div>
  </div>
</section>

<footer class="relative z-10 border-t border-white/5 py-8 px-4">
  <div class="max-w-6xl mx-auto text-center">
    <p class="text-gray-600 text-sm">محلل XM الذكي - يستخدم Google Gemini AI. التداول يحمل مخاطر عالية.</p>
  </div>
</footer>

<script>
// Particles
const canvas = document.getElementById('particles');
const ctx = canvas.getContext('2d');
let particles = [];
function resizeCanvas() { canvas.width = window.innerWidth; canvas.height = window.innerHeight; }
resizeCanvas(); window.addEventListener('resize', resizeCanvas);
class Particle {
  constructor() { this.x = Math.random() * canvas.width; this.y = Math.random() * canvas.height; this.size = Math.random() * 2 + 0.5; this.speedX = (Math.random() - 0.5) * 0.5; this.speedY = (Math.random() - 0.5) * 0.5; this.opacity = Math.random() * 0.5 + 0.1; }
  update() { this.x += this.speedX; this.y += this.speedY; if (this.x < 0 || this.x > canvas.width) this.speedX *= -1; if (this.y < 0 || this.y > canvas.height) this.speedY *= -1; }
  draw() { ctx.fillStyle = `rgba(0, 212, 255, ${this.opacity})`; ctx.beginPath(); ctx.arc(this.x, this.y, this.size, 0, Math.PI * 2); ctx.fill(); }
}
for (let i = 0; i < 50; i++) particles.push(new Particle());
function animateParticles() { ctx.clearRect(0, 0, canvas.width, canvas.height); particles.forEach(p => { p.update(); p.draw(); }); requestAnimationFrame(animateParticles); }
animateParticles();

// Drag & Drop
const dropZone = document.getElementById('dropZone');
dropZone.addEventListener('dragover', (e) => { e.preventDefault(); dropZone.classList.add('border-neon-blue', 'bg-neon-blue/5'); });
dropZone.addEventListener('dragleave', () => { dropZone.classList.remove('border-neon-blue', 'bg-neon-blue/5'); });
dropZone.addEventListener('drop', (e) => { e.preventDefault(); dropZone.classList.remove('border-neon-blue', 'bg-neon-blue/5'); const file = e.dataTransfer.files[0]; if (file && file.type.startsWith('image/')) handleFile(file); });

let currentFile = null;
let base64Image = null;

function handleFile(file) {
  currentFile = file;
  const reader = new FileReader();
  reader.onload = (e) => {
    base64Image = e.target.result.split(',')[1];
    document.getElementById('previewImage').src = e.target.result;
    document.getElementById('previewContainer').classList.remove('hidden');
    document.getElementById('dropZone').classList.add('hidden');
    checkReady();
  };
  reader.readAsDataURL(file);
}

function clearImage() {
  currentFile = null; base64Image = null;
  document.getElementById('previewContainer').classList.add('hidden');
  document.getElementById('dropZone').classList.remove('hidden');
  document.getElementById('fileInput').value = '';
  checkReady();
}

document.getElementById('apiKey').addEventListener('input', checkReady);

function checkReady() {
  const hasKey = document.getElementById('apiKey').value.trim().length > 10;
  const hasImage = base64Image !== null;
  const btn = document.getElementById('analyzeBtn');
  if (hasKey && hasImage) {
    btn.disabled = false;
    btn.classList.remove('opacity-50', 'cursor-not-allowed');
    btn.classList.add('hover:scale-[1.02]', 'hover:shadow-lg', 'hover:shadow-neon-blue/20');
  } else {
    btn.disabled = true;
    btn.classList.add('opacity-50', 'cursor-not-allowed');
    btn.classList.remove('hover:scale-[1.02]', 'hover:shadow-lg', 'hover:shadow-neon-blue/20');
  }
}

async function analyzeImage() {
  const apiKey = document.getElementById('apiKey').value.trim();
  if (!apiKey || !base64Image) return;

  document.getElementById('emptyState').classList.add('hidden');
  document.getElementById('resultsState').classList.add('hidden');
  document.getElementById('loadingState').classList.remove('hidden');

  const progressBar = document.getElementById('progressBar');
  progressBar.style.width = '30%';

  try {
    const response = await fetch(`https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash:generateContent?key=${apiKey}`, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({
        contents: [{
          parts: [
            { text: `أنت محلل فني محترف للأسهم. حلل هذه الصورة من منصة XM Trading وقدم:

1. التوصية: هل أنصح بالشراء (BUY) أم البيع (SELL) أم الانتظار (HOLD)؟
2. نسبة الثقة (0-100%)
3. الأهداف السعرية (هدف 1، هدف 2، وقف الخسارة)
4. تحليل فني مفصل بالعربية

أجب بالتنسيق التالي:
VERDICT: [BUY/SELL/HOLD]
CONFIDENCE: [رقم]%
TARGET1: [رقم]
TARGET2: [رقم]
STOPLOSS: [رقم]
ANALYSIS: [التحليل المفصل بالعربية]` },
            { inline_data: { mime_type: currentFile.type, data: base64Image } }
          ]
        }]
      })
    });

    progressBar.style.width = '70%';

    if (!response.ok) {
      const err = await response.json();
      throw new Error(err.error?.message || 'خطأ في الاتصال بـ API');
    }

    const data = await response.json();
    progressBar.style.width = '100%';

    const text = data.candidates?.[0]?.content?.parts?.[0]?.text || '';
    parseAndShowResults(text);

  } catch (error) {
    document.getElementById('loadingState').classList.add('hidden');
    document.getElementById('resultsState').classList.remove('hidden');
    showError(error.message);
  }
}

function parseAndShowResults(text) {
  document.getElementById('loadingState').classList.add('hidden');
  document.getElementById('resultsState').classList.remove('hidden');

  const verdictMatch = text.match(/VERDICT:\s*(BUY|SELL|HOLD)/i);
  const confidenceMatch = text.match(/CONFIDENCE:\s*(\d+)/);
  const target1Match = text.match(/TARGET1:\s*([\d.]+)/);
  const target2Match = text.match(/TARGET2:\s*([\d.]+)/);
  const stopLossMatch = text.match(/STOPLOSS:\s*([\d.]+)/);
  const analysisMatch = text.match(/ANALYSIS:\s*([\s\S]+)/);

  const verdict = verdictMatch ? verdictMatch[1].toUpperCase() : 'HOLD';
  const confidence = confidenceMatch ? parseInt(confidenceMatch[1]) : 75;
  const target1 = target1Match ? target1Match[1] : '---';
  const target2 = target2Match ? target2Match[1] : '---';
  const stopLoss = stopLossMatch ? stopLossMatch[1] : '---';
  const analysis = analysisMatch ? analysisMatch[1].trim() : text;

  const verdictBanner = document.getElementById('verdictBanner');
  const verdictIcon = document.getElementById('verdictIcon');
  const verdictTitle = document.getElementById('verdictTitle');
  const verdictSub = document.getElementById('verdictSub');

  if (verdict === 'BUY') {
    verdictBanner.className = 'rounded-2xl p-6 text-center relative overflow-hidden bg-gradient-to-r from-green-900/50 to-emerald-900/50 border border-green-500/30';
    verdictIcon.innerHTML = '<i class="fas fa-arrow-trend-up text-green-400"></i>';
    verdictTitle.textContent = 'توصية: شراء (BUY)';
    verdictTitle.className = 'text-2xl font-bold mb-1 text-green-400';
    verdictSub.textContent = 'النموذج يتوقع ارتفاع السعر';
    createConfetti('green');
  } else if (verdict === 'SELL') {
    verdictBanner.className = 'rounded-2xl p-6 text-center 