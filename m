Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797096010;
	b=VhmiJDpnz6RAfKNAq7Dwd5iBS16hJuQeYgm1YpJLtQSFr2wGYx0M3gLkxDj+96YpdwXT
	 q4ywQnYQIEX4zTFamRcLUpULq7XIc6iYEb/0yk2KmVZTq4/m7Dx5OyFfJ1gkY7QatQmS5
	 FaYI3IeuCgnEjfVPPc0FaKDXQ4zzxLHJLqzPU/44RoQpUQkfPr+FQvCScvZg5H0p2l+PI
	 bXQO3h9EC7mXsBZjZsjJOGh5XX9JaWDGsi3X9bFDNddXkc3kEbpSQiofwFlfMaYvbLN5W
	 MbZZkHKXS1okdlUrW0LiDspBN/p9HusyjCcEvTLTFtNcqwGt8Qt0kzAe9wEFeA7pmGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797096010;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=ya2gS9BRdUkxiq0/6/QmANGnz8YAYsKUf4aDrBKTqGs=;
	b=PEaLHMsYvyH2CMuSS98Q+pWOCnIspxNyklYWQxq2XR6cwJpmKumbeo//Nxfoeu5lEPCY
	 mvROItnostE7syp9PsiwRSwFJbvNFT8WnMNwSNSen9RZ9LgiUzJ3b6DkL+LJnKjJQjT3z
	 GQQLPB7eWNFq8lFsnZZXdWJgSVBLlJlsGfJon3Q9QpPWqftneeriV2ub98AssxccF1IV7
	 igtnlsVHq5PicBaeLyXSnBWFTdiOZzCrc0RHfXvPQPQjCWVDjTosUloJ24QntBlQ7kSFq
	 RiU/FpHGo3yiggLRBHOH9NRu664Jel3hG6LIT5HDIQC+QNzhBYJFlZ3BfvTIAw0SGwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=JvWGtpfD;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 124B5606A31A;
	Sat, 12 Dec 2026 17:20:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 124B5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=JvWGtpfD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=ya
	2gS9BRdUkxiq0/6/QmANGnz8YAYsKUf4aDrBKTqGs=; b=JvWGtpfDXziC+LFqSL
	RDtwuYFCJHt6A9p15ucHIbuZThYeD2Hc5RpsZJcaDM+rVEb+4FXFFWpuaeLtzq4L
	lcWV7zEdz9tjhYnQt77wiKZcnywkAXCsrn6djFBGMjb8NKdahZcT8kUeCp/Pr0UQ
	EVW65C0IC2Lvkh0CTFMcUlJLs=
Received: from liumingshu.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wDn_9Yxgh1rUir5Nw--.3934S2;
	Sun, 13 Dec 2026 01:19:53 +0800 (CST)
From: Mingshu Liu <17868388227@163.com>
To: marcel@holtmann.org,
	luiz.dentz@gmail.com,
	linux-bluetooth@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	byu@xidian.edu.cn,
	Mingshu Liu <26031212613@stu.xidian.edu.cn>
Subject: [PATCH] Bluetooth: hci_conn: reject duplicate connection handles
Date: Sun, 13 Dec 2026 01:19:41 +0800
Message-Id: <20261212171941.11880-1-17868388227@163.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:_____wDn_9Yxgh1rUir5Nw--.3934S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxAFy3KryUJFyDKFW7uryUJrb_yoW5WFyDpa
	4Yya4fZ34kGr1a9F4jya1xGF9rAF1kuay7Kr40gryFyws0vrZ5AFWFyryUKw45GrZ5XFyU
	XF4jqrsxJF1UC3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jM89iUUUUU=
X-CM-SenderInfo: bprxmlaytymjisx6il2tof0z/xtbC6hnQuGsdgjn3AgAA3j

From: Mingshu Liu <26031212613@stu.xidian.edu.cn>

A Connection Complete event for a new hci_conn can reuse a handle that
already belongs to a different connection. d5ebaa7c5f6f ignores a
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
  sysfs: cannot create duplicate filename '/devices/virtual/bluetooth/hci0/hci0:1'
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

Fixes: 16e3b6429159 ("Bluetooth: hci_conn: Fix modifying handle while aborting")
Cc: Bin Yu <byu@xidian.edu.cn>
Cc: stable@vger.kernel.org
Signed-off-by: Mingshu Liu <26031212613@stu.xidian.edu.cn>
---
 net/bluetooth/hci_conn.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/net/bluetooth/hci_conn.c b/net/bluetooth/hci_conn.c
index e86b7a310ad6..690d695021e7 100644
--- a/net/bluetooth/hci_conn.c
+++ b/net/bluetooth/hci_conn.c
@@ -1516,6 +1516,7 @@ void hci_conn_failed(struct hci_conn *co
 u8 hci_conn_set_handle(struct hci_conn *conn, u16 handle)
 {
 	struct hci_dev *hdev = conn->hdev;
+	struct hci_conn *hcon;
 
 	bt_dev_dbg(hdev, "hcon %p handle 0x%4.4x", conn, handle);
 
@@ -1528,6 +1529,12 @@ u8 hci_conn_set_handle(struct hci_conn *
 		return HCI_ERROR_INVALID_PARAMETERS;
 	}
 
+	hcon = hci_conn_hash_lookup_handle(hdev, handle);
+	if (hcon && hcon != conn) {
+		bt_dev_err(hdev, "Handle 0x%4.4x already used", handle);
+		return HCI_ERROR_INVALID_PARAMETERS;
+	}
+
 	/* If abort_reason has been sent it means the connection is being
 	 * aborted and the handle shall not be changed.
 	 */
-- 
2.34.1

