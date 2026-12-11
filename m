Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796952504;
	b=nqA2aRUqp+P7+km5Sc98+JVAncOoInG9OwUGzzkomMos3kcXhQ9vNiPnUkMhPJe8Yd34
	 BtXfju95n3/2GxUp8tx53ONZPbTr5cb+uul/8btKwRlCuA+8nHcq9nDPG7Bs0NCAgvILx
	 XtTKYakDEkpQjQoKLra+FRf4y3cgysBCy1+j7iPoNHGPDN4ad1LX17EFhYxfdmbNd1zvp
	 NQDrKR9NirsfnBlDIFjbtlv9P+SzODBm9i+o/rhfiZQExzXWkMwG7jfOPXgiJvyyuTq1j
	 BA47A3CXn5VPHMv9Ltc30PWcA8nq3O/VWeLUevqdcHqB491jdD8VJpeVNe8EFj7HvxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796952504;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=zYbWrM1d1QZH1nnYSJJVE4lzq9o3pp7ITtBUfjVbDlE=;
	b=jDG6WWMpmNwbavRYqV1Fvl2vGPMtuOGZ+urrc0K1PmnEuxeGU32N/n0u2A8qnuFx8F4v
	 0OzS5wg/pJv0E6TBMRBz+i0fv379zMC1g5ixFgHMYCkWDRCJ+RDvUhsfxnIlCFMRfDuiV
	 kTfdG7Sx07qFDj5MiRpFp5q4ePSnlCmrVsGahbc9ZM6rks+HSLd2YKpg8U9b6nIfbzUaw
	 AfBGB7dP0ueVz1yKR+OJTAyv7AengdMW0nx2fXaX5jvfeOCQ4mHVHLgk2ZVXRQANqBu+o
	 vg63PpQJSeHbHou0bVcDt2oiEkULG45e9rONbWejl4udi31N8eJJQ/QjcECJo+DLXxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=ch4T1tE5;
	arc=none smtp.remote-ip=117.135.210.7
Received: from m16.mail.126.com (m16.mail.126.com [117.135.210.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E5F2606A31A
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 01:28:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E5F2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=ch4T1tE5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version:
	Content-Type; bh=zYbWrM1d1QZH1nnYSJJVE4lzq9o3pp7ITtBUfjVbDlE=;
	b=ch4T1tE5XShyd/g9nzPli2KXTH7uG8jrL2LnNMR6edoxdT72Ux3jf8jiMy9tky
	UmdKUMKCtKT50C7SAn+Jek8NjcjUhl92uyOkI6uTtEFl7IDH1/0PIhG3HkCAA4m4
	PXU+VTL6nYkZZYUsq0YP/eG2ZBZM5AykmjTDgIPzs576Y=
From: Xiao Yao <xiaokeqinhealth@126.com>
To: linux-bluetooth@vger.kernel.org
Cc: xiaokeqinhealth@126.com
Subject: [PATCH BlueZ v2] device: Fix att_connect_cb error on ECONNABORTED
Date: Fri, 11 Dec 2026 09:28:11 +0800
Message-ID: <b08c535ceafc4ac8a887a0381a8e3ce1.1428210@126.com>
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
X-CM-TRANSID:_____wD3n+qrURtrOAH1Fg--.61412S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxCFWrKw4UGryDGw4xKr13CFg_yoWrJFWUpr
	Wqva93Xr18JF1vkF4kZ3Wxu3yqkrWqga4Ykrn2yr1S93y3JrZYyr4SyryDWw43Cr1kX3WD
	XF48X3yxCF15CaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pR8cTQUUUUU=
X-CM-SenderInfo: 50ld0yhhtl0xhhdo3xa6rslhhfrp/xtbBlgsg9WsbUavdzwAA3Q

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

Before fix (bluetoothctl excerpts):
  connect 10:F6:0A:95:05:50
  Attempting to connect to 10:F6:0A:95:05:50
  [bluetoothctl]> power off
  [CHG] Controller AB:89:67:45:23:01 Powered: no
  Connection successful
  [up-ble-peer]>

After fix (bluetoothctl excerpts):
  connect 10:F6:0A:95:05:50
  Attempting to connect to 10:F6:0A:95:05:50
  [bluetoothctl]> power off
  [CHG] Controller AB:89:67:45:23:01 Powered: no
  [CHG] LE 10:F6:0A:95:05:50 Connected: no
  Failed to connect: org.bluez.Error.Failed le-connection-abort-by-local
---
Changes in v2:
- Wrap bluetoothd debug trace lines to <= 72 chars for gitlint B1 and
  remove ellipsis lines from the log excerpts.

Key bluetoothd -n -d excerpts:

Before fix:
  bluetoothd[757]: [:1.77:method_call] > org.bluez.Device1.Connect [#60]
  bluetoothd[757]: src/device.c:device_connect_le()
    Connection attempt to: 10:F6:0A:95:05:50
  bluetoothd[757]: src/adapter.c:adapter_stop()
    adapter /org/bluez/hci0 has been disabled
  bluetoothd[757]: src/device.c:att_connect_cb()
    connect to 10:F6:0A:95:05:50: Software caused connection abort (103)
  bluetoothd[757]: [:1.77:method_return] < [#60]

After fix:
  bluetoothd[781]: [:1.79:method_call] > org.bluez.Device1.Connect [#74]
  bluetoothd[781]: src/device.c:device_connect_le()
    Connection attempt to: 10:F6:0A:95:05:50
  bluetoothd[781]: src/adapter.c:adapter_stop()
    adapter /org/bluez/hci0 has been disabled
  bluetoothd[781]: src/device.c:att_connect_cb()
    connect to 10:F6:0A:95:05:50: Software caused connection abort (103)
  bluetoothd[781]: [signal]
    org.freedesktop.DBus.Properties.PropertiesChanged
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

