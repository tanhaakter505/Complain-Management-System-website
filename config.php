<?php
// XAMPP defaults. Update these values if your local MySQL setup differs.
define('DB_HOST', '127.0.0.1');
define('DB_NAME', 'cms_db');
define('DB_USER', 'root');
define('DB_PASS', '');

date_default_timezone_set('Asia/Dhaka');
if (session_status() === PHP_SESSION_NONE) {
    $secure = !empty($_SERVER['HTTPS']) && $_SERVER['HTTPS'] !== 'off';
    session_set_cookie_params(['httponly'=>true, 'samesite'=>'Lax', 'secure'=>$secure]);
    session_start();
}

function db(): PDO {
    static $pdo = null;
    if ($pdo === null) {
        $pdo = new PDO('mysql:host='.DB_HOST.';dbname='.DB_NAME.';charset=utf8mb4', DB_USER, DB_PASS, [
            PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
            PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
            PDO::ATTR_EMULATE_PREPARES => false,
        ]);
    }
    return $pdo;
}
function e($v): string { return htmlspecialchars((string)$v, ENT_QUOTES, 'UTF-8'); }
function go(string $url='index.php'): never { header('Location: '.$url); exit; }
function flash(string $type,string $message): void { $_SESSION['flash']=['type'=>$type,'message'=>$message]; }
function csrf_field(): string { if(empty($_SESSION['csrf'])) $_SESSION['csrf']=bin2hex(random_bytes(32)); return '<input type="hidden" name="csrf" value="'.e($_SESSION['csrf']).'">'; }
function verify_csrf(): void { if($_SERVER['REQUEST_METHOD']==='POST' && (!isset($_POST['csrf']) || !hash_equals($_SESSION['csrf']??'', (string)$_POST['csrf']))) { http_response_code(419); exit('Invalid request token. Please go back and try again.'); } }
function current_user(): ?array { return $_SESSION['user'] ?? null; }
function require_login(): array { $u=current_user(); if(!$u){flash('error','Please sign in first.');go('index.php?page=login');} return $u; }
function require_role(array $roles): array { $u=require_login(); if(!in_array($u['role'],$roles,true)){flash('error','You do not have permission to access that page.');go();} return $u; }
function notify_user(int $userId,string $message): void { $s=db()->prepare('INSERT INTO notifications(user_id,message) VALUES(?,?)');$s->execute([$userId,$message]); }
function notify_role(string $role,string $message): void { $s=db()->prepare("SELECT id FROM users WHERE role=? AND status='Approved'");$s->execute([$role]);foreach($s as $u)notify_user((int)$u['id'],$message); }
function status_badge(string $status): string { $map=['Pending'=>'warning','Assigned'=>'info','In Progress'=>'primary','Resolved'=>'success','Closed'=>'muted','Rejected'=>'danger','Approved'=>'success','Blocked'=>'danger','Rejected user'=>'danger'];$c=$map[$status]??'muted';return '<span class="badge '.$c.'">'.e($status).'</span>'; }
function complaint_row(array $c,bool $showOwner=true): void { ?>
<tr><td><strong>#<?= (int)$c['id'] ?></strong><div class="subtle"><?= e(date('d M Y, h:i A',strtotime($c['created_at']))) ?></div></td><td><strong><?= e($c['title']) ?></strong><div class="subtle"><?= e(mb_strimwidth($c['description'],0,90,'…')) ?></div></td><td><?= e($c['category']) ?></td><td><span class="badge <?= $c['priority']==='High'?'danger':($c['priority']==='Medium'?'warning':'muted') ?>"><?= e($c['priority']) ?></span></td><td><?= status_badge($c['status']) ?></td><?php if($showOwner):?><td><?= e($c['anonymous']?'Anonymous':($c['owner_name']??'—')) ?></td><?php endif;?><td><a class="btn btn-small btn-light" href="index.php?page=complaint&id=<?= (int)$c['id'] ?>">View</a></td></tr>
<?php }
