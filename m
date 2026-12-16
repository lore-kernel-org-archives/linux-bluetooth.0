Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.181.183.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440798;
	b=iJ3jsUZXXfrP7i+rdhEr4sBwFKldI2YtB6zlKf4LFcBzhRXxQWMTovZBySJ0WJWy2bgg
	 zilphEBSsM4x+6pDyCNQ481qgRQ13kQWHtkUwrQ1sMshBrrkyhun5DxyGhQ30g9jV0yyG
	 FYF+zGqFTy/vTEsF1Dumri9hszYNfpYL4BMPJZiHcNDaJfm6jhsVwXTLzCMJdl6bzb7mE
	 rAlJ+Av4/QOoHoSg1rBMnVLDJZKZx8Qx3SHs7hRxbyvA7+llDh2tHp6pHJkVaQ9nbf15d
	 467BoQNiZbYjz9/6P4Q5Dbiteu4qEBwhdFb24bZDGl0qaAROWQLr0hvN9Khw6CsmwdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440798;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-KSMG-AntiPhishing:X-KSMG-AntiSpam-Auth:
	 X-KSMG-AntiSpam-Envelope-From:X-KSMG-AntiSpam-Info:
	 X-KSMG-AntiSpam-Interceptor-Info:X-KSMG-AntiSpam-Lua-Profiles:
	 X-KSMG-AntiSpam-Method:X-KSMG-AntiSpam-Rate:X-KSMG-AntiSpam-Status:
	 X-KSMG-AntiSpam-Version:X-KSMG-AntiVirus:X-KSMG-AntiVirus-Status:
	 X-KSMG-KATA-Status:X-KSMG-LinksScanning:X-KSMG-Message-Action:
	 X-KSMG-Rule-ID;
	bh=gK/Pfrf4ShaocF04bJJHS1YtQmr7gnlML4i/WUOP3BE=;
	b=kU7Txq9IFzR15Bd1lMRi3gtx8uFc3xkmUXJNAaRGoTTmICZ5QcO7g1v41vKFcuYKvl6X
	 qVyaIizRSBTsYQ7BlYYIqHIpR6cYrS5HpCQagAHdiGA13XbAlaYhdiJgpx5eDy/yITLp2
	 GCHak2v4Fl7wLkwyONtOKc9bC28ICrI5nL+8+4UL6uGtiJyXWrGbXPUOfNQ39KZeCiUOJ
	 LC+wtpS0QV2U8iujPrk4p5vhnfrv2mQJ1swcqLvc4FuzXtecedclDLdIyuSvSFu+WYdik
	 zKObvzVtaLiOQ1mxi5lfeeU5fOkTyOe5Ykhm9mMT/+KZ4y7atNTPukILhqyZo4Q5lPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=salutedevices.com;
	spf=pass smtp.mailfrom=sberdevices.ru;
	dkim=pass header.d=salutedevices.com header.i=@salutedevices.com header.a=rsa-sha256 header.s=post header.b=nrh4l9Mb;
	arc=none smtp.remote-ip=95.181.183.35
