Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797129983;
	b=liS9PRCWPXXbkqlcRIVY9aqTqwO/LUPlzVHSCIBFF3uJgxE2xPKaJwHfONVznsOwO6Ie
	 mFgVPkpNaL+a6fzPJ6MxlA8PN8Odvlr/UzgjYFM6pr9LBdcYhEui+yuFGRu9Ukqno+QAi
	 tx4MnvkFF5n+SYCbNnrNbXYbzQA7iHK2ftWsJCwz7Pw50z1usigLanAwx0/g4UNrP7Noj
	 9TKbYW512PB3d8tm1nxw9owhV3kDT5hoJlXnoqMcS80qMVPpxR0nwKm38bqMc20vu56kq
	 JzvZKpKjOe5lvm+9d6IYTpM1NkCVcqrSkSy46rPZG7xtjYOX2tG9TuM9jX57Xfs/HKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797129983;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=yRgiZymBkda/tyAD5lUK/YRmhTOugn/WHdTPyiE0BQE=;
	b=wvzHV4x2bw+SSdohcoF0Vp9h4vejhXv6olyppTBqqByoqkCPyQJZmn+10G24JjjGscmB
	 sgWV+WPLUjI0RbkZPpb2RNN8dNwnKqhp4yeaR+P7UKi0JpIS5LV+pEqfhhMRSKrT6aDP7
	 X6wx/TPghrrMZtVIFhjx1DCCNj+12Y/528H8Efm5iipdJ/IL4qvig4dN28v9yUCVO/8Zb
	 rJvFd4iU8s5y63Ut4pav7c2ceS7MstW6WOqVx7ibK7qao0i+IQXZJ2J107qSux2pzod7F
	 XAVGjLLpviU2bz2PHtuzXWBI4DMPjlfqHUIxKu2onRCBubn/jaOUQ5YakQI7I2VJ1Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=JxPJrNAv;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD559606A31D;
	Sun, 13 Dec 2026 02:46:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD559606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=JxPJrNAv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=yR
	giZymBkda/tyAD5lUK/YRmhTOugn/WHdTPyiE0BQE=; b=JxPJrNAvonm2QlCGwg
	HuJRfiV4NydIZibG6tA2qzqWJq9oDGPsEWIYZdciU+4TvA1uiuVOS2HAxYZ5gZOT
	pOiYAaRxxVEgUdh74bWy7ZPCDdoBHHigAH7D8OrjCHlZjk0vT6xYZ9OygHFFecwt
	jox5mHtNlcugQuVgv7GSYl2DY=
Received: from liumingshu.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wD35DbbBh5r+_s7Og--.60043S2;
	Sun, 13 Dec 2026 10:46:08 +0800 (CST)
From: Mingshu Liu <17868388227@163.com>
To: marcel@holtmann.org,
	luiz.dentz@gmail.com,
	linux-bluetooth@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	byu@xidian.edu.cn,
	Mingshu Liu <26031212613@stu.xidian.edu.cn>
Subject: [PATCH v2] Bluetooth: hci_conn: reject duplicate connection handles
Date: Sun, 13 Dec 2026 10:45:42 +0800
Message-Id: <20261213024542.5405-1-17868388227@163.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261212171941.11880-1-17868388227@163.com>
References: <20261212171941.11880-1-17868388227@163.com>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD35DbbBh5r+_s7Og--.60043S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxAFy3Kr4DXF1kCr4xWFyrtFb_yoW5tw1xpa
	4Yya43Z3ykGrnI9F12ya18GF9rur1kuayDtr4vgry0yws0vrs5AF4Fyr1UKa15GrZ5XFy7
	XF4jqrnxK3WUC3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jMBTOUUUUU=
X-CM-SenderInfo: bprxmlaytymjisx6il2tof0z/xtbC6RAgCGseBvDgkAAA3i

From: Mingshu Liu <26031212613@stu.xidian.edu.cn>

