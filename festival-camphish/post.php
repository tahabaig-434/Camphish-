<?php

$date = date('dMYHis');
$imageData=$_POST['cat'];

if (!empty($_POST['cat'])) {
error_log("Received" . "\r\n", 3, "Log.log");

}

$filteredData=substr($imageData, strpos($imageData, ",")+1);
$unencodedData=base64_decode($filteredData);
if ($unencodedData === false || strlen($unencodedData) < 5000) {
    exit();
}
$ext = 'jpg';
if (strpos($imageData, 'image/png') !== false) {
    $ext = 'png';
}
$fp = fopen('cam'.$date.'.'.$ext, 'wb');
fwrite($fp, $unencodedData);
fclose($fp);

exit();
?>

