Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798710525;
	b=KnnU1AUKT6XTBEmH+JlhOiT/L3eFGZ/MMNDU1pz84PytplWWHJ4wg+lAmqlbuqiN1e6u
	 Jt1koLKsoIXYfzb/tN9bI/QF6h2zfjpYlt2DAmf2zbIZaMFW5/JfzlQEKnxcgFQ145wHN
	 UB0pixGMU0SnzBOVxUSuG9HtLFNUB1yjMcOf9OuRRbzYvpJB3aIao4gSK/wTqngdGTdGP
	 FAFi74xoaFyqp2MBCOVtx+aZTK1oe2X0Ty0tyGqaORFdaMz8Dxaaeq1KxN3J2+7Dc5pm4
	 hbM8lR+Pa959H5ynKKGX/XMIr+aXVMjqhkLXUEbUkqu70kFpMsddEtQSu3P3/YM2atg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710525;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=MtiBfB9KXJHVdsFfXmubhtcMTMJCQg4R3PuqnySPbxk=;
	b=F2sndv7NPJhB3qAMcq85hnivHV2RioBcLCPzbU7Q9VCL2vQoJuxMEV1s80h9Tgw9WYv3
	 kFTGZaaon1ZEMg8QomCxRCNEIWa1P36cUNdX8Mj1td3TGr+QT0UzoGoO2dpHIfRnSCJbp
	 lZqh9tSKU8KBfroq2sGSO+Snn+wpordHIZHYyuuRZtgBWEhPPFLlhXymY21/Ua+BpGcxu
	 rLlGFfzFZg3reMNr3F6TceghS7U/fIlEJxpkGxezqmR5++6IxM4VIOJRsFB57Su96iAo9
	 1KX3F/XBZcjbxKc350pA/DEWba74LRMbpB90LDN/VVtBrBlyQpqmegbfF/wXp2aPH+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=c7XAALR4;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20C15606A31F;
	Thu, 31 Dec 2026 09:48:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20C15606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=c7XAALR4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Mt
	iBfB9KXJHVdsFfXmubhtcMTMJCQg4R3PuqnySPbxk=; b=c7XAALR4sIxoWwpO4q
	dCgDwebpSTz1ru6+orkYzBWLUKQcfd88x9W8E4oVuenM3534eQJmLQr+L/EcuGRi
	WjicDReWYHqs798ii85Tdxct7fHT9q1AuU6wqCd1M9cIcd+E9xf0iG1hoLqTrOAd
	+6RAdkwAB7y5urN+LV18oqzrQ=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgDnr0rxJDZrWb_DPA--.20661S2;
	Thu, 31 Dec 2026 17:48:34 +0800 (CST)
From: Junlin Li <junlin_0118@163.com>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net] Bluetooth: hci_sync: order req_rsp and req_result before req_status
Date: Thu, 31 Dec 2026 17:48:33 +0800
Message-ID: <20261231094833.2932921-1-junlin_0118@163.com>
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
X-CM-TRANSID:PigvCgDnr0rxJDZrWb_DPA--.20661S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxCr48GF1DKFyDCw13JrW5ZFb_yoWrJr1xpr
	Z8ZF4Yyry8Xa1IqF9Fya1IvF95Wa1IyrZrAr9aq397Aa17tw1Yyw18KFy2vF98CrZ5Zr4U
	XFWjqFs09a48W3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jgvtAUUUUU=
X-CM-SenderInfo: xmxqzx1qbqiiqy6rljoofrz/xtbC+BKtQWs2JPJ-1wAA3l

hci_cmd_sync_complete() sets hdev->req_status to HCI_REQ_DONE before
storing hdev->req_rsp, and takes hci_dev_lock() in between.  If the
waiter in __hci_cmd_sync_sk() wakes early and observes HCI_REQ_DONE, it
can read a stale or NULL req_rsp, clear req_status, and return -ENODATA
while hci_cmd_sync_complete() subsequently writes a leaked skb into
hdev->req_rsp for the next command to consume or drop.

