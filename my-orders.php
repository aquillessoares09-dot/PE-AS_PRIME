<?php
require_once __DIR__ . '/config.php';
require_login();
$pageTitle = 'Meus pedidos';
include __DIR__ . '/includes/header.php';

$st = $pdo->prepare('SELECT * FROM orders WHERE user_id = ? ORDER BY created_at DESC');
$st->execute([current_user()['id']]);
$orders = $st->fetchAll();

$success = $_GET['success'] ?? null;
if ($success) {
    $st2 = $pdo->prepare('SELECT * FROM orders WHERE id = ? AND user_id = ?');
    $st2->execute([(int)$success, current_user()['id']]);
    $successOrder = $st2->fetch();
}
?>

<h1 class="page-title">Meus pedidos</h1>
<?php if ($success): ?>
  <p class="ok big-ok">Pedido #<?= (int)$success ?> confirmado! Você pode acompanhá-lo abaixo.</p>
  <?php if ($successOrder && $successOrder['payment'] === 'pix'): ?>
    <div class="pix-box">
      <h3>Pagamento via Pix</h3>
      <p>Escaneie o QR Code para pagar <b><?= money($successOrder['total']) ?></b>.</p>
      <?php $successPixCode = pix_payload(PIX_KEY, $successOrder['total'], 'PEDIDO' . $successOrder['id']); ?>
      <div id="success-pix-qr" class="checkout-pix-qr"></div>
      <p class="pix-key"><?= e(PIX_KEY) ?></p>
      <p class="muted">Assim que o pagamento for identificado, o status do pedido será atualizado para "pago".</p>
    </div>
  <?php endif; ?>
<?php endif; ?>

<?php if (!$orders): ?>
  <p class="empty">Você ainda não fez nenhum pedido. <a href="products.php">Ver produtos</a></p>
<?php else: ?>
  <?php foreach ($orders as $o):
    $it = $pdo->prepare('SELECT oi.*, p.name FROM order_items oi JOIN products p ON p.id = oi.product_id WHERE oi.order_id = ?');
    $it->execute([$o['id']]);
    $items = $it->fetchAll();
  ?>
  <div class="order-card">
    <div class="order-head">
      <b>Pedido #<?= $o['id'] ?></b>
      <span><?= date('d/m/Y H:i', strtotime($o['created_at'])) ?></span>
      <span class="status"><?= e($o['status']) ?></span>
    </div>
    <?php foreach ($items as $i): ?>
      <p><?= $i['qty'] ?>x <?= e($i['name']) ?> — <?= money($i['price'] * $i['qty']) ?></p>
    <?php endforeach; ?>
    <p class="total">Total: <b><?= money($o['total']) ?></b> · Pagamento: <?= e(['pix'=>'Pix','cartao'=>'Cartão','dinheiro'=>'Dinheiro','boleto'=>'Boleto'][$o['payment']] ?? $o['payment']) ?></p>
    <p><a class="btn btn-outline" href="order-receipt.php?id=<?= (int)$o['id'] ?>">Ver comprovante / Imprimir</a></p>
    <?php if ($o['payment'] === 'pix'): ?>
      <p class="pix-inline">Chave Pix (e-mail): <b><?= e(PIX_KEY) ?></b></p>
    <?php endif; ?>
  </div>
  <?php endforeach; ?>
<?php endif; ?>
<?php if (!empty($successOrder) && $successOrder['payment'] === 'pix'): ?>
<script src="<?= $BASE ?>assets/js/qrcode.min.js"></script>
<script>(function(){var el=document.getElementById('success-pix-qr');if(!el)return;var q=qrcode(0,'M');q.addData(<?= json_encode($successPixCode, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES) ?>);q.make();el.innerHTML=q.createImgTag(5,10);})();</script>
<?php endif; ?>
<?php include __DIR__ . '/includes/footer.php'; ?>
