Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796824353;
	b=dhqisefg0Tq/UIZTcwlkDlI6fyrtTYFRjT0B9VttIq/YiItbFHN6jBfk9u6iIrMaHNPZ
	 puv5w1GNuy/F4gLjvcoN9qUylDpi/eTKtpgGV0HTBJlGRYS6ix19xdF6uDciZkM3scpza
	 ZTedQuBfVSj63YKKGYViGVgaA/s6ngCXb0JJFYP3umXTVLpD/hgvvo7Zn8q7BkJtUwqdm
	 nu8LSpCps/NRUo2uCtVwsmWxW34h0L40MeOC6XoeDn+RgGjyVPdQOhNHtFANA3IrxtplJ
	 1J6HbQOFpgUS/kGBdMOyznYl4itYmPO8gDCOcLW7nTqWjcU+pwBLDj4xi1y0IEaSwRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796824353;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=UHSFkkIvC0QS7sF6hF9ipHQ63A35vj7iJYQPPq/xfD4=;
	b=DSx51fomyCvlqhWo0XYzDm9DLHeNqR97XSlTla5SP27a3k0ggoqWt/sQS9II5CvQSIC2
	 SGvHJTUXKMwl/TmjuY24ggFneJqLAcG6K9rQsOqDQY4SCw5P5YVs3UeE90omSpdj50T3q
	 MlW6MICnS3SrFROjzM6YwJDPssenzh7u1Td/exfgM12SFpkrSOO+sGYEHKbRLLVkLgl9m
	 gMqU/Z5cMPClQ6c1SFIdnw76hJf0Pf3syT5cdooH5qBS9V9P5153SC7rWKMeK7iRzwGTt
	 lLGrPHLKOUekrgkLTis+HL6qLYGewgQr56i0zMd/t0kUfUXJLFUM8HmHJW+Kcl6AOIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=eTLLiMXx;
	arc=none smtp.remote-ip=220.197.31.7