Received: from mx5.sberdevices.ru (mx5.sberdevices.ru [95.181.183.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36F3E606A32E;
	Wed, 16 Dec 2026 17:06:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36F3E606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=salutedevices.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sberdevices.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=salutedevices.com header.i=@salutedevices.com header.a=rsa-sha256 header.s=post header.b=nrh4l9Mb
Received: from p-antispam-ksmg-gc-msk01.sberdevices.ru (localhost [127.0.0.1])
	by mx5.sberdevices.ru (Postfix) with ESMTP id AF797240018;
	Wed, 16 Dec 2026 20:06:27 +0300 (MSK)
DKIM-Filter: OpenDKIM Filter v2.11.0 mx5.sberdevices.ru AF797240018
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=salutedevices.com;
	s=post; t=1797440787;
	bh=gK/Pfrf4ShaocF04bJJHS1YtQmr7gnlML4i/WUOP3BE=;
	h=From:To:Subject:Date:Message-ID:MIME-Version:Content-Type:From;
	b=nrh4l9Mbl72tRgQplBVFP14CWC1+AhqvR6IiFik1nKKLYIFZTUij+VFoPzMUIC765
	 jIaKpfbpDDL7PEkoRYUJbzFTaggLTkiwcWHxV2bv+5SowyEvq4cV5uwNvJnoAU5ldn
	 gZ63eU8XWKgyRn5irau9qk6qJzgUf09UOrAcanPPm3R5RTAsnD9FbFjNmkNoEzHybZ
	 UzJNgPsZ3ikxRNY9pf/0kuEKf7QcQh4o9R3Mos34tu3J/psjRuQ/LTUQOMI/0myHb1
	 2DPWlvgCyLNSnLfj0I8VDYqhrxyh7FHUDvY8VV5aud9lDwpAHfeqMaTe3vzdS9W9uq
	 UurPLy6i8Ebmw==
Received: from smtp.sberdevices.ru (p-exch-cas-s-m2.sberdevices.ru [172.16.210.3])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(Client CN "*.sberdevices.ru", Issuer "Russian Trusted Sub CA" (not verified))
	by mx5.sberdevices.ru (Postfix) with ESMTPS;
	Wed, 16 Dec 2026 20:06:27 +0300 (MSK)
From: Pavel Shpakovskiy <pashpakovskii@salutedevices.com>
To: <marcel@holtmann.org>, <luiz.dentz@gmail.com>
CC: <linux-bluetooth@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<kernel@salutedevices.com>, <rulkc@linuxtesting.org>, Pavel Shpakovskiy
	<pashpakovskii@salutedevices.com>
Subject: [PATCH v1] Bluetooth: hci_event: keep unrelated replies from waking event waiters
Date: Wed, 16 Dec 2026 20:05:10 +0300
Message-ID: <20261216170531.409171-1-pashpakovskii@salutedevices.com>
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
Content-Type: text/plain
X-ClientProxiedBy: p-exch-cas-s-m2.sberdevices.ru (172.16.210.3) To
 p-exch-cas-s-m2.sberdevices.ru (172.16.210.3)
X-KSMG-AntiPhishing: NotDetected, bases: 2026/12/16 16:21:00
X-KSMG-AntiSpam-Auth: dkim=none
X-KSMG-AntiSpam-Envelope-From: pashpakovskii@sberdevices.ru
X-KSMG-AntiSpam-Info: LuaCore: 138 0.3.138 1cb7477389d6c54661f6462440612b22bd165dc4, {Tracking_smtp_not_equal_from}, {Tracking_uf_ne_domains}, {Tracking_from_domain_doesnt_match_to}, 127.0.0.199:7.1.2;sberdevices.ru:7.1.1,5.0.1;d41d8cd98f00b204e9800998ecf8427e.com:7.1.1;salutedevices.com:7.1.1;smtp.sberdevices.ru:7.1.1,5.0.1;lore.kernel.org:7.1.1, {Tracking_smtp_domain_mismatch}, {Tracking_smtp_domain_2level_mismatch}, {Tracking_white_helo}, {Tracking_test_seen_ips_negative}, FromAlignment: n
X-KSMG-AntiSpam-Interceptor-Info: scan successful
X-KSMG-AntiSpam-Lua-Profiles: 208499 [Dec 16 2026]
X-KSMG-AntiSpam-Method: none
X-KSMG-AntiSpam-Rate: 0
X-KSMG-AntiSpam-Status: not_detected
X-KSMG-AntiSpam-Version: 6.1.1.29
X-KSMG-AntiVirus: Kaspersky Secure Mail Gateway, version 2.1.1.8310, bases: 2026/12/16 14:20:00 #29121350
X-KSMG-AntiVirus-Status: NotDetected, skipped
X-KSMG-KATA-Status: Not Scanned
X-KSMG-LinksScanning: NotDetected, bases: 2026/12/16 16:22:00
X-KSMG-Message-Action: skipped
X-KSMG-Rule-ID: 5

The host can disconnect before LE feature discovery finishes. This
hcidump shows the advertising reply just before the disconnect.

  < LE Read Remote Used Features (0x2016)
  > Command Status (0x2016) status 0x00 ncmd 1
  < LE Set Advertise Enable (0x200a)
  > Command Complete (0x200a) status 0x00
  < Disconnect handle 16 reason 0x13
  > LE Read Remote Used Features Complete status 0x00 handle 16

Command Status returns a credit while the feature request still
waits for its completion event. The advertising reply matches
sent_cmd, but hci_req_cmd_complete() takes the callback from req_skb
and wakes the feature request too early.

When a reply matches sent_cmd, check HCI_REQ_SKB to see whether the
command carries the synchronous completion callback. If it does not,
leave the event waiter pending. Continue processing command credits
and queued commands.

This change is the improvement of
https://lore.kernel.org/all/20261125130828.18441-2-andreiab9019@gmail.com.

Fixes: 2615fd9a7c25 ("Bluetooth: hci_sync: Fix overwriting request callback")
Signed-off-by: Pavel Shpakovskiy <pashpakovskii@salutedevices.com>
---
 net/bluetooth/hci_event.c | 32 ++++++++++++++++++++++++--------
 1 file changed, 24 insertions(+), 8 deletions(-)

diff --git a/net/bluetooth/hci_event.c b/net/bluetooth/hci_event.c
index 2f5e21ff97529..399eba9bb2612 100644
--- a/net/bluetooth/hci_event.c
+++ b/net/bluetooth/hci_event.c
@@ -4298,6 +4298,20 @@ static u8 hci_cc_func(struct hci_dev *hdev, const struct hci_cc *cc,
 	return cc->func(hdev, data, skb);
 }
 
+/* Check whether a reply can complete the pending request. While the
+ * request waits for an event, another command may use the same opcode.
+ */
+static bool hci_req_cmd_match(struct hci_dev *hdev, u16 opcode)
+{
+	if (READ_ONCE(hdev->req_status) == HCI_REQ_PEND &&
+	    hdev->req_skb && hci_skb_event(hdev->req_skb) &&
+	    hdev->sent_cmd)
+		return hci_skb_opcode(hdev->sent_cmd) != opcode ||
+		       (bt_cb(hdev->sent_cmd)->hci.req_flags & HCI_REQ_SKB);
+
+	return true;
+}
+
 static void hci_cmd_complete_evt(struct hci_dev *hdev, void *data,
 				 struct sk_buff *skb, u16 *opcode, u8 *status,
 				 hci_req_complete_t *req_complete,
@@ -4337,13 +4351,14 @@ static void hci_cmd_complete_evt(struct hci_dev *hdev, void *data,
 
 	handle_cmd_cnt_and_timer(hdev, ev->ncmd);
 
-	hci_req_cmd_complete(hdev, *opcode, *status, req_complete,
-			     req_complete_skb);
-
-	if (hci_dev_test_flag(hdev, HCI_CMD_PENDING)) {
-		bt_dev_err(hdev,
-			   "unexpected event for opcode 0x%4.4x", *opcode);
-		return;
+	if (hci_req_cmd_match(hdev, *opcode)) {
+		hci_req_cmd_complete(hdev, *opcode, *status, req_complete,
+				     req_complete_skb);
+		if (hci_dev_test_flag(hdev, HCI_CMD_PENDING)) {
+			bt_dev_err(hdev, "unexpected event for opcode 0x%4.4x",
+				   *opcode);
+			return;
+		}
 	}
 
 	if (atomic_read(&hdev->cmd_cnt) && !skb_queue_empty(&hdev->cmd_q))
@@ -4457,7 +4472,8 @@ static void hci_cmd_status_evt(struct hci_dev *hdev, void *data,
 	 * (since for this kind of commands there will not be a command
 	 * complete event).
 	 */
-	if (ev->status || (hdev->req_skb && !hci_skb_event(hdev->req_skb))) {
+	if ((ev->status && hci_req_cmd_match(hdev, *opcode)) ||
+	    (hdev->req_skb && !hci_skb_event(hdev->req_skb))) {
 		hci_req_cmd_complete(hdev, *opcode, ev->status, req_complete,
 				     req_complete_skb);
 		if (hci_dev_test_flag(hdev, HCI_CMD_PENDING)) {
-- 
2.43.0

