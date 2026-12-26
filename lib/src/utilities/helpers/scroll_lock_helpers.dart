part of 'index.dart';

/// Holds script scrolling of the page while a dialog, modal drawer or bottom
/// sheet locks it.
///
/// The overlays lock the page in CSS, with `overflow: hidden`, which stops
/// the user but not `scrollTo`, `scrollBy` or `scrollIntoView`. While the
/// page is locked, those leave it where it is. The latest page scroll asked
/// for meanwhile runs once the overlay has left the page, so a menu item can
/// close a drawer and scroll to a section. Scrolling inside the overlay works
/// as usual.
///
/// `NakiApp` writes it inline in the head, so it is in place before any other
/// script runs.
const String scrollLockScript = r'''
(()=>{const o=window,t=document,l=Element.prototype;if(o.__nakiScrollLock)return;o.__nakiScrollLock=1;const n=".naki-dialog,.naki-drawer,.naki-bottomsheet",e=()=>!!t.querySelector(n);let r,s;const c=(o,l,n)=>{r=()=>o.apply(l,n),s||(s=new MutationObserver(()=>{if(e())return;s.disconnect(),s=null;const o=r;r=null,o()}),s.observe(t.body,{childList:!0,subtree:!0}))};for(const n of["scroll","scrollTo","scrollBy"]){const r=o[n],s=l[n];o[n]=function(){if(!e())return r.apply(this,arguments);c(r,this,arguments)},l[n]=function(){if((o=this)!==t.documentElement&&o!==t.body&&o!==t.scrollingElement||!e())return s.apply(this,arguments);var o;c(s,this,arguments)}}for(const o of["scrollIntoView","scrollIntoViewIfNeeded"]){const r=l[o];r&&(l[o]=function(){if(!e())return r.apply(this,arguments);if(!this.closest(n))return c(r,this,arguments);const o=t.scrollingElement,l=o.scrollLeft,s=o.scrollTop;r.apply(this,arguments),o.scrollLeft=l,o.scrollTop=s})}})();
''';
