Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796392944;
	b=lYyS1r4eCIqnDzYBO8MEd8tEwt+POhkItZ9X58epaqIdr9ZqAM27TS+9iVcQsUT39Qux
	 T3BaIjnzhV8RGwfJSp8Abcn1cLhSJeDbNvT40GcEk6J9wFh+VJ5QEjdU5D4PLeoMak+uz
	 3FqRnpU2+aw7Q72HzYAgeWiRcCMQ5NOIGrB9YBFkQPH1UsgSSFNoa1FN+YFb/v9OHiv7o
	 w9Ho1z8YorjfuAZK1dIF2sCp32LNoSogKmE7IzqMnLzKdQBc0dHDANNcvucHw3tykW3Cz
	 L6V5b4EFpdJxQEkDj5qhbJHqwzUltOVHfeyObV8UJak46+2o+zt0brPoJGdYsamE9dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796392944;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yzbrQH7LG3gdhr/DO02k2ra+xZwi+kz+BHoIsv1out8=;
	b=BZZ30hm7gjbDgeCIIAzkHad7uulJ8jFFn1wOqtIP98LW7qIFBYUAX61ZeQIWDqnhLrDt
	 kcxVmc0o8Yjg+/jDyVSgOHsfvMSqb4aVHNQJKrtzjHkmmyTiJRdUqAksSbzX4/UFF7ZoD
	 daQPxd15qLxbzQONZCoRa4BGzM1ZMhJVxT6HpoSPqibXV1owm7flZTjC4If9pRfchahVT
	 PJ1Tm4/Z3+o67GRU9aDHnwjddGEXLLW8tgwV20FOA9DACOrLpiQrn15dPbALIXS3HlYor
	 rxUGeUweOnTqDXxUZiJUx/VHd5Hjw7SvS2f1jpJfI5x7EGUL6E+QymjfbW/oLMcY8SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=toCTF5wl;
	arc=none smtp.remote-ip=209.85.217.54