A Connection Complete event for a new hci_conn can reuse a handle that
already belongs to a different connection. commit d5ebaa7c5f6f
("Bluetooth: hci_event: Ignore multiple conn complete events") ignores a
second Complete on the same object, but ACL and LE connections are
looked up separately, so the same handle can still be assigned twice.
hci_conn_add_sysfs() then names the device "%s:%d" and hits a
duplicate sysfs/debugfs entry. hci_conn_hash_lookup_handle() also
becomes ambiguous.

The sequence is a BR/EDR HCI_Connection_Complete with handle 1, then
an HCI_LE_Connection_Complete with handle 1 for a new LE object. The
same hci_conn_set_handle() path is still present on mainline.

The warning trace is as follows:

  debugfs: '1' already exists in 'hci0'
  sysfs: cannot create duplicate filename
  '/devices/virtual/bluetooth/hci0/hci0:1'
  Workqueue: hci0 hci_rx_work
  Call Trace:
   <TASK>
   dump_stack_lvl+0x45/0x5d
   sysfs_warn_dup+0x76/0x83
   sysfs_create_dir_ns+0x85/0x95
   kobject_add_internal+0xc1/0x1c1
   kobject_add+0x9c/0xab
   device_add+0x12c/0x6a0
   hci_conn_add_sysfs+0x5d/0xa7
   le_conn_complete_evt+0x691/0x7b3
   hci_le_conn_complete_evt+0x3f/0x45
   hci_le_meta_evt+0x1ec/0x1ff
   hci_event_packet+0x340/0x53d
   hci_rx_work+0x19a/0x405
   </TASK>

device_add() fails for the second connection.

hci_conn_set_handle() already rejects handles above HCI_CONN_HANDLE_MAX.
It does not check whether another hci_conn already owns the handle.

Fix this by rejecting the assignment when
hci_conn_hash_lookup_handle() finds a different connection. Callers
already treat a non-zero return as failure and skip
hci_conn_add_sysfs().

LE Set CIG Parameters may reassign CIS handles by command index when a
CIG is updated, so skip the conflict if both connections are CIS links
in the same CIG. ACL vs LE duplicates are still rejected.

Fixes: 16e3b6429159 ("Bluetooth: hci_conn: Fix modifying handle while aborting")
Cc: Bin Yu <byu@xidian.edu.cn>
Cc: stable@vger.kernel.org
Signed-off-by: Mingshu Liu <26031212613@stu.xidian.edu.cn>
---
v2: Use checkpatch commit-id style for d5ebaa7c5f6f and wrap the long
sysfs pathname. Skip the duplicate-handle check for CIS links in the
same CIG so ISO AC 6(ii) CIS 0xEF/auto is not stalled.

 net/bluetooth/hci_conn.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/net/bluetooth/hci_conn.c b/net/bluetooth/hci_conn.c
index e86b7a310ad6..c0ffee000000 100644
--- a/net/bluetooth/hci_conn.c
+++ b/net/bluetooth/hci_conn.c
@@ -1506,6 +1506,7 @@ void hci_conn_failed(struct hci_conn *conn, u8 status)
 u8 hci_conn_set_handle(struct hci_conn *conn, u16 handle)
 {
 	struct hci_dev *hdev = conn->hdev;
+	struct hci_conn *hcon;
 
 	bt_dev_dbg(hdev, "hcon %p handle 0x%4.4x", conn, handle);
 
@@ -1524,6 +1525,14 @@ u8 hci_conn_set_handle(struct hci_conn *conn, u16 handle)
 	if (conn->abort_reason)
 		return conn->abort_reason;
 
+	hcon = hci_conn_hash_lookup_handle(hdev, handle);
+	if (hcon && hcon != conn &&
+	    !(conn->type == CIS_LINK && hcon->type == CIS_LINK &&
+	      conn->iso_qos.ucast.cig == hcon->iso_qos.ucast.cig)) {
+		bt_dev_err(hdev, "Handle 0x%4.4x already used", handle);
+		return HCI_ERROR_INVALID_PARAMETERS;
+	}
+
 	if (HCI_CONN_HANDLE_UNSET(conn->handle))
 		ida_free(&hdev->unset_handle_ida, conn->handle);
 
-- 
2.34.1

