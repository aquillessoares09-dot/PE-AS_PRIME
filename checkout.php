<?php
require_once __DIR__ . '/config.php';
require_login();

$items = [];
foreach ($_SESSION['cart'] ?? [] as $pid => $qty) {
    $st = $pdo->prepare('SELECT * FROM products WHERE id = ?');
    $st->execute([$pid]);
    if ($p = $st->fetch()) { $p['qty'] = $qty; $items[] = $p; }
}
if (!$items) { header('Location: cart.php'); exit; }

$subtotal = 0;
foreach ($items as $i) $subtotal += $i['price'] * $i['qty'];
$shipping = $subtotal >= 199 ? 0 : 29.90;
$orderError = '';
$total = $subtotal + $shipping;

// Finalizar pedido
if (isset($_POST['place_order'])) {
    $u = current_user();
    $totalFinal = $subtotal + $shipping;
    $payment = $_POST['payment'] ?? 'pix';
    if (!in_array($payment, ['pix', 'cartao', 'dinheiro'], true)) $payment = 'pix';

    // Bloqueia a compra se a quantidade pedida exceder o estoque disponível
    $blocked = false;
    foreach ($items as $i) {
        $st = $pdo->prepare('SELECT stock FROM products WHERE id = ?');
        $st->execute([$i['id']]);
        $stock = (int)$st->fetchColumn();
        if ($i['qty'] > $stock) {
            $blocked = true;
            $orderError = 'Não há ' . $i['qty'] . ' unidade(s) de "' . $i['name'] . '" disponível(is). Estoque disponível: ' . $stock . '.';
        }
    }

    if (!$blocked) {
    try {
        $pdo->beginTransaction();
        $st = $pdo->prepare('INSERT INTO orders (user_id, total, payment, status, address) VALUES (?, ?, ?, ?, ?)');
        $st->execute([$u['id'], $totalFinal, $payment, 'aguardando pagamento', '']);
        $orderId = $pdo->lastInsertId();
        foreach ($items as $i) {
            $st = $pdo->prepare('INSERT INTO order_items (order_id, product_id, qty, price) VALUES (?, ?, ?, ?)');
            $st->execute([$orderId, $i['id'], $i['qty'], $i['price']]);
            $pdo->prepare('UPDATE products SET stock = stock - ?, sales = sales + ? WHERE id = ?')->execute([$i['qty'], $i['qty'], $i['id']]);
        }
        $pdo->commit();
        unset($_SESSION['cart']);
        header('Location: my-orders.php?success=' . $orderId);
        exit;
    } catch (Exception $ex) {
        $pdo->rollBack();
        $orderError = 'Erro ao processar o pedido: ' . $ex->getMessage();
    }
    }
}

$pageTitle = 'Checkout';
include __DIR__ . '/includes/header.php';
$u = current_user();
?>

<h1 class="page-title">Finalizar compra</h1>
<div class="checkout-layout">
  <div class="checkout-form">
    <form method="post" class="address-form" id="checkout-payment-form">
      <h3>Forma de pagamento</h3>
      <p class="muted">Selecione uma das opções abaixo.</p>
      <div class="payment-options payment-method-list">
        <label class="payment-method">
          <input type="radio" name="payment" value="pix" checked>
          <span class="payment-method-icon"><img src="<?= $BASE ?>assets/img/pix-icon.webp" alt="Ícone Pix"></span>
          <span><b>Pix</b><small>Pagamento instantâneo</small></span>
        </label>
        <label class="payment-method">
          <input type="radio" name="payment" value="cartao">
          <span class="payment-method-icon"><img src="<?= $BASE ?>assets/img/card-icon.webp" alt="Ícone de cartão"></span>
          <span><b>Cartão</b><small>Crédito ou débito</small></span>
        </label>
        <label class="payment-method">
          <input type="radio" name="payment" value="dinheiro">
          <span class="payment-method-icon">R$</span>
          <span><b>Dinheiro</b><small>Pagamento na entrega</small></span>
        </label>
      </div>

      <section class="checkout-card-panel" id="checkout-card-panel" hidden>
        <h3>Dados do cartão</h3>
        <p class="muted">Preencha os dados para visualizar o formulário. Eles não serão enviados nem armazenados.</p>
        <label for="card-holder">Nome impresso no cartão</label>
        <input id="card-holder" type="text" autocomplete="cc-name" placeholder="Nome do titular">
        <label for="card-number">Número do cartão</label>
        <input id="card-number" type="text" inputmode="numeric" autocomplete="off" maxlength="23" placeholder="0000 0000 0000 0000">
        <div class="checkout-card-fields">
          <div><label for="card-expiry">Validade</label><input id="card-expiry" type="text" inputmode="numeric" autocomplete="off" maxlength="5" placeholder="MM/AA"></div>
          <div><label for="card-cvv">CVV</label><input id="card-cvv" type="password" inputmode="numeric" autocomplete="off" maxlength="4" placeholder="123"></div>
        </div>
        <label for="card-cpf">CPF do titular</label>
        <input id="card-cpf" type="text" inputmode="numeric" autocomplete="off" maxlength="14" placeholder="000.000.000-00">
        <label for="card-installments">Parcelamento</label>
        <select id="card-installments"><option value="1">À vista</option><option value="2">2x</option><option value="3">3x</option><option value="4">4x</option><option value="5">5x</option><option value="6">6x</option><option value="10">10x</option><option value="12">12x</option></select>
      </section>

      <section class="checkout-pix-panel" id="checkout-pix-panel">
        <h3>Pagamento via Pix</h3>
        <p class="muted">Escaneie o QR Code com o aplicativo do seu banco ou utilize a chave Pix.</p>
        <?php $checkoutPixCode = pix_payload(PIX_KEY, $total, 'CHECKOUT'); ?>
        <div class="checkout-pix-qr" id="checkout-pix-qr"></div>
        <label for="checkout-pix-key">Chave Pix</label>
        <input id="checkout-pix-key" type="text" readonly value="<?= e(PIX_KEY) ?>">
        <button class="btn secondary wide" type="button" id="copy-pix-key">Copiar chave Pix</button>
        <p class="muted">Valor do pedido: <b><?= money($total) ?></b></p>
        <p class="muted">O QR Code e a chave são para pagamento. A confirmação do pagamento não é automática.</p>
      </section>

      <?php if ($orderError): ?><p class="error"><?= e($orderError) ?></p><?php endif; ?>
      <button class="btn wide" type="submit" name="place_order" value="1">Confirmar pedido</button>
    </form>
  </div>

  <aside class="cart-summary">
    <h3>Resumo do pedido</h3>
    <?php foreach ($items as $i): ?>
      <p><?= $i['qty'] ?>x <?= e($i['name']) ?> <b><?= money($i['price'] * $i['qty']) ?></b></p>
    <?php endforeach; ?>
    <hr>
    <p>Subtotal: <b><?= money($subtotal) ?></b></p>
    <p>Frete: <b><?= $shipping ? money($shipping) : 'Grátis' ?></b></p>
    <hr>
    <p class="total">Total: <b><?= money($total) ?></b></p>
  </aside>
