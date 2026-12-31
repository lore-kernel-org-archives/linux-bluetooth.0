Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798719073;
	b=sxpBQ4bI5OKcvZSL7FBTk39GybrqXTLdRlo6b8f2j5Dm/oxPY1IXkorZZcKwm2JIWzZk
	 TAPSP9//iD923uI14Hb5SZPBmNivYyArGIn0qFsZGryO0NTm8JM54vSVKSwtx1SFB0Fc+
	 kvWt+FeKci8wjPKkTMeMBGKxKx/PP03bInTnoEmPlmDf6vOBzj/3vDTA+qe/F7Umsiw+m
	 /B/Py7uOjOqoN3I7Bf8x1i0y8EFGKDldkXaXrGo5EkCeHlt+6nhPB0ifNCVYokKstKWbH
	 +Yu38BISSPsNX74gavNlOg7MRW0yyAsadr9PoaOCt3OZOqy3xBDIp1NTB5z+kTrG9Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798719073;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=7KgPuE3QlrKICTi5h8jVLTeQipyZt+bfrM7cHmgG8PU=;
	b=nW/6q7QNPbkcCnClXTjLzrqNXaKTQcme0xuLmoHPqhpX2P1uP0QXvBKJ1rxqVmzaoSdP
	 JVQUpgrvSuRPSw+okI41sO9XtX3gXHkO1FTm7lEXv0bNrli7TOUbGAzqvlBDcnFWY0J3P
	 Dza/A2N1a0LS1IjxoWd1Fvq0ciWt+6fwg1BBNaGa0tvxysVsH5U5AhCnSV8fwyNJNX3bm
	 lt/VxbyMIm2K0CS2qxBMUXkou9iG80FS35+YUw3aqkS5zhlKdJYpY0ZTD6wDcbke36Df1
	 jiCC9yY70Pgnp+GHV9FrJZqGaO1u9qAVX4m3STDPAZolKY86Q7f23c/7jLA1WgRl1ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ghN4FtgE;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7FE4606A31F;
	Thu, 31 Dec 2026 12:11:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7FE4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ghN4FtgE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=7K
	gPuE3QlrKICTi5h8jVLTeQipyZt+bfrM7cHmgG8PU=; b=ghN4FtgEvZ1TaCIcaK
	WS2Q4MhpcT8kmmHNXzvoZiN41wnWdjJg0fb7mLbeuBfanTkNv0KwmHjbVuRXrrNr
	4lvYqfaOhECSitleDZoAzdCl0ctmEFvC5e1e2vT7D0LNng8zX1ljdVVUY4q/QPCW
	hi+9F6flOjaAKXOjCnK9HUVLw=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wD3_9VKRjZrIb9hSQ--.29533S2;
	Thu, 31 Dec 2026 20:10:50 +0800 (CST)
From: Junlin Li <junlin_0118@163.com>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: stable@vger.kernel.org,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] Bluetooth: hci_sync: serialize req_status, req_result and req_rsp
Date: Thu, 31 Dec 2026 20:10:48 +0800
Message-ID: <20261231121049.2952224-1-junlin_0118@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:_____wD3_9VKRjZrIb9hSQ--.29533S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxKry3XFWUKF4DKFWxurWruFg_yoWxGFy3pa
	s3XFyYyryDXr4Iqr1qy3W8AFy5X3WIv39rArWfX3y7Jw43twnrtr10kFy2vFyqvr93ZrWU
	XFWjqFs5uF1UWw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jgvtAUUUUU=
X-CM-SenderInfo: xmxqzx1qbqiiqy6rljoofrz/xtbC2wsMn2s2RksfiQAA3F

hci_cmd_sync_complete() sets hdev->req_status to HCI_REQ_DONE before
storing hdev->req_rsp and takes hci_dev_lock() in between. If
__hci_cmd_sync_sk() observes HCI_REQ_DONE early, it reads a stale or
NULL req_rsp, clears req_status, and returns -ENODATA while the later
skb assignment leaks into hdev->req_rsp for the next command.

