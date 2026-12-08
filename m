Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796711531;
	b=zXbJ1P1p2P+wUxLzG81Kkr14M+rfDoZc4vKYkQX6pX/HCw6qfMAon2kRCvnzeMCXVBBE
	 AGZacP1RWLhF3P/7NvGqhO6qKw23Z1HH9dbIhXxpU7RrKee2z9lAxwEys4ppXzMMXE2V5
	 l3jzWrcogSqHMTe67n1ZmZS7LFyzspOJA28SXoIXxoGFdKefBn/Q0uoIk2N1HOoC766LK
	 GCIIdz6PcV/AwWSsRqnM0iLRNGS9brEEXfcEkJ0Y7IlehcfxTqZBx0l/zmd3M68eQVHco
	 BQKCCuTtj3QsJoMdC3z2Yw03eUG5dQdldfakk8Sgf0m+NKqXtj48ZCmfOvVbbB/0zJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711531;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/eRy9W8yJkRAoxg+L4nz9IR854GO2maEnjHd0AESylI=;
	b=jCu4eq8rDwZ/yiDyp5WTZ4nsg93e7lHM4sFjGmRdfZpaoRvuys2rfio7ycbR8XFajFDk
	 vmAXlW+RzaYoys/z3TiEawmsSRdzzU/0Yc5aFC4Sxn2Q2dCFxvkXUW9YiemZv7Tx7GYoZ
	 oL2YZxRCT2VJmbsGoKcPGdg6KQwLjvaJebwSeb36+xxo7cEYxiszEKr2lvR2MQzSLmom3
	 R7js472A/WCyYF1uQ2pALAWCxh5+EpoYMbP9ncEnH7h55CKyP8reDWzILFSQ4S3DRpywC
	 jMq85FVY1hCq+nCsZXY9m24Pcm5mUaJCYlqzhDfG4Rt0WcGWU4A+0VEEFQTdMyMfR7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JGXIc6R7;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6263C606A32F
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 06:32:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6263C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JGXIc6R7
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b567ae3c66so1923517a91.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 07 Dec 2026 22:32:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796711529; x=1797316329; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/eRy9W8yJkRAoxg+L4nz9IR854GO2maEnjHd0AESylI=;
        b=JGXIc6R70A06ZagX9DGcKOsQyWrwBEFvpYqo3v6+1zNckxLfqCQDrgHJk9yTiOi9ab
         ztD1EfPEtNEchgGJbvznACWy5yTRy1rEBlFkTQJwzEua552kmWwpEKwbgd7oD056kp+J
         SZGe6eIMi0Z9mlW0/5mv+mjXWRAbuoNNTQjyJ17sH5ASnvV1O24AFn8l2t08rXa1J+Y5
         4RtNhZcBbjNdqRh4btSu5m/tKrhRRZxHVR/DwyjBkfHTIEkCCUhZogj/PUiCNcJ4kqUU
         07VslC2xQGSlNqvOyjYbhr+9ok18S0lD9pEQREeiw5Ds3pp5EAQn/6aXgSimRNFoBEBM
         TcbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796711529; x=1797316329;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/eRy9W8yJkRAoxg+L4nz9IR854GO2maEnjHd0AESylI=;
        b=NQBQ1zsbt3qhiu1Um9TuX5jpedd6yL2f/d7VEN8NC65ftpSHkv66jX+vqJYYbsyCme
         Myv5zrnuZ7XbWJAQxkiKFVJRK1AmERejLbXkMx7gS+6467ksbjwnYjbd9oAGw45FAfcu
         qXGEoB2Uw9CQNnGKcnP3W2wSm3YUZo7keT/t09Tkoz5fEZIKykSBWZZkj6V7CocCd8g2
         WQcNC7OqgGctmAnkr3bwQ2Y3CwzDk9ZB72TZdq3FCsSvi5ndPI8EDU/XqESZqL7lsjw3
         SM/Z57M6G1ozpUYmQMV/WdeeTBbhJuFKd1vOZ8rXY4b7AqFRDccugGDLAlTd9GRPdFvf
         I+Mg==
X-Forwarded-Encrypted: i=1; AL+hErFp860PRKstjrfXqRIIRXgVQMHhhpY76OV2c08REoakQO187mxXNLdKskOFdMZAH65jVaesOtCHyxHVxCcyRTs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZfDgrxBiIKLd8zyXMmbo14BZ4iKgC9kROepNlXeLLEjjzxUpo
	Jjmtd/LAwmSs0mBdx4bylmDzoGIOgYKzoTVIrIovyKtuVnHn+Hu4xRmG