</div>

<script src="<?= $BASE ?>assets/js/qrcode.min.js"></script>
<script>
(function () {
  var panel = document.getElementById('checkout-pix-panel');
  var cardPanel = document.getElementById('checkout-card-panel');
  var cardFields = cardPanel.querySelectorAll('input, select');
  var radios = document.querySelectorAll('input[name="payment"]');
  function updatePayment() {
    var selected = document.querySelector('input[name="payment"]:checked');
    panel.hidden = !selected || selected.value !== 'pix';
    cardPanel.hidden = !selected || selected.value !== 'cartao';
    cardFields.forEach(function (field) { field.required = !cardPanel.hidden; });
  }
  radios.forEach(function (radio) { radio.addEventListener('change', updatePayment); });
  updatePayment();

  var qrTarget = document.getElementById('checkout-pix-qr');
  if (qrTarget && typeof qrcode === 'function') {
    var qr = qrcode(0, 'M');
    qr.addData(<?= json_encode($checkoutPixCode, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES) ?>);
    qr.make();
    qrTarget.innerHTML = qr.createImgTag(5, 10);
  }
  function copyValue(sourceId, buttonId, successText) {
    var source = document.getElementById(sourceId);
    var button = document.getElementById(buttonId);
    button.addEventListener('click', function () {
      var value = source.value;
      if (navigator.clipboard && window.isSecureContext) {
        navigator.clipboard.writeText(value).then(function () { button.textContent = successText; });
      } else {
        source.focus(); source.select();
        try { document.execCommand('copy'); button.textContent = successText; } catch (e) {}
      }
    });
  }
  copyValue('checkout-pix-key', 'copy-pix-key', 'Chave copiada!');
})();
</script>
<style>
.payment-method-list { display: grid; gap: 8px; margin: 14px 0 18px; }
.checkout-form .payment-method { display: flex; align-items: center; gap: 12px; border: 1px solid #ddd; border-radius: 8px; padding: 12px; margin: 0; cursor: pointer; color: var(--dark); }
.checkout-form .payment-method:has(input:checked) { border: 2px solid var(--red); padding: 11px; }
.payment-method input { accent-color: var(--red); }
.payment-method-icon { width: 42px; height: 42px; display: grid; place-items: center; flex: 0 0 42px; border-radius: 8px; background: #f2f2f2; font-weight: bold; font-size: 18px; overflow: hidden; }
.payment-method-icon img { width: 100%; height: 100%; object-fit: contain; display: block; }
.payment-method small { display: block; color: #888; font-size: 12px; margin-top: 3px; }
.checkout-pix-panel { border: 1px solid #ddd; border-radius: 8px; padding: 16px; margin: 12px 0 16px; }
.checkout-pix-panel[hidden], .checkout-card-panel[hidden] { display: none; }
.checkout-card-panel { border: 1px solid #ddd; border-radius: 8px; padding: 16px; margin: 12px 0 16px; }
.checkout-card-panel h3 { margin-top: 0; }
.checkout-card-panel label { display: block; margin: 12px 0 5px; font-size: 12px; color: #666; }
.checkout-card-panel input, .checkout-card-panel select { width: 100%; box-sizing: border-box; padding: 11px; border: 1px solid #ddd; border-radius: 6px; background: #fff; color: var(--dark); }
.checkout-card-fields { display: grid; grid-template-columns: 1fr 1fr; gap: 12px; }
.checkout-pix-panel h3 { margin-top: 0; }
.checkout-pix-panel label { display: block; margin: 12px 0 5px; font-size: 12px; color: #666; }
.checkout-pix-qr { text-align: center; margin: 14px 0; }
.checkout-pix-qr img { max-width: 100%; background: #fff; padding: 8px; border: 1px solid #ddd; border-radius: 6px; }
.checkout-pix-code { width: 100%; margin-top: 10px; padding: 8px; border: 1px solid #ddd; border-radius: 4px; font-size: 11px; font-family: monospace; overflow-wrap: anywhere; }
</style>
<?php include __DIR__ . '/includes/footer.php'; ?>