Received: from m16.mail.126.com (m16.mail.126.com [220.197.31.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3413C606A31D
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 13:52:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3413C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=eTLLiMXx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version:
	Content-Type; bh=UHSFkkIvC0QS7sF6hF9ipHQ63A35vj7iJYQPPq/xfD4=;
	b=eTLLiMXxpjM0tGmpPllfEe7thUXgYD6JxFjMAkd8vyclQjvvfzYnBebLFnKCns
	tcGcMb1RIK3FtSzTlOPfzWQXncb16b07StY0Z91oTmN0+PotoyKv5VsfOCl7JCoj
	TFwzu3HLkaxUd1DskCSPIqRY7RmfdYqjChx/+dFqMvVQM=
From: Xiao Yao <xiaokeqinhealth@126.com>
To: linux-bluetooth@vger.kernel.org
Cc: xiaokeqinhealth@126.com
Subject: [PATCH BlueZ] device: Fix att_connect_cb error on ECONNABORTED
Date: Wed, 09 Dec 2026 21:52:24 +0800
Message-ID: <4091149681574bd381910733a80a2f34.3789722@126.com>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PCkvCgDXUssYXRlrZz7yDQ--.35731S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxCFWrKw4UGryDGw4xKr13CFg_yoW5Kw15pr
	ZFva93Xry8JF1vkF4kZan7urWqkrWDWa4jkrn2yr1F93y3JrZ5tr4SyryDXw43Crn7X3WD
	XF4Iq3yxCF15CaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pE6pBcUUUUU=
X-CM-SenderInfo: 50ld0yhhtl0xhhdo3xa6rslhhfrp/xtbBlhh+VGsZXRhYogAA3p

From: Xiao Yao <xiaoyao@rock-chips.com>

In att_connect_cb(), err is initialized to 0. When a pending LE ATT
connection is aborted locally with (BT_IO_ERROR, ECONNABORTED), the
early "goto done;" skips setting err = -ECONNABORTED.

Reaching done: with err == 0 causes Device1.Connect to return success
instead of le-connection-abort-by-local, erroneously invokes
device_browse_gatt(), skips btd_bearer_connected() (leaving
Bearer.LE1.Connect without a reply), and skips device->bonding cleanup.

Set err = -ECONNABORTED before goto done: so aborted connections still
skip adapter_connect_list_add() while done: reports the error properly.

Reproduction (BlueZ 5.88, 8ac90df0c, Linux 6.1.172):
1. Peer (public address 10:F6:0A:95:05:50, "up-ble-peer") advertises LE.
2. Central (`bluetoothctl`): LE scan (`menu scan` -> `transport le` ->
   `back` -> `scan on`), wait for discovery, then `scan off` and
   `trust 10:F6:0A:95:05:50` (so `power off` does not drop it as
   temporary).
3. Peer stops advertising and runs `power off` (wait ~1.5 s).
4. Central runs `connect 10:F6:0A:95:05:50`, then ~1.5 s later (while
   the LE connect is still pending before timeout) runs `power off`. On
   Linux 6.1, `hci_conn_hash_flush()` aborts the pending LE connection
   with HCI_ERROR_LOCAL_HOST_TERM -> ECONNABORTED (103).

Before fix (bluetoothctl):
  connect 10:F6:0A:95:05:50
  Attempting to connect to 10:F6:0A:95:05:50
  [bluetoothctl]> power off
  ...
  [CHG] Controller AB:89:67:45:23:01 Powered: no
  ...
  Connection successful
  [up-ble-peer]>

After fix (bluetoothctl):
  connect 10:F6:0A:95:05:50
  Attempting to connect to 10:F6:0A:95:05:50
  [bluetoothctl]> power off
  ...
  [CHG] Controller AB:89:67:45:23:01 Powered: no
  ...
  [CHG] LE 10:F6:0A:95:05:50 Connected: no
  Failed to connect: org.bluez.Error.Failed le-connection-abort-by-local
---
Additional bluetoothd -n -d trace:

Before fix:
  bluetoothd[757]: [:1.77:method_call] > org.bluez.Device1.Connect [#60]
  ...
  bluetoothd[757]: src/device.c:device_connect_le() Connection attempt to: 10:F6:0A:95:05:50
  ...
  bluetoothd[757]: src/adapter.c:adapter_stop() adapter /org/bluez/hci0 has been disabled
  ...
  bluetoothd[757]: src/device.c:att_connect_cb() connect to 10:F6:0A:95:05:50: Software caused connection abort (103)
  bluetoothd[757]: [:1.77:method_return] < [#60]

After fix:
  bluetoothd[781]: [:1.79:method_call] > org.bluez.Device1.Connect [#74]
  ...
  bluetoothd[781]: src/device.c:device_connect_le() Connection attempt to: 10:F6:0A:95:05:50
  ...
  bluetoothd[781]: src/adapter.c:adapter_stop() adapter /org/bluez/hci0 has been disabled
  ...
  bluetoothd[781]: src/device.c:att_connect_cb() connect to 10:F6:0A:95:05:50: Software caused connection abort (103)
  bluetoothd[781]: [signal] org.freedesktop.DBus.Properties.PropertiesChanged
  bluetoothd[781]: [:1.79:error] < org.bluez.Error.Failed [#74]

 src/device.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/src/device.c b/src/device.c
index 1888ace9f..148ae151b 100644
--- a/src/device.c
+++ b/src/device.c
@@ -6796,8 +6796,10 @@ static void att_connect_cb(GIOChannel *io, GError *gerr, gpointer user_data)
 	if (gerr) {
 		DBG("%s", gerr->message);
 
-		if (g_error_matches(gerr, BT_IO_ERROR, ECONNABORTED))
+		if (g_error_matches(gerr, BT_IO_ERROR, ECONNABORTED)) {
+			err = -ECONNABORTED;
 			goto done;
+		}
 
 		if (device_get_auto_connect(device)) {
 			DBG("Enabling automatic connections");
-- 
2.34.1

