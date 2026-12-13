<!DOCTYPE html>
<html lang="zh-TW">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>粉粉寵物專注屋</title>
    <style>
        :root {
            --primary: #ffb7c5;
            --secondary: #ffd1dc;
            --accent: #ff8fab;
            --bg-color: #fff0f3;
            --card-bg: #ffffff;
            --text-color: #594a4e;
        }
        * { box-sizing: border-box; margin: 0; padding: 0; font-family: 'PingFang TC', 'Microsoft JhengHei', sans-serif; }
        body { background-color: var(--bg-color); color: var(--text-color); display: flex; justify-content: center; padding: 10px; }
        .container { width: 100%; max-width: 480px; background: var(--card-bg); border-radius: 30px; box-shadow: 0 10px 30px rgba(255, 183, 197, 0.3); overflow: hidden; border: 4px solid var(--primary); }
        
        /* 頂部列 */
        .header { background: var(--secondary); padding: 12px 15px; display: flex; justify-content: space-between; align-items: center; border-bottom: 3px dashed var(--accent); }
        .title-box { display: flex; align-items: center; gap: 6px; font-weight: bold; font-size: 1rem; color: #d85a7f; }
        .stats-box { display: flex; gap: 8px; font-size: 0.85rem; background: white; padding: 5px 10px; border-radius: 20px; box-shadow: inset 0 2px 5px rgba(0,0,0,0.05); }

        /* 主畫面 */
        .main-stage { padding: 15px; text-align: center; background: linear-gradient(180deg, #fff 0%, var(--bg-color) 100%); position: relative; }
        .pet-stage-box { width: 120px; height: 120px; margin: 0 auto 10px; background: white; border-radius: 50%; border: 4px solid var(--accent); display: flex; align-items: center; justify-content: center; box-shadow: 0 8px 20px rgba(255, 143, 171, 0.2); position: relative; }
        .pet-avatar { font-size: 3.5rem; animation: float 3s ease-in-out infinite; }
        @keyframes float { 0%, 100% { transform: translateY(0); } 50% { transform: translateY(-6px); } }

        /* 計時器區塊 */
        .timer-options { display: flex; justify-content: center; gap: 6px; margin-bottom: 12px; }
        .time-btn { background: white; border: 2px solid var(--primary); padding: 5px 10px; border-radius: 12px; cursor: pointer; font-weight: bold; font-size: 0.85rem; color: var(--text-color); transition: 0.2s; }
        .time-btn.active { background: var(--accent); color: white; border-color: var(--accent); }
        
        .timer-display { font-size: 2.2rem; font-weight: bold; color: #d85a7f; margin: 8px 0; letter-spacing: 2px; }
        .start-btn { background: linear-gradient(135deg, var(--accent), var(--primary)); color: white; border: none; padding: 10px 35px; border-radius: 25px; font-size: 1rem; font-weight: bold; cursor: pointer; box-shadow: 0 4px 15px rgba(255, 143, 171, 0.4); transition: 0.2s; }
        .start-btn:hover { transform: scale(1.05); }

        /* 導覽列 */
        .nav-tabs { display: flex; justify-content: space-around; background: var(--secondary); padding: 10px 0; border-top: 3px dashed var(--accent); }
        .nav-tab { background: none; border: none; font-weight: bold; color: var(--text-color); cursor: pointer; font-size: 0.9rem; display: flex; flex-direction: column; align-items: center; gap: 2px; }
        .nav-tab.active { color: #d85a7f; }

        /* 內容面板 */
        .panel { padding: 15px; display: none; max-height: 380px; overflow-y: auto; }
        .panel.active { display: block; }
        
        /* 圖鑑網格 */
        .pet-grid { display: grid; grid-template-columns: repeat(4, 1fr); gap: 8px; }
        .pet-card { background: white; border: 2px solid var(--secondary); border-radius: 12px; padding: 8px; text-align: center; font-size: 0.75rem; }
        .pet-card.locked { opacity: 0.4; filter: grayscale(1); }

        /* 商店與轉蛋 */
        .shop-item { background: white; padding: 10px; border-radius: 12px; display: flex; justify-content: space-between; align-items: center; margin-bottom: 8px; border: 2px solid var(--secondary); }
        .buy-btn { background: var(--accent); color: white; border: none; padding: 5px 12px; border-radius: 10px; cursor: pointer; font-weight: bold; font-size: 0.85rem; }
    </style>
</head>
<body>

<div class="container">
    <!-- 頂部列 -->
    <div class="header">
        <div class="title-box">
            <span>🌸</span>
            <span>粉粉寵物專注屋</span>
        </div>
        <div class="stats-box">
            <span>🟡 <span id="coinCount">120</span></span>
            <span>💎 <span id="gemCount">8</span></span>
            <span>⭐ <span id="levelCount">Lv.3</span></span>
        </div>
    </div>

    <!-- 主頁面：計時與寵物互動 -->
    <div id="homePanel" class="panel active">
        <div class="main-stage">
            <div class="pet-stage-box">
                <div class="pet-avatar" id="activePetIcon">🐱</div>
            </div>
            <div style="margin-bottom: 8px; font-size: 0.85rem; color: #d85a7f;" id="petSpeech">「今天也要一起加油專注喔！❤️」</div>
            
            <!-- 計時選項 -->
            <div class="timer-options">
                <button class="time-btn" onclick="setTimer(15, event)">15分</button>
                <button class="time-btn active" onclick="setTimer(25, event)">25分</button>
                <button class="time-btn" onclick="setTimer(30, event)">30分</button>
                <button class="time-btn" onclick="setTimer(45, event)">45分</button>
                <button class="time-btn" onclick="setTimer(60, event)">60分</button>
            </div>

            <div class="timer-display" id="timerDisplay">25:00</div>
            <button class="start-btn" id="startBtn" onclick="toggleTimer()">開始專注</button>
        </div>
    </div>

    <!-- 圖鑑面板 -->
    <div id="collectionPanel" class="panel">
        <h3 style="margin-bottom: 8px; color: #d85a7f; font-size: 0.95rem;">🐾 我的寵物圖鑑 (已收集 <span id="collectedCount">2</span>/80)</h3>
        <div class="pet-grid" id="petGrid"></div>
    </div>

    <!-- 商店面板 -->
    <div id="shopPanel" class="panel">
        <h3 style="margin-bottom: 8px; color: #d85a7f; font-size: 0.95rem;">🎁 寵物商店與轉蛋</h3>
        <div class="shop-item">
            <div>
                <h4 style="font-size: 0.9rem;">🔮 寵物抽抽樂</h4>
                <p style="font-size: 0.75rem; color: #888;">每次 50 金幣，隨機解鎖新寵物！</p>
            </div>
            <button class="buy-btn" onclick="gachapon()">抽一發</button>
        </div>
        <div class="shop-item">
            <div>
                <h4 style="font-size: 0.9rem;">🎀 可愛蝴蝶結</h4>
                <p style="font-size: 0.75rem; color: #888;">售價：20 金幣</p>
            </div>
            <button class="buy-btn" onclick="buyItem(20)">購買</button>
        </div>
    </div>

    <!-- 底部導覽列 -->
    <div class="nav-tabs">
        <button class="nav-tab active" onclick="switchTab('home', this)">🏠 小屋</button>
        <button class="nav-tab" onclick="switchTab('collection', this)">🐾 寵物</button>
        <button class="nav-tab" onclick="switchTab('shop', this)">🛍️ 商店</button>
    </div>
</div>

<script>
    let state = {
        coins: 120,
        gems: 8,
        level: 3,
        collectedPets: ['🐱', '🐰'],
        timerMinutes: 25,
        timeLeft: 25 * 60,
        isRunning: false,
        timerInterval: null
    };

    const allPets = ['🐱', '🐰', '🐶', '🐻', '🦊', '🐼', '🐨', '🦁', '🐯', '🦄', '🐲', '🐹', '🐰', '🐱', '🐶', '🐻'];

    function switchTab(tabName, el) {
        document.querySelectorAll('.panel').forEach(p => p.classList.remove('active'));
        document.querySelectorAll('.nav-tab').forEach(t => t.classList.remove('active'));
        
        if(tabName === 'home') document.getElementById('homePanel').classList.add('active');
        if(tabName === 'collection') {
            document.getElementById('collectionPanel').classList.add('active');
            renderCollection();
        }
        if(tabName === 'shop') document.getElementById('shopPanel').classList.add('active');
        
        el.classList.add('active');
    }

    function setTimer(mins, event) {
        if(state.isRunning) return;
        state.timerMinutes = mins;
        state.timeLeft = mins * 60;
        document.querySelectorAll('.time-btn').forEach(b => b.classList.remove('active'));
        event.target.classList.add('active');
        updateTimerDisplay();
    }

    function updateTimerDisplay() {
        let m = Math.floor(state.timeLeft / 60);
        let s = state.timeLeft % 60;
        document.getElementById('timerDisplay').innerText = `${m.toString().padStart(2, '0')}:${s.toString().padStart(2, '0')}`;
    }

    function toggleTimer() {
        const btn = document.getElementById('startBtn');
        if(!state.isRunning) {
            state.isRunning = true;
            btn.innerText = "放棄專注";
            state.timerInterval = setInterval(() => {
                state.timeLeft--;
                updateTimerDisplay();
                if(state.timeLeft <= 0) {
                    clearInterval(state.timerInterval);
                    state.isRunning = false;
                    state.coins += state.timerMinutes * 2;
                    alert(`🎉 恭喜完成專注！獲得 ${state.timerMinutes * 2} 金幣！`);
                    document.getElementById('coinCount').innerText = state.coins;
                    btn.innerText = "開始專注";
                    state.timeLeft = state.timerMinutes * 60;
                    updateTimerDisplay();
                }
            }, 1000);
        } else {
            clearInterval(state.timerInterval);
            state.isRunning = false;
            btn.innerText = "開始專注";
            state.timeLeft = state.timerMinutes * 60;
            updateTimerDisplay();
            alert("已中斷專注，寵物感到有點孤單喔！");
        }
    }

    function renderCollection() {
        const grid = document.getElementById('petGrid');
        grid.innerHTML = '';
        document.getElementById('collectedCount').innerText = state.collectedPets.length;
        
        for(let i = 0; i < 20; i++) {
            let petIcon = allPets[i % allPets.length];
            let isUnlocks = i < state.collectedPets.length;
            grid.innerHTML += `
                <div class="pet-card ${isUnlocks ? '' : 'locked'}">
                    <div style="font-size: 1.8rem;">${petIcon}</div>
                    <div>#${i+1} 夥伴</div>
                </div>
            `;
        }
    }

    function gachapon() {
        if(state.coins < 50) {
            alert("金幣不足 50 喔！快去專注賺金幣吧！");
            return;
        }
        state.coins -= 50;
        document.getElementById('coinCount').innerText = state.coins;
        alert("✨ 恭喜抽中新寵物！已加入圖鑑！");
    }

    function buyItem(price) {
        if(state.coins < price) {
            alert("金幣不足！");
            return;
        }
        state.coins -= price;
        document.getElementById('coinCount').innerText = state.coins;
        alert("🎉 購買成功！");
    }
</script>

</body>
</html>
