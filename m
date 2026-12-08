Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749166;
	b=RkUn4mxGwVFk0Ac2COpqfX+odzI1FnZlRle7g3b7naGO7QzuK1uk2B409mT/0SLws9C6
	 g6m8BlTF3mOVdIj57lqRFOlKM0BRC9EMgjG/cjxZTVvNVgv7lAi75cOpoqPWAqxD5YhIU
	 +VVODWAjm2PfXGrsPRQNzRFiGz+/YHMINtb6dLBIWM+eELaPQEWDmU6kKzHWsdTKPYOXs
	 ImEWVCMtO990fuwfkTVxoumlpyS45mENTvWiGsXg4nY7Ud9u171fsSseg3gfKueqvgdMk
	 75vLCapidPEd8nvRUBIchZa869Geq7281sQmkw1T3ClM6eJ9TCYCruzsxp9nOkDOP4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zXz24hAu1cy4BerdHdfnwUz/AFFjE6UeNXmNkwm/DwU=;
	b=mP+B/f+lUCkmVzOjV6dLk3q8g1c1ofpFXAjXHxleEvWe0SrWbhk1yBGQ6VoYbfYe/gWc
	 wbYdgEZBhLtu9A1dbP0AGstdgsPdteri8TvH0ZvnFV8DdXlYwvPyQzQ5i080L6DSBUKs4
	 GnTtqHtVd8gb/GqFpFgq/7D2oQu4QSnDNK/jOpHd2jFTSr/iVYAGemh/yR23cDSsXZaoY
	 LuwsI3inDCPSgEL90vvSGU2U9POuqqKwynUEDmHqNIKt9jqe5NUJhCZsarRmRX3YArCZZ
	 wCSUItl32oEjmBp3/krH60MSaN9FvHmaW31KOtrohgc7qGiGjZn8KnOrS/XynY4wjQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=USytBPSa;
	arc=none smtp.remote-ip=209.85.217.43