In addition, neither completion nor cancellation publishes req_status
with release semantics paired with acquire semantics in
__hci_cmd_sync_sk(), allowing weakly ordered CPUs to observe
HCI_REQ_DONE or HCI_REQ_CANCELED before req_result and req_rsp.

Free hdev->req_skb and store hdev->req_rsp and hdev->req_result before
publishing HCI_REQ_DONE via smp_store_release().  Use
smp_store_release() for HCI_REQ_CANCELED in both cancel helpers and
pair them with smp_load_acquire() in __hci_cmd_sync_sk().

Found by LLM-assisted static analysis.
Stress-tested in QEMU via /dev/vhci (KASAN + PROVE_LOCKING, 0 warnings);
not tested on real hardware.

Fixes: 6a98e3836fa2 ("Bluetooth: Add helper for serialized HCI command execution")
Fixes: cba6b758711c ("Bluetooth: hci_sync: Make use of hci_cmd_sync_queue set 2")
Cc: stable@vger.kernel.org
Signed-off-by: Junlin Li <junlin_0118@163.com>
---
 net/bluetooth/hci_sync.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index 9213e3ef9f26..3340969b5f49 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -28,9 +28,6 @@ static void hci_cmd_sync_complete(struct hci_dev *hdev, u8 result, u16 opcode,
 	if (READ_ONCE(hdev->req_status) != HCI_REQ_PEND)
 		return;
 
-	hdev->req_result = result;
-	WRITE_ONCE(hdev->req_status, HCI_REQ_DONE);
-
 	/* Free the request command so it is not used as response */
 	hci_dev_lock(hdev);
 	kfree_skb(hdev->req_skb);
@@ -47,6 +44,10 @@ static void hci_cmd_sync_complete(struct hci_dev *hdev, u8 result, u16 opcode,
 		hdev->req_rsp = skb_get(skb);
 	}
 
+	hdev->req_result = result;
+	/* Order req_rsp and req_result before publishing HCI_REQ_DONE. */
+	smp_store_release(&hdev->req_status, HCI_REQ_DONE);
+
 	wake_up_interruptible(&hdev->req_wait_q);
 }
 
@@ -182,7 +183,8 @@ struct sk_buff *__hci_cmd_sync_sk(struct hci_dev *hdev, u16 opcode, u32 plen,
 	if (err == -ERESTARTSYS)
 		return ERR_PTR(-EINTR);
 
-	switch (READ_ONCE(hdev->req_status)) {
+	/* Pairs with smp_store_release() in complete and cancel paths. */
+	switch (smp_load_acquire(&hdev->req_status)) {
 	case HCI_REQ_DONE:
 		err = -bt_to_errno(hdev->req_result);
 		break;
@@ -691,7 +693,8 @@ void hci_cmd_sync_cancel(struct hci_dev *hdev, int err)
 
 	if (READ_ONCE(hdev->req_status) == HCI_REQ_PEND) {
 		hdev->req_result = err;
-		WRITE_ONCE(hdev->req_status, HCI_REQ_CANCELED);
+		/* Order req_result before publishing HCI_REQ_CANCELED. */
+		smp_store_release(&hdev->req_status, HCI_REQ_CANCELED);
 
 		queue_work(hdev->workqueue, &hdev->cmd_sync_cancel_work);
 	}
@@ -712,7 +715,8 @@ void hci_cmd_sync_cancel_sync(struct hci_dev *hdev, int err)
 		 * propagated.
 		 */
 		hdev->req_result = err < 0 ? -err : err;
-		WRITE_ONCE(hdev->req_status, HCI_REQ_CANCELED);
+		/* Order req_result before publishing HCI_REQ_CANCELED. */
+		smp_store_release(&hdev->req_status, HCI_REQ_CANCELED);
 
 		wake_up_interruptible(&hdev->req_wait_q);
 	}

base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.43.0