X-Gm-Gg: AZFdTZcBvXU3JFp7Wl5hVBM7slG0H79FSGkzKFxxy5P94sLkYzqncnKKScNHp5EUc+M
	+UP3pK0rJNwBuz/hrOx751328tsFR1blveSNgDOQqdgleEktoOzQMcD+8zM/r01Gi9CQKKBeh4Q
	R9zkqt3C+mhoN1AH7xG1yu3I6+Z7UXKisjEHyMzRS4taZDm6LlidkQeSwd7MR9bIlRwjyXEm6QM
	UIQ5j11aZKiWMYKujN0Q+BjtMi4C6R5l1GemAwRjnnD7JKpo29WycM6t+xjEBKEMYNVKv610CjH
	HotjEHTXw5xKMXRxpVYLHY7EvcSUNCbHUfRajlWvNaTwC11u+J5quwemhFOJ09/HnK7vr1+jZvh
	NVtMneX3gjJLsFztTBxiXiCoEtQgoSImDaTK81PgHa8L8cSTujeHSZXsLmllK2MeQVcB+DlxRIQ
	wjN3HkVEpGQf/RREVTttFxuWW9kUCfebmOelcYExfuIMrwCA406AVcjhRdltly+wklT7Dm1d1p9
	JgmQ5crORORjeriHXaWVimQXHCxw9z07Yfra2IwT1AAvtvqBPzblJNCz7zhtSe1EIyDFXG67fpW
	JInTmeyCWjyvdh0wvaFLTVbah5fpOL0zw8LQDcnkZOlSQAkO16dRVpRE75dbgSPsHftX
X-Received: by 2002:a17:90b:3807:b0:3b5:32db:11b with SMTP id 98e67ed59e1d1-3b5e0658b61mr12563802a91.22.1796711529529;
        Mon, 07 Dec 2026 22:32:09 -0800 (PST)
Received: from G7XWH7K1F3.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bcfca7dsm2585574a91.1.2026.12.07.22.32.05
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 22:32:09 -0800 (PST)
From: Zhao Li <enderaoelyther@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Mat Martineau <martineau@kernel.org>,
	Gustavo Padovan <gustavo@padovan.org>,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Zhao Li <enderaoelyther@gmail.com>
Subject: [PATCH 1/3] Bluetooth: L2CAP: preserve queued frame FCS format
Date: Tue,  8 Dec 2026 14:31:39 +0800
Message-ID: <20261208063141.40033-2-enderaoelyther@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208063141.40033-1-enderaoelyther@gmail.com>
References: <20261208063141.40033-1-enderaoelyther@gmail.com>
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

l2cap_segment_sdu() sizes the PDUs of an SDU from chan->fcs, and
l2cap_create_iframe_pdu() reads chan->fcs again for each frame: before
the allocation to reserve room for the FCS, and after it to record the
format in the skb control block. The allocation drops the channel lock.
A reconfiguration of the connected channel can change chan->fcs in that
window: l2cap_build_conf_req() and l2cap_parse_conf_rsp() can clear it
while the exchange is in progress, and set_default_fcs() recomputes it
when the exchange completes. The channel stays connected throughout, so
the state check after the allocation passes. Any frame, even the only
frame of an SDU, can then be sized for one format and recorded with the
other.

The ERTM and Streaming send paths and the ERTM resend path also consult
the live channel setting instead of the format recorded for the queued
frame. A change while data is queued can therefore append past the
reserved tailroom or rewrite payload bytes as an FCS.

The other parameters a reconfiguration can change do not alter a frame
this way: the outgoing MTU and the MPS are read once per SDU, and the
mode and the header format cannot change on a connected channel. Read
the FCS setting once per SDU as well: snapshot it before segmenting, use
it to size and construct every frame, store it in the skb control block,
and consult the stored setting for every send.

Fixes: 18a48e76640c ("Bluetooth: Refactor l2cap_ertm_send")
Cc: stable@vger.kernel.org
Signed-off-by: Zhao Li <enderaoelyther@gmail.com>
---
Tested in QEMU with a test hook (ERTM FCS switch before resend); no new
W=1, sparse or smatch warnings.

5.10.y and 5.15.y still wrap the BR/EDR payload clamp in
l2cap_segment_sdu() in "if (!chan->hs_hcon)", which e7b02296fb40
("Bluetooth: Remove BT_HS", v6.9-rc1) removed, so the context of that
hunk differs there; 6.1.y and newer take the patch as is.

