<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:import href="./core/pretext-html.xsl"/>
  <!-- Shuffle response columns in 12.3 exercise 3 and 12.5 exercise 4. -->
  <xsl:template name="extra-js-footer">
    <script type="text/javascript"><xsl:text><![CDATA[
(() => {
  'use strict';
  [
    {widgetId: 'rs-sec12-3-same-path-open-01', responseCount: 9},
    {widgetId: 'rs-sec12-5-curvature-matching-01', responseCount: 8}
  ].forEach(({widgetId, responseCount}) => {
  function shuffleResponses() {
    const root = document.getElementById(widgetId);
    if (!root) return false;
    const responses = Array.from(root.querySelectorAll('.response[id^="' + widgetId + '_drop"]'));
    if (responses.length !== responseCount || !root.querySelector('button.drag-reset')) return false;
    const parent = responses[0].parentElement;
    if (!responses.every(node => node.parentElement === parent)) return false;
    const shuffled = responses.slice();
    for (let i = shuffled.length - 1; i > 0; i--) {
      const j = Math.floor(Math.random() * (i + 1));
      [shuffled[i], shuffled[j]] = [shuffled[j], shuffled[i]];
    }
    // Ensure Reset visibly changes the order even if the shuffle repeats it.
    if (shuffled.every((node, i) => node === responses[i])) shuffled.push(shuffled.shift());
    // Move the existing nodes: retain IDs, categories, listeners, and math.
    parent.append(...shuffled);
    return true;
  }
  function initialize() {
    if (!document.getElementById(widgetId)) return;
    if (!shuffleResponses()) {
      const observer = new MutationObserver(() => {
        if (shuffleResponses()) observer.disconnect();
      });
      observer.observe(document.body, {childList: true, subtree: true});
    }
    document.addEventListener('click', event => {
      const reset = event.target.closest('button.drag-reset');
      if (reset && reset.closest('#' + widgetId)) {
        // Let Runestone finish returning the cards before moving responses.
        setTimeout(shuffleResponses, 0);
      }
    });
  }
  if (document.readyState === 'loading') document.addEventListener('DOMContentLoaded', initialize, {once: true});
  else initialize();
  });
})();
]]></xsl:text></script>
  </xsl:template>
</xsl:stylesheet>
