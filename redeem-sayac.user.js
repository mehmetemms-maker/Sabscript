// ==UserScript==
// @name         Redeem - Sold Out Sayaci
// @version      1.0
// @description  "Redeem" gorununce sureyi baslatir, "Sold Out" gorununce durdurur
// @match        *://*/*
// @grant        none
// ==/UserScript==

(function () {
  'use strict';

  // Sitedeki yazi farkliysa buradan degistir
  const REDEEM = /^redeem( now| code)?!?$/i;
  const SOLD_OUT = /sold\s*out/i;

  const panel = document.createElement('div');
  panel.style.cssText =
    'position:fixed;top:10px;right:10px;z-index:2147483647;background:#111;' +
    'color:#fff;padding:10px 14px;border-radius:8px;font:14px monospace;text-align:center';
  const durum = document.createElement('div');
  const sure = document.createElement('div');
  sure.style.fontSize = '24px';
  const sifirla = document.createElement('button');
  sifirla.textContent = 'Sıfırla';
  panel.append(durum, sure, sifirla);
  document.body.appendChild(panel);

  let hal, baslangic, ilkSoldOut, bekliyor = false;

  function gorunur(el) {
    if (el.checkVisibility) {
      return el.checkVisibility({ opacityProperty: true, visibilityProperty: true });
    }
    return el.getClientRects().length > 0;
  }

  function tara() {
    let redeem = 0, soldOut = 0;
    const bak = (metin, el) => {
      const t = metin.trim();
      if (!t || panel.contains(el)) return;
      const r = REDEEM.test(t), s = SOLD_OUT.test(t);
      if ((r || s) && gorunur(el)) {
        if (r) redeem++;
        if (s) soldOut++;
      }
    };
    const w = document.createTreeWalker(document.body, NodeFilter.SHOW_TEXT);
    while (w.nextNode()) bak(w.currentNode.nodeValue, w.currentNode.parentElement);
    document.querySelectorAll('input[type=button],input[type=submit]')
      .forEach(el => bak(el.value, el));
    return { redeem, soldOut };
  }

  function yaz(ms) {
    sure.textContent = (ms / 1000).toFixed(3) + ' sn';
  }

  function say() {
    if (hal !== 'sayiyor') return;
    yaz(performance.now() - baslangic);
    requestAnimationFrame(say);
  }

  function kontrol() {
    bekliyor = false;
    const { redeem, soldOut } = tara();
    if (hal === 'bekliyor' && redeem > 0) {
      hal = 'sayiyor';
      baslangic = performance.now();
      ilkSoldOut = soldOut;
      durum.textContent = 'Sayıyor...';
      say();
    } else if (hal === 'sayiyor' && soldOut > ilkSoldOut) {
      hal = 'bitti';
      yaz(performance.now() - baslangic);
      durum.textContent = 'SOLD OUT';
      console.log('Sold out suresi:', sure.textContent);
    }
  }

  function reset() {
    hal = 'bekliyor';
    durum.textContent = 'Redeem bekleniyor';
    yaz(0);
    kontrol();
  }

  new MutationObserver(kayitlar => {
    if (bekliyor || kayitlar.every(k => panel.contains(k.target))) return;
    bekliyor = true;
    setTimeout(kontrol, 0);
  }).observe(document.body, {
    subtree: true, childList: true, characterData: true, attributes: true
  });

  sifirla.addEventListener('click', reset);
  reset();
})();
