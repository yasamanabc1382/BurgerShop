<?php
function e($v){return htmlspecialchars((string)$v,ENT_QUOTES,'UTF-8');}
function money($v){return '$'.number_format((float)$v,2);}
function go($url){header('Location: '.$url);exit;}
function user(){return isset($_SESSION['user'])?$_SESSION['user']:null;}
function is_admin(){return user() && user()['role']==='admin';}
function require_login(){if(!user()){$_SESSION['flash']='Please sign in to continue.';go('login.php');}}
function require_admin(){if(!is_admin()){http_response_code(403);exit('Access denied.');}}
function flash(){if(isset($_SESSION['flash'])){$m=$_SESSION['flash'];unset($_SESSION['flash']);echo '<div class="flash">'.e($m).'</div>';}}
function cart_count(){return array_sum(isset($_SESSION['cart'])?$_SESSION['cart']:array());}
function cart_items($pdo){$cart=isset($_SESSION['cart'])?$_SESSION['cart']:array();if(!$cart)return array();$ids=array_map('intval',array_keys($cart));$in=implode(',',array_fill(0,count($ids),'?'));$s=$pdo->prepare("SELECT * FROM products WHERE is_active=1 AND id IN ($in)");$s->execute($ids);$items=$s->fetchAll();foreach($items as &$p){$p['qty']=$cart[$p['id']];$p['line_total']=$p['qty']*$p['price'];}return $items;}
function cart_total($items){$t=0;foreach($items as $i)$t+=$i['line_total'];return $t;}