Completion and cancellation also transition req_status, req_result,
and req_rsp without common locking. Moving HCI_REQ_DONE past
hci_dev_lock() would let set_powered() call hci_cmd_sync_cancel_sync()
while hci_cmd_sync_complete() blocks on hci_dev_lock(), overwriting the
next command with stale completion data.

Serialize all req_status, req_result, and req_rsp updates under the
IRQ-safe hdev->req_wait_q.lock. Take that lock before hci_dev_lock()
in hci_cmd_sync_complete() to keep lock order as hci_dev_lock ->
req_wait_q.lock. Use wake_up_locked() in hci_cmd_sync_cancel_sync()
and queue cmd_sync_cancel_work after unlocking in
hci_cmd_sync_cancel().

Found by LLM-assisted static analysis.
Compile-tested with W=1 on x86_64; not tested on real hardware.

Fixes: 6a98e3836fa2 ("Bluetooth: Add helper for serialized HCI command execution")
Fixes: cba6b758711c ("Bluetooth: hci_sync: Make use of hci_cmd_sync_queue set 2")
Cc: stable@vger.kernel.org
Signed-off-by: Junlin Li <junlin_0118@163.com>
---
Changes in v2:
- Serialize hdev->req_status, hdev->req_result, and hdev->req_rsp updates
  under hdev->req_wait_q.lock instead of moving the HCI_REQ_DONE store
  past hci_dev_lock(hdev), avoiding a completion-vs-cancellation race
  with set_powered() -> hci_cmd_sync_cancel_sync() and req_rsp skb leak.
- Rebase onto latest mainline (including the req_skb sock_put() cleanup).
- Drop the [PATCH net] subject prefix in favor of plain Bluetooth prefix.

v1: https://lore.kernel.org/r/20261231094833.2932921-1-junlin_0118@163.com
 net/bluetooth/hci_sync.c | 44 ++++++++++++++++++++++++++++++++--------
 1 file changed, 35 insertions(+), 9 deletions(-)

diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index 1213df28a..c12dcb1e4 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -23,13 +23,26 @@
 static void hci_cmd_sync_complete(struct hci_dev *hdev, u8 result, u16 opcode,
 				  struct sk_buff *skb)
 {
+	unsigned long flags;
+
 	bt_dev_dbg(hdev, "result 0x%2.2x", result);
 
-	if (READ_ONCE(hdev->req_status) != HCI_REQ_PEND)
+	/*
+	 * Update status, result, and rsp before taking hci_dev_lock() so
+	 * lock order stays hci_dev_lock -> req_wait_q.lock and cancellation
+	 * under hci_dev_lock() cannot race with completion.
+	 */
+	spin_lock_irqsave(&hdev->req_wait_q.lock, flags);
+	if (hdev->req_status != HCI_REQ_PEND) {
+		spin_unlock_irqrestore(&hdev->req_wait_q.lock, flags);
 		return;
+	}
 
+	if (skb)
+		hdev->req_rsp = skb_get(skb);
 	hdev->req_result = result;
 	WRITE_ONCE(hdev->req_status, HCI_REQ_DONE);
+	spin_unlock_irqrestore(&hdev->req_wait_q.lock, flags);
 
 	/* Free the request command so it is not used as response, and drop
 	 * the reference hci_cmd_sync_alloc() took on its sk, if set: the
@@ -46,9 +59,6 @@ static void hci_cmd_sync_complete(struct hci_dev *hdev, u8 result, u16 opcode,
 	hdev->req_skb = NULL;
 	hci_dev_unlock(hdev);
 
-	if (skb)
-		hdev->req_rsp = skb_get(skb);
-
 	wake_up_interruptible(&hdev->req_wait_q);
 }
 
@@ -163,6 +173,7 @@ struct sk_buff *__hci_cmd_sync_sk(struct hci_dev *hdev, u16 opcode, u32 plen,
 {
 	struct hci_request req;
 	struct sk_buff *skb;
+	unsigned long flags;
 	int err = 0;
 
 	bt_dev_dbg(hdev, "Opcode 0x%4.4x", opcode);
@@ -171,7 +182,9 @@ struct sk_buff *__hci_cmd_sync_sk(struct hci_dev *hdev, u16 opcode, u32 plen,
 
 	hci_cmd_sync_add(&req, opcode, plen, param, event, sk);
 
+	spin_lock_irqsave(&hdev->req_wait_q.lock, flags);
 	WRITE_ONCE(hdev->req_status, HCI_REQ_PEND);
+	spin_unlock_irqrestore(&hdev->req_wait_q.lock, flags);
 
 	err = hci_req_sync_run(&req);
 	if (err < 0)
@@ -184,7 +197,8 @@ struct sk_buff *__hci_cmd_sync_sk(struct hci_dev *hdev, u16 opcode, u32 plen,
 	if (err == -ERESTARTSYS)
 		return ERR_PTR(-EINTR);
 
-	switch (READ_ONCE(hdev->req_status)) {
+	spin_lock_irqsave(&hdev->req_wait_q.lock, flags);
+	switch (hdev->req_status) {
 	case HCI_REQ_DONE:
 		err = -bt_to_errno(hdev->req_result);
 		break;
@@ -202,6 +216,7 @@ struct sk_buff *__hci_cmd_sync_sk(struct hci_dev *hdev, u16 opcode, u32 plen,
 	hdev->req_result = 0;
 	skb = hdev->req_rsp;
 	hdev->req_rsp = NULL;
+	spin_unlock_irqrestore(&hdev->req_wait_q.lock, flags);
 
 	bt_dev_dbg(hdev, "end: err %d", err);
 
@@ -702,14 +717,21 @@ void hci_cmd_sync_clear(struct hci_dev *hdev)
 
 void hci_cmd_sync_cancel(struct hci_dev *hdev, int err)
 {
+	bool canceled = false;
+	unsigned long flags;
+
 	bt_dev_dbg(hdev, "err 0x%2.2x", err);
 
-	if (READ_ONCE(hdev->req_status) == HCI_REQ_PEND) {
+	spin_lock_irqsave(&hdev->req_wait_q.lock, flags);
+	if (hdev->req_status == HCI_REQ_PEND) {
 		hdev->req_result = err;
 		WRITE_ONCE(hdev->req_status, HCI_REQ_CANCELED);
+		canceled = true;
+	}
+	spin_unlock_irqrestore(&hdev->req_wait_q.lock, flags);
 
+	if (canceled)
 		queue_work(hdev->workqueue, &hdev->cmd_sync_cancel_work);
-	}
 }
 EXPORT_SYMBOL(hci_cmd_sync_cancel);
 
@@ -720,17 +742,21 @@ EXPORT_SYMBOL(hci_cmd_sync_cancel);
  */
 void hci_cmd_sync_cancel_sync(struct hci_dev *hdev, int err)
 {
+	unsigned long flags;
+
 	bt_dev_dbg(hdev, "err 0x%2.2x", err);
 
-	if (READ_ONCE(hdev->req_status) == HCI_REQ_PEND) {
+	spin_lock_irqsave(&hdev->req_wait_q.lock, flags);
+	if (hdev->req_status == HCI_REQ_PEND) {
 		/* req_result is __u32 so error must be positive to be properly
 		 * propagated.
 		 */
 		hdev->req_result = err < 0 ? -err : err;
 		WRITE_ONCE(hdev->req_status, HCI_REQ_CANCELED);
 
-		wake_up_interruptible(&hdev->req_wait_q);
+		wake_up_locked(&hdev->req_wait_q);
 	}
+	spin_unlock_irqrestore(&hdev->req_wait_q.lock, flags);
 }
 EXPORT_SYMBOL(hci_cmd_sync_cancel_sync);
 

base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.43.0