Received: from mail-vs1-f54.google.com (mail-vs1-f54.google.com [209.85.217.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01AE4606A337
	for <linux-bluetooth@vger.kernel.org>; Fri,  4 Dec 2026 14:02:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01AE4606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=toCTF5wl
Received: by mail-vs1-f54.google.com with SMTP id ada2fe7eead31-7dad1e3e649so318735137.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 04 Dec 2026 06:02:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796392943; x=1796997743; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yzbrQH7LG3gdhr/DO02k2ra+xZwi+kz+BHoIsv1out8=;
        b=toCTF5wlBeekJAEQkz97zrqr9mT/boQq0k68Hnl26WuLKJi9JXA6EJT1xewY5R09o0
         9aI3FoRrxnGR0tfo6I7h4Xr+CpSxDOvSJlZ9kzuuDQ8bPGpCoA24JFY8bevYFbJyxBTW
         iS+rhMcGS7b7uGxe+lNj3oGinCY5CCothS5z/lDjCwmsZYPsr8MtgLs1JzgRGs7otHTS
         WfPTywivc8PhiBChr2lFaZKAHd2t++jroqKmckEqeIZ2aMiKlUevrf3evWXRN8HT7Bmy
         uNs9aU601CtTSWKnidEwXQMBCt+1LxdOgIzhQYh1KNxcXmXJp0649Q3VgCP7+VNZICMV
         jvCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796392943; x=1796997743;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=yzbrQH7LG3gdhr/DO02k2ra+xZwi+kz+BHoIsv1out8=;
        b=Gn+JDE01FdyhycyAiu0CJAehYl7oCjfUEJbkLIM+L3LBvkxhk3NMNkKPWuX/qJouTA
         FqgkSeiK3ztjnDeBM4k+WCCpHB7H4L7cUSEDIWX5q2Y0UTRkmnWOBGyf/oU9fmbx0vXG
         VtWKsQSPPLqT99f5xxeIU4VEDU3tJKzH95Zi3YciNGOZijH6svUHVtsO47tMnClv54er
         McB+0aI9t0o1tH339EWQqOx0w1RqBhiUzpw/7ok+nFtgA+87jPcuTY5XfQwNTrG1RxcX
         HXOmrE4iH890EzUX1s5d3Av0/TMTQrrSn8hnzMbipViftrq2MH1f/gU8iQO1Aqa0GEhU
         FLMA==
X-Gm-Message-State: APuU4Z9WG+47/peFYnoSRutyg5OsO2yIL5QnABwBoFF4jNItB6fiMgS3
	+iCSOih4yRoYYtV+yzSqiGOM+G150poO5GSWVJyqru6yVUE8juyAP4At93jMILmf
X-Gm-Gg: AZFdTZelt3Go3uH7JQ+SLRCVx8gra1tVyd4uF1W13QELZkYmFzzWadTr5CE7TMjk7HG
	I5ChAoiu7ydOrDtXzvXPQdFBK2ocIGjo6EL5hWcPN5foub1E8tBFCooUZWYARjJ4crfLOfQZHwk
	lhiWlOox6j4b1Pa4j42cCOOJ+hW2Ozxwy/xDZWZ4YpeAPqS0n91w2G1odNB4ewVkuc5vQuzqKB7
	/g81fJSRWpHlqvrOX0mh5Ntf/45Ihsz46O8zt4iPqy/G7o4qqMv89Oxheg2YPwRTJtchBXzS+eo
	mRfWkPNGqvxhlPfSw/0waEdjeVA5ciFw7T0IRzV28OmPwrq7ewRUxAvB5Y8FZTDZxAhE6heeLrF
	bH8geyTh96FrR8hwTRjgp6TTRr+ieAl2PlKVr7EE1OegKf2pFvimK8RXPS7CDjS02FFrIPaKod2
	j80biqy4GDXyOaEJQ/R3JuYXySGOnAh6R57qC+4HOlZfe0wgkSH/Pd0n0tO0kk72FxuPaihnfLr
	t7ChZV4Mx7YyzQJxn/7FL1bviCyn0Kt6ImbWWoYrMnTW3X1jGZ5ypjSfa0HZtfWVHuI0mxdm/Z+
	Bxb9DyFkJ80aPvoV+UZYJ4pOc1bpchBikOKD5i+UveidHfiT+1tRljCyE5CjEKfISEubMsWTYQx
	DPTo3vB2+3hPaopQoTKb9Fw8LJ+6uuv+i0Oj7uBa+u5uREurrElromgc=
X-Received: by 2002:a05:6102:14a1:b0:7cc:2cd0:e74f with SMTP id ada2fe7eead31-7daec817fa3mr1454498137.30.1796392942460;
        Fri, 04 Dec 2026 06:02:22 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-99f22dc37f7sm1160510241.9.2026.12.04.06.02.21
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:02:21 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v19 2/2] Bluetooth: L2CAP: Keep credits from completing security upgrades
Date: Fri,  4 Dec 2026 09:02:10 -0500
Message-ID: <20261204140210.1149344-3-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204140210.1149344-1-luiz.dentz@gmail.com>
References: <20261204140210.1149344-1-luiz.dentz@gmail.com>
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
 include/net/bluetooth/l2cap.h | 13 ++++++++
 net/bluetooth/l2cap_core.c    | 58 ++++++++++++++++++++++++++++++-----
 net/bluetooth/l2cap_sock.c    | 37 ++++++++++++++++++++--
 3 files changed, 98 insertions(+), 10 deletions(-)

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
index 6d1f56ff8059..76fd16804736 100644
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
@@ -4179,10 +4187,12 @@ static void l2cap_ecred_rsp_defer(struct l2cap_chan *chan, void *data)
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
@@ -4201,6 +4211,9 @@ static void l2cap_ecred_rsp_defer(struct l2cap_chan *chan, void *data)
 	lockdep_assert_held(&chan->lock);
 	lockdep_assert_held(&chan->conn->lock);
 
+	if (!test_and_clear_bit(FLAG_DEFER_SETUP, &chan->flags))
+		goto done;
+
 	/* Reset ident so only one response is sent */
 	chan->ident = 0;
 
@@ -7379,6 +7392,21 @@ void l2cap_chan_rx_avail(struct l2cap_chan *chan, ssize_t rx_avail)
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
@@ -7553,7 +7581,10 @@ static void l2cap_data_channel(struct l2cap_conn *conn, u16 cid,
 	if (chan->chan_type == L2CAP_CHAN_FIXED)
 		l2cap_chan_ready(chan);
 
-	if (chan->state != BT_CONNECTED)
+	/* The peer may keep sending while a security upgrade requested on an
+	 * established credit based channel is pending.
+	 */
+	if (chan->state != BT_CONNECTED && !l2cap_chan_security_pending(chan))
 		goto drop;
 
 	switch (chan->mode) {
@@ -7872,6 +7903,12 @@ int l2cap_chan_connect(struct l2cap_chan *chan, __le16 psm, u16 cid,
 	case BT_CONNECT:
 	case BT_CONNECT2:
 	case BT_CONFIG:
+		/* Already connected, waiting for a security upgrade */
+		if (l2cap_chan_security_pending(chan)) {
+			err = -EISCONN;
+			goto done;
+		}
+
 		/* Already connecting */
 		err = 0;
 		goto done;
@@ -8384,8 +8421,15 @@ static void l2cap_security_cfm(struct hci_conn *hcon, u8 status, u8 encrypt)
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
index 4e7787ec033c..164ce7d1adf8 100644
--- a/net/bluetooth/l2cap_sock.c
+++ b/net/bluetooth/l2cap_sock.c
@@ -1029,10 +1029,38 @@ static int l2cap_sock_setsockopt(struct socket *sock, int level, int optname,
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
@@ -1894,7 +1922,7 @@ static struct sk_buff *l2cap_sock_alloc_skb_cb(struct l2cap_chan *chan,
 	/* Channel lock is released before requesting new skb and then
 	 * reacquired thus we need to recheck channel state.
 	 */
-	if (chan->state != BT_CONNECTED) {
+	if (chan->state != BT_CONNECTED && !l2cap_chan_security_pending(chan)) {
 		kfree_skb(skb);
 		return ERR_PTR(-ENOTCONN);
 	}
@@ -1998,6 +2026,9 @@ static void l2cap_sock_suspend_cb(struct l2cap_chan *chan)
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

