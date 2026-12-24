# pm3 stock watch

checks kevin wallace's PROXmobil3 square checkout (https://square.link/u/8otFe2Eb) every 15 minutes
via r.jina.ai (with `x-no-cache: true`), and POSTs to a slack webhook reminder only when the page
stops saying "out of stock" (confirmed twice). after a ping goes out the workflow disables itself.
`.github/workflows/pm3-stock-watch.yml` is the workflow; the webhook url lives in the `PM3_WEBHOOK_URL` repo secret.
