<!DOCTYPE html>
<html lang="zh-TW">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>粉粉寵物專注屋</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <script>
        tailwind.config = {
            theme: {
                extend: {
                    colors: {
                        themeBg: 'var(--bg-color)',
                        themeCard: 'var(--card-bg)',
                        themePrimary: 'var(--primary-color)',
                        themeSecondary: 'var(--secondary-color)',
                        themeAccent: 'var(--accent-color)'
                    }
                }
            }
        }
    </script>
    <style>
        :root {
            --bg-color: #fff0f3;
            --card-bg: #ffffff;
            --primary-color: #ffb7c5;
            --secondary-color: #ffe5ec;
            --accent-color: #ff6f91;
        }
        .theme-pink {
            --bg-color: #fff0f3;
            --card-bg: #ffffff;
            --primary-color: #ffb7c5;
            --secondary-color: #ffe5ec;
            --accent-color: #ff6f91;
        }
        .theme-purple {
            --bg-color: #f3f0ff;
            --card-bg: #ffffff;
            --primary-color: #e2d1f9;
            --secondary-color: #f0e6ff;
            --accent-color: #9b5de5;
        }
        .theme-mint {
            --bg-color: #f0fff4;
            --card-bg: #ffffff;
            --primary-color: #d8f3dc;
            --secondary-color: #e8f8ed;
            --accent-color: #52b788;
        }
        .theme-cream {
            --bg-color: #fdfcdc;
            --card-bg: #ffffff;
            --primary-color: #fefae0;
            --secondary-color: #faedcd;
            --accent-color: #dda15e;
        }
    </style>
