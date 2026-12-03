Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796330795;
	b=l4dlVMvGssf5h2Gz2WJzW+Buh5jung+x3g2f8zuyCsCkCzXGA+yrpJvgeLqGOI5vjoYX
	 UfSJbF02WqeTTAJydvKi17PKabRYy2llQ48LzIG3ZASec/wzkZPXsgJ1D87qIp/XGrb29
	 JH97YKRqqi02cEOImn8U97DsaSZNBJomhzQWz/GUuMpHAqiCrOAuY3tFZTyst5gyBHd4S
	 w90UW2Nz6MyCzTYWH0o+znkW2+Cd5yBDCZf3+OLZQRuoxrnXIxB6bDZ/kGYNP3Fm0iI57
	 +SAFLLrrSr6Y+l5Q3xnlHPEKmeW/SN2XRhM+vpt/cjEv3DY2NPvqLZedZp3c7bf85Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796330795;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=g3L017bFYuvS5tvN4HV81+HUrVR4ffzIjVYu/NsT+64=;
	b=drPzm1ZSQqPrkVLkK8DS6hdeaFrlIBMIdEVOooW4fOq0w9u5GDlEPVR/s7xGfAuWKxqO
	 ik7x96ZmURIlaJBmmxQUREgw8lmpmQkADVRrv1meK3txBTzxtJDb/XGkxawfq6F8mkM9M
	 G/de4kTo97oXL4INkxC3KZJwfNyHdfHLuoJNmb6PMLTJUnp6uPzT2EgIMnF3ZyJi01obF
	 Qzg9+nYoYZEOQRbXvtB1Ib/Tigp1KUNlTNMrA5HaejZIcedzsIyf7cL6CMVYuoMBIpPG0
	 9iGuTYiRykROrXEm1lGhYyYSJE2je8XfT1l32z2hXnNSpQLyq6Wd1ODF++LYrY9KEig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="FX/tLsxe";
	arc=none smtp.remote-ip=209.85.217.47