AI assistance was used.

 net/bluetooth/l2cap_core.c | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/net/bluetooth/l2cap_core.c b/net/bluetooth/l2cap_core.c
index 09ff323943e8..1a8926db5ef0 100644
--- a/net/bluetooth/l2cap_core.c
+++ b/net/bluetooth/l2cap_core.c
@@ -2145,7 +2145,7 @@ static void l2cap_streaming_send(struct l2cap_chan *chan,
 
 		__pack_control(chan, control, skb);
 
-		if (chan->fcs == L2CAP_FCS_CRC16) {
+		if (control->fcs) {
 			u16 fcs = crc16(0, (u8 *) skb->data, skb->len);
 			put_unaligned_le16(fcs, skb_put(skb, L2CAP_FCS_SIZE));
 		}
@@ -2191,7 +2191,7 @@ static int l2cap_ertm_send(struct l2cap_chan *chan)
 
 		__pack_control(chan, control, skb);
 
-		if (chan->fcs == L2CAP_FCS_CRC16) {
+		if (control->fcs) {
 			u16 fcs = crc16(0, (u8 *) skb->data, skb->len);
 			put_unaligned_le16(fcs, skb_put(skb, L2CAP_FCS_SIZE));
 		}
@@ -2289,7 +2289,7 @@ static void l2cap_ertm_resend(struct l2cap_chan *chan)
 		}
 
 		/* Update FCS */
-		if (chan->fcs == L2CAP_FCS_CRC16) {
+		if (control.fcs) {
 			u16 fcs = crc16(0, (u8 *) tx_skb->data,
 					tx_skb->len - L2CAP_FCS_SIZE);
 			put_unaligned_le16(fcs, skb_tail_pointer(tx_skb) -
@@ -2505,7 +2505,7 @@ static struct sk_buff *l2cap_create_basic_pdu(struct l2cap_chan *chan,
 
 static struct sk_buff *l2cap_create_iframe_pdu(struct l2cap_chan *chan,
 					       struct msghdr *msg, size_t len,
-					       u16 sdulen)
+					       u16 sdulen, bool fcs)
 {
 	struct l2cap_conn *conn = chan->conn;
 	struct sk_buff *skb;
@@ -2522,7 +2522,7 @@ static struct sk_buff *l2cap_create_iframe_pdu(struct l2cap_chan *chan,
 	if (sdulen)
 		hlen += L2CAP_SDULEN_SIZE;
 
-	if (chan->fcs == L2CAP_FCS_CRC16)
+	if (fcs)
 		hlen += L2CAP_FCS_SIZE;
 
 	count = min_t(unsigned int, (conn->mtu - hlen), len);
@@ -2552,7 +2552,7 @@ static struct sk_buff *l2cap_create_iframe_pdu(struct l2cap_chan *chan,
 		return ERR_PTR(err);
 	}
 
-	bt_cb(skb)->l2cap.fcs = chan->fcs;
+	bt_cb(skb)->l2cap.fcs = fcs;
 	bt_cb(skb)->l2cap.retries = 0;
 	return skb;
 }
@@ -2564,6 +2564,7 @@ static int l2cap_segment_sdu(struct l2cap_chan *chan,
 	struct sk_buff *skb;
 	u16 sdu_len;
 	size_t pdu_len;
+	bool fcs = chan->fcs == L2CAP_FCS_CRC16;
 	u8 sar;
 
 	BT_DBG("chan %p, msg %p, len %zu", chan, msg, len);
@@ -2580,7 +2581,7 @@ static int l2cap_segment_sdu(struct l2cap_chan *chan,
 	pdu_len = min_t(size_t, pdu_len, L2CAP_BREDR_MAX_PAYLOAD);
 
 	/* Adjust for largest possible L2CAP overhead. */
-	if (chan->fcs)
+	if (fcs)
 		pdu_len -= L2CAP_FCS_SIZE;
 
 	pdu_len -= __ertm_hdr_size(chan);
@@ -2601,7 +2602,7 @@ static int l2cap_segment_sdu(struct l2cap_chan *chan,
 	}
 
 	while (len > 0) {
-		skb = l2cap_create_iframe_pdu(chan, msg, pdu_len, sdu_len);
+		skb = l2cap_create_iframe_pdu(chan, msg, pdu_len, sdu_len, fcs);
 
 		if (IS_ERR(skb)) {
 			__skb_queue_purge(seg_queue);
-- 
2.56.1