</head>
<body id="bodyRoot" class="theme-pink bg-themeBg text-gray-700 font-sans min-h-screen flex flex-col items-center p-4 transition-colors duration-300">

    <!-- 主題色彩切換器 -->
    <div class="w-full max-w-md flex justify-end space-x-2 mb-2">
        <span class="text-xs font-bold self-center text-gray-500">背景主題:</span>
        <button onclick="setTheme('theme-pink')" class="w-5 h-5 rounded-full bg-[#ffb7c5] border border-white shadow"></button>
        <button onclick="setTheme('theme-purple')" class="w-5 h-5 rounded-full bg-[#e2d1f9] border border-white shadow"></button>
        <button onclick="setTheme('theme-mint')" class="w-5 h-5 rounded-full bg-[#d8f3dc] border border-white shadow"></button>
        <button onclick="setTheme('theme-cream')" class="w-5 h-5 rounded-full bg-[#fefae0] border border-white shadow"></button>
    </div>

    <!-- 頂部狀態列 -->
    <header class="w-full max-w-md bg-themeCard rounded-2xl p-4 shadow-md flex justify-between items-center mb-4 border border-themePrimary">
        <div class="flex items-center space-x-2">
            <div class="w-8 h-8 bg-themePrimary rounded-full flex items-center justify-center font-bold text-white shadow-sm">屋</div>
            <span class="font-bold text-lg text-themeAccent">粉粉寵物專注屋</span>
        </div>
        <div class="flex space-x-2 text-xs font-semibold">
            <div class="bg-themeSecondary px-2.5 py-1 rounded-full flex items-center space-x-1">
                <span>金幣:</span>
                <span id="coinCount" class="text-amber-600 font-bold">120</span>
            </div>
            <div class="bg-themeSecondary px-2.5 py-1 rounded-full flex items-center space-x-1">
                <span>寶石:</span>
                <span id="gemCount" class="text-indigo-500 font-bold">8</span>
            </div>
            <div class="bg-themeSecondary px-2.5 py-1 rounded-full flex items-center">
                <span id="levelText" class="text-themeAccent font-bold">Lv.3</span>
            </div>
        </div>
    </header>

    <!-- 快捷按鈕區 (每日簽到與專注獎勵) -->
    <div class="w-full max-w-md flex justify-between space-x-2 mb-4">
        <button onclick="dailySignIn()" class="flex-1 bg-themeCard py-2.5 rounded-xl shadow-sm text-xs font-bold text-themeAccent border border-themePrimary hover:bg-themeSecondary transition text-center">每日簽到</button>
        <button onclick="openModal('rewardsModal')" class="flex-1 bg-themeCard py-2.5 rounded-xl shadow-sm text-xs font-bold text-themeAccent border border-themePrimary hover:bg-themeSecondary transition text-center">專注獎勵</button>
    </div>

    <!-- 主要內容區 -->
    <main class="w-full max-w-md flex flex-col space-y-4">
        
        <!-- 計時器與主畫面卡片 -->
        <div class="bg-themeCard rounded-3xl p-6 shadow-md text-center relative overflow-hidden border border-themePrimary">
            <h2 class="text-xs font-semibold text-gray-400 mb-2">選擇你想專注的時間</h2>
            <div class="flex justify-center space-x-1.5 mb-6">
                <button onclick="selectTime(15, this)" class="time-btn px-2.5 py-1 rounded-full border border-themePrimary text-xs font-bold text-gray-600 hover:bg-themePrimary hover:text-white transition">15分</button>
                <button onclick="selectTime(25, this)" class="time-btn px-2.5 py-1 rounded-full bg-themePrimary text-xs font-bold text-white shadow-sm transition">25分</button>
                <button onclick="selectTime(30, this)" class="time-btn px-2.5 py-1 rounded-full border border-themePrimary text-xs font-bold text-gray-600 hover:bg-themePrimary hover:text-white transition">30分</button>
                <button onclick="selectTime(45, this)" class="time-btn px-2.5 py-1 rounded-full border border-themePrimary text-xs font-bold text-gray-600 hover:bg-themePrimary hover:text-white transition">45分</button>
                <button onclick="selectTime(60, this)" class="time-btn px-2.5 py-1 rounded-full border border-themePrimary text-xs font-bold text-gray-600 hover:bg-themePrimary hover:text-white transition">60分</button>
            </div>

            <div id="timerDisplay" class="text-5xl font-black text-themeAccent mb-4 tracking-wider">25:00</div>
            
            <div class="w-32 h-32 bg-themeSecondary rounded-full mx-auto flex flex-col items-center justify-center mb-6 shadow-inner border-4 border-themePrimary">
                <div class="text-xs font-bold text-themeAccent mb-1">陪伴中</div>
                <div id="petStatusText" class="text-xs text-gray-500">安靜閱讀中</div>
            </div>

            <button onclick="toggleTimer()" id="startBtn" class="w-full py-3 bg-themeAccent text-white font-bold rounded-2xl shadow-md hover:opacity-90 transition">開始專注</button>
        </div>

        <!-- 導覽標籤頁切換列 -->
        <div class="bg-themeCard rounded-2xl p-2 shadow-sm flex justify-around text-xs font-bold text-gray-500 border border-themePrimary">
            <button onclick="switchTab('room')" id="tabBtn-room" class="px-3 py-2 text-themeAccent border-b-2 border-themeAccent transition">小屋</button>
            <button onclick="switchTab('pets')" id="tabBtn-pets" class="px-3 py-2 hover:text-themeAccent transition">寵物圖鑑</button>
            <button onclick="switchTab('shop')" id="tabBtn-shop" class="px-3 py-2 hover:text-themeAccent transition">商店抽獎</button>
            <button onclick="switchTab('decor')" id="tabBtn-decor" class="px-3 py-2 hover:text-themeAccent transition">裝飾</button>
        </div>

        <!-- 區塊內容：小屋 / 主畫面 -->
        <div id="section-room" class="tab-content bg-themeCard rounded-3xl p-6 shadow-md border border-themePrimary">
            <h3 class="font-bold text-sm mb-3 text-gray-600">寵物狀態與數值</h3>
            <div class="space-y-3 text-xs">
                <div>
                    <div class="flex justify-between mb-1 font-semibold text-gray-500"><span>快樂值</span><span>85 / 100</span></div>
                    <div class="w-full bg-gray-100 h-2.5 rounded-full overflow-hidden"><div class="bg-themeAccent h-full w-[85%] rounded-full"></div></div>
                </div>
                <div>
                    <div class="flex justify-between mb-1 font-semibold text-gray-500"><span>飽足值</span><span>70 / 100</span></div>
                    <div class="w-full bg-gray-100 h-2.5 rounded-full overflow-hidden"><div class="bg-amber-400 h-full w-[70%] rounded-full"></div></div>
                </div>
                <div>
                    <div class="flex justify-between mb-1 font-semibold text-gray-500"><span>睡眠值</span><span>90 / 100</span></div>
                    <div class="w-full bg-gray-100 h-2.5 rounded-full overflow-hidden"><div class="bg-indigo-400 h-full w-[90%] rounded-full"></div></div>
                </div>
            </div>
        </div>

        <!-- 區塊內容：寵物圖鑑 (80+ 隻概念) -->
        <div id="section-pets" class="tab-content bg-themeCard rounded-3xl p-6 shadow-md border border-themePrimary hidden">
            <div class="flex justify-between items-center mb-3">
                <h3 class="font-bold text-sm text-gray-600">我的寵物圖鑑</h3>
                <span class="text-xs font-semibold text-themeAccent">已收集 2 / 80 種</span>
            </div>
            <div class="grid grid-cols-4 gap-2.5 text-center">
                <div class="bg-themeSecondary p-3 rounded-2xl border border-themePrimary"><div class="text-xs font-bold text-gray-700">白貓</div><div class="text-[10px] text-themeAccent mt-1">已解鎖</div></div>
                <div class="bg-themeSecondary p-3 rounded-2xl border border-themePrimary"><div class="text-xs font-bold text-gray-700">柴犬</div><div class="text-[10px] text-themeAccent mt-1">已解鎖</div></div>
                <div class="bg-gray-100 p-3 rounded-2xl border border-gray-200"><div class="text-xs font-bold text-gray-400">?</div><div class="text-[10px] text-gray-400 mt-1">未解鎖</div></div>
                <div class="bg-gray-100 p-3 rounded-2xl border border-gray-200"><div class="text-xs font-bold text-gray-400">?</div><div class="text-[10px] text-gray-400 mt-1">未解鎖</div></div>
            </div>
        </div>

        <!-- 區塊內容：商店與抽獎 -->
        <div id="section-shop" class="tab-content bg-themeCard rounded-3xl p-6 shadow-md border border-themePrimary hidden">
            <h3 class="font-bold text-sm mb-2 text-gray-600">寵物抽抽樂</h3>
            <p class="text-xs text-gray-400 mb-3">每次消耗 50 金幣，隨機解鎖新夥伴！</p>
            <button onclick="gachaDraw()" class="w-full py-2.5 bg-indigo-400 text-white font-bold rounded-xl shadow-sm hover:opacity-90 transition mb-5 text-xs">試試手氣抽寵物 (50金幣)</button>
            
            <h3 class="font-bold text-sm mb-3 text-gray-600">家具道具商店</h3>
            <div class="space-y-2">
                <div class="flex justify-between items-center bg-themeSecondary p-3 rounded-xl border border-themePrimary">
                    <span class="text-xs font-bold text-gray-700">蝴蝶結裝飾 (20金幣)</span>
                    <button onclick="buyItem(20)" class="px-3 py-1 bg-themeAccent text-white text-xs font-bold rounded-lg shadow-sm">購買</button>
                </div>
                <div class="flex justify-between items-center bg-themeSecondary p-3 rounded-xl border border-themePrimary">
                    <span class="text-xs font-bold text-gray-700">粉紅小床 (30金幣)</span>
                    <button onclick="buyItem(30)" class="px-3 py-1 bg-themeAccent text-white text-xs font-bold rounded-lg shadow-sm">購買</button>
                </div>
            </div>
        </div>

        <!-- 區塊內容：裝飾小屋 -->
        <div id="section-decor" class="tab-content bg-themeCard rounded-3xl p-6 shadow-md border border-themePrimary hidden">
            <h3 class="font-bold text-sm mb-3 text-gray-600">打造專屬小房間</h3>
            <div class="w-full h-36 bg-themeSecondary rounded-2xl flex items-center justify-center border-2 border-dashed border-themePrimary mb-3">
                <span class="text-xs font-bold text-gray-500">已購買的家具將展示在此處</span>
            </div>
            <button onclick="alert('佈置已成功儲存！')" class="w-full py-2.5 bg-themeAccent text-white font-bold rounded-xl text-xs shadow-sm">保存佈置</button>
        </div>

    </main>

    <!-- 專注獎勵彈跳視窗 -->
    <div id="rewardsModal" class="fixed inset-0 bg-black/40 hidden flex items-center justify-center p-4">
        <div class="bg-themeCard w-full max-w-sm rounded-3xl p-6 shadow-xl border border-themePrimary">
            <h3 class="font-bold text-md mb-3 text-themeAccent">專注里程碑獎勵</h3>
            <div class="space-y-2 mb-4 text-xs">
                <div class="flex justify-between items-center bg-themeSecondary p-3 rounded-xl">
                    <span>累計專注 1 小時</span>
                    <span class="text-themeAccent font-bold">已領取</span>
                </div>
                <div class="flex justify-between items-center bg-themeSecondary p-3 rounded-xl">
                    <span>累計專注 5 小時</span>
                    <button onclick="alert('成功領取寶石獎勵 +5')" class="px-2.5 py-1 bg-themeAccent text-white rounded-lg font-bold">領取</button>
                </div>
            </div>
            <button onclick="closeModal('rewardsModal')" class="w-full py-2 bg-gray-200 text-gray-600 font-bold rounded-xl text-xs">關閉視窗</button>
        </div>
    </div>

    <!-- JavaScript 互動邏輯 -->
    <script>
        let timer = null;
        let timeLeft = 25 * 60;
        let isRunning = false;
        let coins = 120;

        function setTheme(themeName) {
            document.getElementById('bodyRoot').className = themeName + ' bg-themeBg text-gray-700 font-sans min-h-screen flex flex-col items-center p-4 transition-colors duration-300';
        }

        function selectTime(minutes, btnElement) {
            if (isRunning) return;
            timeLeft = minutes * 60;
            updateDisplay();
            
            document.querySelectorAll('.time-btn').forEach(btn => {
                btn.className = "time-btn px-2.5 py-1 rounded-full border border-themePrimary text-xs font-bold text-gray-600 hover:bg-themePrimary hover:text-white transition";
            });
            btnElement.className = "time-btn px-2.5 py-1 rounded-full bg-themePrimary text-xs font-bold text-white shadow-sm transition";
        }

        function updateDisplay() {
            let m = Math.floor(timeLeft / 60);
            let s = timeLeft % 60;
            document.getElementById('timerDisplay').innerText = 
                String(m).padStart(2, '0') + ':' + String(s).padStart(2, '0');
        }

        function toggleTimer() {
            const btn = document.getElementById('startBtn');
            const statusText = document.getElementById('petStatusText');
            
            if (!isRunning) {
                isRunning = true;
                btn.innerText = '放棄專注';
                btn.className = 'w-full py-3 bg-gray-400 text-white font-bold rounded-2xl shadow-md transition';
                statusText.innerText = '正在認真陪伴中...';
                
                timer = setInterval(() => {
                    if (timeLeft > 0) {
                        timeLeft--;
                        updateDisplay();
                    } else {
                        clearInterval(timer);
                        isRunning = false;
                        coins += 20;
                        document.getElementById('coinCount').innerText = coins;
                        alert('恭喜完成專注！獲得金幣 +20，寵物很開心！');
                        btn.innerText = '開始專注';
                        btn.className = 'w-full py-3 bg-themeAccent text-white font-bold rounded-2xl shadow-md hover:opacity-90 transition';
                        statusText.innerText = '安靜閱讀中';
                    }
                }, 1000);
            } else {
                clearInterval(timer);
                isRunning = false;
                timeLeft = 25 * 60;
                updateDisplay();
                btn.innerText = '開始專注';
                btn.className = 'w-full py-3 bg-themeAccent text-white font-bold rounded-2xl shadow-md hover:opacity-90 transition';
                statusText.innerText = '寵物覺得有點孤單...';
            }
        }

        function switchTab(tabName) {
            document.querySelectorAll('.tab-content').forEach(el => el.classList.add('hidden'));
            document.getElementById('section-' + tabName).classList.remove('hidden');

            ['room', 'pets', 'shop', 'decor'].forEach(name => {
                const btn = document.getElementById('tabBtn-' + name);
                if (name === tabName) {
                    btn.className = 'px-3 py-2 text-themeAccent border-b-2 border-themeAccent transition';
                } else {
                    btn.className = 'px-3 py-2 hover:text-themeAccent transition';
                }
            });
        }

        function dailySignIn() {
            coins += 20;
            document.getElementById('coinCount').innerText = coins;
            alert('每日簽到成功！獲得金幣 +20');
        }

        function gachaDraw() {
            if (coins >= 50) {
                coins -= 50;
                document.getElementById('coinCount').innerText = coins;
                alert('抽獎成功！解鎖了一隻新的可愛夥伴！');
            } else {
                alert('金幣不足，快去專注賺取金幣吧！');
            }
        }

        function buyItem(price) {
            if (coins >= price) {
                coins -= price;
                document.getElementById('coinCount').innerText = coins;
                alert('購買成功！已放入裝飾小屋！');
            } else {
                alert('金幣不足！');
            }
        }

        function openModal(modalId) {
            document.getElementById(modalId).classList.remove('hidden');
        }

        function closeModal(modalId) {
            document.getElementById(modalId).classList.add('hidden');
        }
    </script>
</body>
</html>