Received: from mail-vs1-f47.google.com (mail-vs1-f47.google.com [209.85.217.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9CC4606A332
	for <linux-bluetooth@vger.kernel.org>; Thu,  3 Dec 2026 20:46:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9CC4606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FX/tLsxe
Received: by mail-vs1-f47.google.com with SMTP id ada2fe7eead31-7d2dbe5c4b0so131599137.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 03 Dec 2026 12:46:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796330793; x=1796935593; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=g3L017bFYuvS5tvN4HV81+HUrVR4ffzIjVYu/NsT+64=;
        b=FX/tLsxezvAVpXoeyQY3o42oBeXLElf8neLfk7mUMUO/ugpnyu9YZmG3A8IuRSLVOM
         f4mYbxjfXQ++CmbY/tP1MgqGz3up39BEmxuIS/TkNKODk26I1qF4MYkGOkG4FkmeYEi8
         Onp5ZIJOjfKAuvoxEvIBuyJQdwkX/QSMhMzogu3AkA5Yi3OITQ8QCNM/jw+59F34xmUs
         vbDcBhprIC1x+Z2Ekmcpksz/I5F7z0NyxgHm58MHyImMFrV6d+lDqJxc0/pVUCXbfH+i
         uuFyLY1n3wh4iBjV8CpB0OuseA8lIfd7gZj+JGlCeJsggxK83sX8nrAEz8jyitNU3hTD
         K3iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796330793; x=1796935593;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=g3L017bFYuvS5tvN4HV81+HUrVR4ffzIjVYu/NsT+64=;
        b=Yt/hTQ4oZSiRkFKuP9spT1Q0BTKzzkVF2J7+WEM0Z/QLxxm9HvelZ56hczNR+vYK1T
         s8aMNMb79BXtBDPefL3cgK4WI7mqFt6Re+a3+lvK6qZJhZMz1hSBM6y42X1e5NkowA6s
         6Qz2lefcOgyaMkiCZb9BNSsebymE21kh0ZOwhI1/WfK0adUKZiDOZwQeeR2Aw/w3wgbq
         hn2bBpyOacDLqsvUH/XqV8LJVR8PVlfOrQBVfLpQ17jvxzrS6X3Kx7O9K5UUMWT0bV1H
         S7yuNVOr8ukZ4z8Mrr9tlte3ppmRR8nb031SfFgWeXuB86COM4zkdhf87qwatUobqjWG
         ICMw==
X-Gm-Message-State: APuU4Z9MTjAb/t4Qb2ENZ9zfF4goleGkkmZ8e8hUF2eTpbdEIds4ZqOV
	u+mJmLpI52Y6OlQ6V/IHVrTxhYNZKGvIYRKr83RAhCs2ZKprJkziBs2NX23GxsaC
X-Gm-Gg: AZFdTZfn+80gtzqfiQMuCG+GGUAXAXvAmp+Zr37bquZ/LxCQfTfLMaBouj2vH2v+FOd
	BlG+WCseXErxJ9FzsYNI7VH5/LxFSsID1biusu8cnSvCKJdemsjR+qNUox35B7YnewVgtDhcBVM
	armHZT6tvkKXybCBQWY1idf+mpcIWKUtGxB7xRKsWdm9x+iAwlBzUQj9Npvrx+i94qcEo5yat9/
	aDwUdAooXtTp5BrZ2VCrdGxL1b1EG4xt+p4m8OHJgBkZOgJiqlICKHzxf0FS0h8dwpK/h1FnxyS
	uGRV9M2P9jp9/vsJcfmV+IsDuVUkDT2oIbrsUUPs4oa0ilBg6N4PRmxtdReS3Z+u+6Kcd+gQ5yR
	HzxxEE0WpxZnGEFaWQIvBi7LZ09mp8DFjoyEOv2TvMpAqzjl2khlQTjaQd7qCAzlrKfEc2w+BKk
	BJmFAHSNa/PFq1F5Tz5Ei2TjPe4XPjfalz+UIl5C67AIlhzTXxE7Lhe+DrjSSX0zm8vufZ4tbDL
	IrusYEaOeDC6bfiHZwXhkk4cGSDIlvZQ8V9wYesLn8TxOiD+AAzjvzOxRvbccfu4W1o13MaUgTb
	Z3g1IIP8THJwMe+UycqOcIWKxTgRzWzRm+Q94ge1DscExCgshKohzJVQPcdPSAO/+j6gxStegMn
	q0UsOxsRa2mnArZZJQAVsuuWdYA1TaOpLGPk35A6yPxe8jzklEdqnWm8=
X-Received: by 2002:a05:6102:c4b:b0:7cc:174b:f7bc with SMTP id ada2fe7eead31-7d7397267a8mr33572444137.15.1796330792715;
        Thu, 03 Dec 2026 12:46:32 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dae96e9d30sm36741137.6.2026.12.03.12.46.31
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 12:46:32 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v18 2/2] Bluetooth: L2CAP: Keep credits from completing security upgrades
Date: Thu,  3 Dec 2026 15:46:20 -0500
Message-ID: <20261203204620.930964-3-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203204620.930964-1-luiz.dentz@gmail.com>
References: <20261203204620.930964-1-luiz.dentz@gmail.com>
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

From: Kyle Pepper <cochcoder@proton.me>

A credit indication can drain queued CoC data and clear socket suspension
while BT_SECURITY is waiting for stronger security. Keep the request
pending until the required security level is met.

Fixes: fad5fc89594d ("Bluetooth: Add LE flow control discipline")
Signed-off-by: Kyle Pepper <cochcoder@proton.me>
Assisted-by: OpenCode:claude-opus-5.5
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
---
 include/net/bluetooth/l2cap.h | 13 +++++++++++
 net/bluetooth/l2cap_core.c    | 43 +++++++++++++++++++++++++++++++----
 net/bluetooth/l2cap_sock.c    | 32 +++++++++++++++++++++++---
 3 files changed, 80 insertions(+), 8 deletions(-)

diff --git a/include/net/bluetooth/l2cap.h b/include/net/bluetooth/l2cap.h
index 28a2c0f4eff8..70b01aaaa975 100644
--- a/include/net/bluetooth/l2cap.h
+++ b/include/net/bluetooth/l2cap.h
@@ -907,6 +907,17 @@ static inline bool l2cap_clear_timer(struct l2cap_chan *chan,
 		msecs_to_jiffies(L2CAP_DEFAULT_ACK_TO));
 #define __clear_ack_timer(c) l2cap_clear_timer(c, &c->ack_timer)
 
+/* An established credit based channel waiting for a security upgrade
+ * requested with BT_SECURITY.
+ */
+static inline bool l2cap_chan_security_pending(struct l2cap_chan *chan)
+{
+	return chan->state == BT_CONFIG &&
+	       test_bit(FLAG_PENDING_SECURITY, &chan->flags) &&
+	       (chan->mode == L2CAP_MODE_LE_FLOWCTL ||
+		chan->mode == L2CAP_MODE_EXT_FLOWCTL);
+}
+
 static inline int __seq_offset(struct l2cap_chan *chan, __u16 seq1, __u16 seq2)
 {
 	if (seq1 >= seq2)
@@ -1004,6 +1015,8 @@ int l2cap_chan_send(struct l2cap_chan *chan, struct msghdr *msg, size_t len,
 		    const struct sockcm_cookie *sockc);
 void l2cap_chan_busy(struct l2cap_chan *chan, int busy);
 void l2cap_chan_rx_avail(struct l2cap_chan *chan, ssize_t rx_avail);
+bool l2cap_chan_security_resume(struct l2cap_chan *chan);
+bool l2cap_chan_ecred_rsp_pending(struct l2cap_chan *chan);
 void l2cap_chan_req_mic_len(struct l2cap_chan *chan, struct hci_conn *hcon);
 int l2cap_chan_check_security(struct l2cap_chan *chan, bool initiator);
 void l2cap_chan_set_defaults(struct l2cap_chan *chan, struct l2cap_chan *pchan);
diff --git a/net/bluetooth/l2cap_core.c b/net/bluetooth/l2cap_core.c
index 5811c3791993..06c4a3f008db 100644
--- a/net/bluetooth/l2cap_core.c
+++ b/net/bluetooth/l2cap_core.c
@@ -870,7 +870,7 @@ static void l2cap_chan_connect_reject(struct l2cap_chan *chan)
  * response has not been sent yet, which is only sent once all of its channels
  * are authorized or refused and has to include all of them.
  */
-static bool l2cap_chan_ecred_rsp_pending(struct l2cap_chan *chan)
+bool l2cap_chan_ecred_rsp_pending(struct l2cap_chan *chan)
 {
 	return chan->mode == L2CAP_MODE_EXT_FLOWCTL &&
 	       test_bit(FLAG_DEFER_SETUP, &chan->flags) &&
@@ -2751,6 +2751,10 @@ static void l2cap_le_flowctl_send(struct l2cap_chan *chan)
 
 	BT_DBG("chan %p", chan);
 
+	/* Hold the data while a security upgrade is pending */
+	if (chan->state != BT_CONNECTED)
+		return;
+
 	while (chan->tx_credits && !skb_queue_empty(&chan->tx_q)) {
 		l2cap_do_send(chan, skb_dequeue(&chan->tx_q));
 		chan->tx_credits--;
@@ -2819,7 +2823,11 @@ int l2cap_chan_send(struct l2cap_chan *chan, struct msghdr *msg, size_t len,
 
 		err = l2cap_segment_le_sdu(chan, &seg_queue, msg, len);
 
-		if (chan->state != BT_CONNECTED) {
+		/* Data queued while a security upgrade is pending is held
+		 * by l2cap_le_flowctl_send() until it completes.
+		 */
+		if (chan->state != BT_CONNECTED &&
+		    !l2cap_chan_security_pending(chan)) {
 			__skb_queue_purge(&seg_queue);
 			err = -ENOTCONN;
 		}
@@ -7377,6 +7385,21 @@ void l2cap_chan_rx_avail(struct l2cap_chan *chan, ssize_t rx_avail)
 		l2cap_chan_le_send_credits(chan);
 }
 
+/* Complete a pending security upgrade of a credit based channel once it is
+ * met: send the data held meanwhile and the credits not returned. Returns
+ * true if there are credits left so the caller should resume the channel.
+ */
+bool l2cap_chan_security_resume(struct l2cap_chan *chan)
+{
+	clear_bit(FLAG_PENDING_SECURITY, &chan->flags);
+	chan->state = BT_CONNECTED;
+
+	l2cap_le_flowctl_send(chan);
+	l2cap_chan_le_send_credits(chan);
+
+	return chan->tx_credits;
+}
+
 static int l2cap_ecred_recv(struct l2cap_chan *chan, struct sk_buff *skb)
 {
 	int err;
@@ -7551,7 +7574,10 @@ static void l2cap_data_channel(struct l2cap_conn *conn, u16 cid,
 	if (chan->chan_type == L2CAP_CHAN_FIXED)
 		l2cap_chan_ready(chan);
 
-	if (chan->state != BT_CONNECTED)
+	/* The peer may keep sending while a security upgrade requested on an
+	 * established credit based channel is pending.
+	 */
+	if (chan->state != BT_CONNECTED && !l2cap_chan_security_pending(chan))
 		goto drop;
 
 	switch (chan->mode) {
@@ -8382,8 +8408,15 @@ static void l2cap_security_cfm(struct hci_conn *hcon, u8 status, u8 encrypt)
 			/* Don't resume a channel the link is not secure enough
 			 * for, l2cap_check_encryption() deals with it.
 			 */
-			if (!unmet)
-				chan->ops->resume(chan);
+			if (!unmet) {
+				if (!l2cap_chan_security_pending(chan))
+					chan->ops->resume(chan);
+				else if (l2cap_chan_security_resume(chan))
+					chan->ops->resume(chan);
+				else
+					chan->ops->suspend(chan);
+			}
+
 			l2cap_check_encryption(chan, encrypt);
 			l2cap_chan_unlock(chan);
 			continue;
diff --git a/net/bluetooth/l2cap_sock.c b/net/bluetooth/l2cap_sock.c
index 4e7787ec033c..05e507b6e755 100644
--- a/net/bluetooth/l2cap_sock.c
+++ b/net/bluetooth/l2cap_sock.c
@@ -1029,10 +1029,36 @@ static int l2cap_sock_setsockopt(struct socket *sock, int level, int optname,
 			    test_bit(BT_SK_DEFER_SETUP, &bt_sk(sk)->flags)) ||
 			   sk->sk_state == BT_CONNECTED) {
 			l2cap_sock_set_sec_level(chan, sec.level);
-			if (!l2cap_chan_check_security(chan, true))
+			if (!l2cap_chan_check_security(chan, true)) {
 				set_bit(BT_SK_SUSPEND, &bt_sk(sk)->flags);
-			else
+
+				/* Like ATT, an established credit based channel
+				 * is not ready until the upgrade completes, so
+				 * credits and data don't resume it early. The
+				 * socket stays connected so senders block on
+				 * BT_SK_SUSPEND instead of failing. An Enhanced
+				 * Credit Based channel whose response has not
+				 * been sent is not established yet.
+				 */
+				if (chan->state == BT_CONNECTED &&
+				    (chan->mode == L2CAP_MODE_LE_FLOWCTL ||
+				     chan->mode == L2CAP_MODE_EXT_FLOWCTL) &&
+				    !l2cap_chan_ecred_rsp_pending(chan)) {
+					set_bit(FLAG_PENDING_SECURITY,
+						&chan->flags);
+					chan->state = BT_CONFIG;
+				}
+			} else if (l2cap_chan_security_pending(chan)) {
+				/* A level the link already meets was set while
+				 * an upgrade was pending.
+				 */
+				if (l2cap_chan_security_resume(chan))
+					clear_bit(BT_SK_SUSPEND,
+						  &bt_sk(sk)->flags);
+				sk->sk_state_change(sk);
+			} else {
 				sk->sk_state_change(sk);
+			}
 		} else {
 			err = -EINVAL;
 		}
@@ -1894,7 +1920,7 @@ static struct sk_buff *l2cap_sock_alloc_skb_cb(struct l2cap_chan *chan,
 	/* Channel lock is released before requesting new skb and then
 	 * reacquired thus we need to recheck channel state.
 	 */
-	if (chan->state != BT_CONNECTED) {
+	if (chan->state != BT_CONNECTED && !l2cap_chan_security_pending(chan)) {
 		kfree_skb(skb);
 		return ERR_PTR(-ENOTCONN);
 	}
-- 
2.56.1