Received: from mail-vs1-f43.google.com (mail-vs1-f43.google.com [209.85.217.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04381606A335
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 16:59:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04381606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=USytBPSa
Received: by mail-vs1-f43.google.com with SMTP id ada2fe7eead31-7db2037c561so1133400137.0
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 08:59:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796749165; x=1797353965; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=zXz24hAu1cy4BerdHdfnwUz/AFFjE6UeNXmNkwm/DwU=;
        b=USytBPSaG2oK5/9QflCp0FPuWnwN0N87cRALMQ8Zk7h1XOSufO7xdtPVLgLJUbm9jN
         aM0XQN1kHpHkBVJ+icxZwuAixl5WygHMkWvE2gAZcWtg9BfV4UoRFC/OwX/wFCSg++aa
         CqlthBGAas2MRxohp09cK9xpsFqIdtcoQzh+ofZ2VHhboTE+6oOQPcpIyn/UPLTQPMzM
         wuljh/pm+5jSPJXhV7v5VQqCLJC/qr9sBuP/KZMu9SxVUA5kaiJCNXY/xb/Bgue4KO+p
         D/l1SpyWLOvEo1OEC9kVQOl8hFDzOeakNGPygA7t4ScxhIpZGxzGdySZ1TCDaTwBvdXo
         lC/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796749165; x=1797353965;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=zXz24hAu1cy4BerdHdfnwUz/AFFjE6UeNXmNkwm/DwU=;
        b=YWE4pLdyX7XNDtxHMaoNkYGXAMU2p+4HOg/xuNKg5aMmfyb91mJv9GfFFwqc+xEX9K
         JsdGErfq8MNkDeKx3PqfBE69i/DQvWo6kTOOkzgV/0rGkr2L4gT3ACdJjaRm4Ig+2oto
         z9DRNwH4R1JC/CadqugDEpjF7KIy8Yyg87ApNEWWzqu6EUh+wxFdJaQZGrJmjE7qIixx
         Pv7h+Ja1N6w4UrmBBrnCar2QzpaAIDorsvCpWyFPDowkCX6hF5jCz8Liiv+boODVTf8c
         mPmEVfIey3eUfKj1LPE2T3+y79u1jvzj6xTPNOcbolnLFd/+LA+wqA1+7+f21714JeOj
         5r3g==
X-Gm-Message-State: AB4q+uFOpZZNA2T6oesWZ0rQRH2fTUPHFVvEqgvyij9kB/8vFt1oXM2a
	yLP2DCydjrtEP5BVXtjcesjV6qQNUDH3WE0D0kr0QO1IDVY01aqMnvCW78hu5NB8
X-Gm-Gg: AZFdTZd1qIpGeWK64rfyeG/26BfabICNc7AiYXs7+kkdgLRgnDAKKqC4R7kYhQ8281c
	A+Vj6U8m0Mi69cs1K0ofu65035JaqtTQNhXxyu5dMIgeHp7MOV171Xx4XqFSw28aVgv8uoJRel0
	dK4yYdD8vxBBBPs8+qtEsiQVhC+bc4TpxWvbmI7V6dUx8fjgu6BRvW3j65gnJM7iA7HcD9os/7o
	w7jOaYUw4/rdtILVpoZSYJReAnymMmfeMjhO3hoDf4feT9BlMyI247gLP+B4mNbcTRL177wuPsB
	KrK4z5CYg0yyT0FZwJM9BNAwdZLZ7Qld0eJYtAOvwRYAo8Xm15BNmF7Y4+n9Oeo9xPC5LIqZfMm
	JIX83KVP6zOsJBgY9YfmYAiUk2hm4UBirwywDPFZktJwYjWWHs+1zzDxqaZzKEAdo7MhfWs4Vlm
	lLA8qMEJk0zGPhSOAE0Ann3AsUlekpPneffK+tZv4qWBG0hbzPPAiEdvUQxraDjvG85858o7z4Q
	niFRgL7+Ouh7OlWkQPN1RcRIeP2rB1yPic2Jad0s107e6t+lXJZmmdEP/TDAUY3NC+trtw03Zpx
	a3BeBuGHYqWkBEELz1xrvQ9beCphZUgtwdKb6xkrpANO1lJ2mNpu9iZOPVPNI+CIE5b/yK3iTup
	9gklBvZhpQD1Iax8ZNMu1jBECR2t1sDDYPv0S48N7HbifTJxlE9rlKEA=
X-Received: by 2002:a05:6102:548f:b0:7db:320c:8f3a with SMTP id ada2fe7eead31-7db320cabdfmr2759145137.27.1796749164772;
        Tue, 08 Dec 2026 08:59:24 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-99f22db0424sm6954009241.3.2026.12.08.08.59.24
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:59:24 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v22 2/2] Bluetooth: L2CAP: Keep credits from completing security upgrades
Date: Tue,  8 Dec 2026 11:59:13 -0500
Message-ID: <20261208165913.2736018-3-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208165913.2736018-1-luiz.dentz@gmail.com>
References: <20261208165913.2736018-1-luiz.dentz@gmail.com>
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
 include/net/bluetooth/l2cap.h | 14 +++++++
 net/bluetooth/l2cap_core.c    | 77 +++++++++++++++++++++++++++++++----
 net/bluetooth/l2cap_sock.c    | 38 +++++++++++++++--
 3 files changed, 118 insertions(+), 11 deletions(-)

diff --git a/include/net/bluetooth/l2cap.h b/include/net/bluetooth/l2cap.h
index 28a2c0f4eff8..627b8c1f342f 100644
--- a/include/net/bluetooth/l2cap.h
+++ b/include/net/bluetooth/l2cap.h
@@ -907,6 +907,18 @@ static inline bool l2cap_clear_timer(struct l2cap_chan *chan,
 		msecs_to_jiffies(L2CAP_DEFAULT_ACK_TO));
 #define __clear_ack_timer(c) l2cap_clear_timer(c, &c->ack_timer)
 
+/* An established credit based channel waiting for a security upgrade
+ * requested with BT_SECURITY.
+ */
+static inline bool l2cap_chan_security_pending(struct l2cap_chan *chan)
+{
+	return chan->state == BT_CONFIG &&
+	       chan->chan_type == L2CAP_CHAN_CONN_ORIENTED &&
+	       test_bit(FLAG_PENDING_SECURITY, &chan->flags) &&
+	       (chan->mode == L2CAP_MODE_LE_FLOWCTL ||
+		chan->mode == L2CAP_MODE_EXT_FLOWCTL);
+}
+
 static inline int __seq_offset(struct l2cap_chan *chan, __u16 seq1, __u16 seq2)
 {
 	if (seq1 >= seq2)
@@ -1004,6 +1016,8 @@ int l2cap_chan_send(struct l2cap_chan *chan, struct msghdr *msg, size_t len,
 		    const struct sockcm_cookie *sockc);
 void l2cap_chan_busy(struct l2cap_chan *chan, int busy);
 void l2cap_chan_rx_avail(struct l2cap_chan *chan, ssize_t rx_avail);
+bool l2cap_chan_security_resume(struct l2cap_chan *chan);
+bool l2cap_chan_ecred_rsp_pending(struct l2cap_chan *chan);
 void l2cap_chan_req_mic_len(struct l2cap_chan *chan, struct hci_conn *hcon);
 int l2cap_chan_check_security(struct l2cap_chan *chan, bool initiator);
 void l2cap_chan_set_defaults(struct l2cap_chan *chan, struct l2cap_chan *pchan);
diff --git a/net/bluetooth/l2cap_core.c b/net/bluetooth/l2cap_core.c
index 6d1f56ff8059..aee58d7c3dc7 100644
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
@@ -4096,6 +4104,13 @@ static void l2cap_ecred_list_defer(struct l2cap_chan *chan, void *data)
 	if (*result || test_bit(FLAG_ECRED_CONN_REQ_SENT, &chan->flags))
 		return;
 
+	/* Only the deferred channels whose response has not been sent can
+	 * be pending with the same ident, established ones, e.g. waiting for
+	 * a security upgrade, are not.
+	 */
+	if (!l2cap_chan_ecred_rsp_pending(chan))
+		return;
+
 	switch (chan->state) {
 	case BT_CONNECT2:
 		/* If channel still pending accept add to result */
@@ -4179,10 +4194,12 @@ static void l2cap_ecred_rsp_defer(struct l2cap_chan *chan, void *data)
 		return;
 
 	/* Check if channel for outgoing connection or if it wasn't deferred
-	 * since in those cases it must be skipped.
+	 * since in those cases it must be skipped. FLAG_DEFER_SETUP is only
+	 * cleared under the channel lock, so BT_SECURITY can't move it to
+	 * BT_CONFIG after seeing its response still pending.
 	 */
 	if (test_bit(FLAG_ECRED_CONN_REQ_SENT, &chan->flags) ||
-	    !test_and_clear_bit(FLAG_DEFER_SETUP, &chan->flags))
+	    !test_bit(FLAG_DEFER_SETUP, &chan->flags))
 		return;
 
 	lockdep_assert_held(&rsp->locked_chan->lock);
@@ -4201,6 +4218,9 @@ static void l2cap_ecred_rsp_defer(struct l2cap_chan *chan, void *data)
 	lockdep_assert_held(&chan->lock);
 	lockdep_assert_held(&chan->conn->lock);
 
+	if (!test_and_clear_bit(FLAG_DEFER_SETUP, &chan->flags))
+		goto done;
+
 	/* Reset ident so only one response is sent */
 	chan->ident = 0;
 
@@ -7379,6 +7399,21 @@ void l2cap_chan_rx_avail(struct l2cap_chan *chan, ssize_t rx_avail)
 		l2cap_chan_le_send_credits(chan);
 }
 
+/* Complete a pending security upgrade of a credit based channel once it is
+ * met: send the data held meanwhile and the credits not returned. Returns
+ * true if there are credits left so the caller should resume the channel.
+ */
+bool l2cap_chan_security_resume(struct l2cap_chan *chan)
+{
+	chan->state = BT_CONNECTED;
+	clear_bit(FLAG_PENDING_SECURITY, &chan->flags);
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
@@ -7553,7 +7588,10 @@ static void l2cap_data_channel(struct l2cap_conn *conn, u16 cid,
 	if (chan->chan_type == L2CAP_CHAN_FIXED)
 		l2cap_chan_ready(chan);
 
-	if (chan->state != BT_CONNECTED)
+	/* The peer may keep sending while a security upgrade requested on an
+	 * established credit based channel is pending.
+	 */
+	if (chan->state != BT_CONNECTED && !l2cap_chan_security_pending(chan))
 		goto drop;
 
 	switch (chan->mode) {
@@ -7820,6 +7858,8 @@ int l2cap_chan_connect(struct l2cap_chan *chan, __le16 psm, u16 cid,
 	struct l2cap_conn *conn;
 	struct hci_conn *hcon;
 	struct hci_dev *hdev;
+	bool pending;
+	int state;
 	int err;
 
 	BT_DBG("%pMR -> %pMR (type %u) psm 0x%4.4x mode 0x%2.2x", &chan->src,
@@ -7868,10 +7908,24 @@ int l2cap_chan_connect(struct l2cap_chan *chan, __le16 psm, u16 cid,
 		goto done;
 	}
 
-	switch (chan->state) {
+	/* Serialize with BT_SECURITY moving an established channel to and
+	 * from BT_CONFIG while a security upgrade is pending.
+	 */
+	l2cap_chan_lock(chan);
+	state = chan->state;
+	pending = l2cap_chan_security_pending(chan);
+	l2cap_chan_unlock(chan);
+
+	switch (state) {
 	case BT_CONNECT:
 	case BT_CONNECT2:
 	case BT_CONFIG:
+		/* Already connected, waiting for a security upgrade */
+		if (pending) {
+			err = -EISCONN;
+			goto done;
+		}
+
 		/* Already connecting */
 		err = 0;
 		goto done;
@@ -8384,8 +8438,15 @@ static void l2cap_security_cfm(struct hci_conn *hcon, u8 status, u8 encrypt)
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
index 4e7787ec033c..aaa48fe689fb 100644
--- a/net/bluetooth/l2cap_sock.c
+++ b/net/bluetooth/l2cap_sock.c
@@ -1029,10 +1029,39 @@ static int l2cap_sock_setsockopt(struct socket *sock, int level, int optname,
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
+				    chan->chan_type == L2CAP_CHAN_CONN_ORIENTED &&
+				    (chan->mode == L2CAP_MODE_LE_FLOWCTL ||
+				     chan->mode == L2CAP_MODE_EXT_FLOWCTL) &&
+				    !l2cap_chan_ecred_rsp_pending(chan)) {
+					set_bit(FLAG_PENDING_SECURITY,
+						&chan->flags);
+					chan->state = BT_CONFIG;
+				}
+			} else if (l2cap_chan_security_pending(chan) &&
+				   l2cap_chan_sec_level_ok(chan)) {
+				/* A level the link already meets was set while
+				 * an upgrade was pending, l2cap_chan_check_security()
+				 * may also succeed when it fails to start one.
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
@@ -1894,7 +1923,7 @@ static struct sk_buff *l2cap_sock_alloc_skb_cb(struct l2cap_chan *chan,
 	/* Channel lock is released before requesting new skb and then
 	 * reacquired thus we need to recheck channel state.
 	 */
-	if (chan->state != BT_CONNECTED) {
+	if (chan->state != BT_CONNECTED && !l2cap_chan_security_pending(chan)) {
 		kfree_skb(skb);
 		return ERR_PTR(-ENOTCONN);
 	}
@@ -1998,6 +2027,9 @@ static void l2cap_sock_suspend_cb(struct l2cap_chan *chan)
 {
 	struct sock *sk = chan->data;
 
+	if (!sk)
+		return;
+
 	set_bit(BT_SK_SUSPEND, &bt_sk(sk)->flags);
 	sk->sk_state_change(sk);
 }
-- 
2.56.1

