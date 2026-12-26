part of 'index.dart';

/// Keeps the server-rendered head through hydration.
///
/// Once a `@client` component adds anything to the head, Jaspr keeps only
/// the server's head elements that have an `id`, or are a `title`, a `base`
/// or a named `meta`, and removes the rest, such as a page's stylesheet
/// links and scripts. Right after the page is parsed, and before deferred
/// scripts start the client, this gives every other element in the section
/// of the head Jaspr manages an `id`, so all of them stay.
///
/// It does nothing on a page the client renders, as no head was parsed.
/// `NakiApp` writes it inline in the head.
const String headKeysScript = r'''
(()=>{const e=document;"loading"===e.readyState&&e.addEventListener("readystatechange",()=>{let a=0,d=0;for(const n of e.head.childNodes)8===n.nodeType?a="$"===n.nodeValue?1:"/"===n.nodeValue?0:a:!a||1!==n.nodeType||n.id||/^(TITLE|BASE)$/.test(n.tagName)||"META"===n.tagName&&n.name||(n.id="nk-"+d++)},{once:!0})})();
''';
