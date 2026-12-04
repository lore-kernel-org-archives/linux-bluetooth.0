Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796398279;
	b=3wgEuau5bBNabvYmnkoWqb/fAeMjFsqbR7CgCxwKWH8ODd0gEB4zPSTGZZjRCDnGreUs
	 WzW5nre8vkb3H7R88Up5x8JhPVQktigVay2QJ9EnjiChJdph0OJ3MOPYCEyUpVJMVglWV
	 uFhMFf7MIBKXvfeygWVYEx4E8v13UwEghesM4GLVZOxQAj6kHb5OQzTgkF26YN18KqL1P
	 YXJpgWgtck3Jc3AMkC1MezxQE6F23F08NXsxCloFR8tJoSU9CIxo9eZN4m/h5TnahkjW+
	 /wGniD65NjUiQJn/YybosSZLq9kg914weDPEbKxoBaaXOxrnXHvnNhu3mpPdDFKQ+kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IVtFWxvF4rsw80DPVpdVQEwSgxu2KByzUdfq8CSY5hM=;
	b=anH8qNDVousmFL3oY16rJzLsihHSDIgSEkKkeUsC+MPuGQTsdIgmXMLrkCYPgpojfxnG
	 zVhDVNDqJtsrv1N4c1zUs/2lcwVjO92K2UIAwnkRjYgioGx5sr/2zqv0zMWQSjbhBXaTE
	 Wpir5tSOObu6MfU6xSA1n2hEYdBJb/Db/9VZSn2NhrNPz9DHB6N234qw2qh3PyOx4LKKr
	 hotJk5OfCUi8dQNgAUZIFPgHioVpfgbnVo9pddHBe2r4/R5IyKlXuJDheCWpVcAY6TsT9
	 SbjVxJ//efwj5b/BYO5MDadVD5CFcuj9+0YDgcTnkRYONnoSnxWeDGdayJQDQSBoZiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0fQGGSCB;
	arc=none smtp.remote-ip=209.85.217.47
Received: from mail-vs1-f47.google.com (mail-vs1-f47.google.com [209.85.217.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5840E606A339
	for <linux-bluetooth@vger.kernel.org>; Fri,  4 Dec 2026 15:31:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5840E606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0fQGGSCB
Received: by mail-vs1-f47.google.com with SMTP id ada2fe7eead31-7d65662077cso581673137.3
        for <linux-bluetooth@vger.kernel.org>; Fri, 04 Dec 2026 07:31:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796398278; x=1797003078; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=IVtFWxvF4rsw80DPVpdVQEwSgxu2KByzUdfq8CSY5hM=;
        b=0fQGGSCBPlaQA/B1ICvdxv6X+EIO5CvPLGqGJuWrcuX84r89JUJAKOWwFN2NhwGRhL
         tHLs7Uil72/u1LSRsoSwRao2gL4dPEXWr7jcGGO1UU9/Tx/9iFfmF6TtYi0uUW7ssiDe
         ldua78e/RZLEnRoOGCA1a69VC7Q4spErQZEGrsJxY9tQjQUXKS7nzeV6/8j6VvcmOMh0
         tps700csYewqRk4xQ9ops2+85CZEUBuyy3nF3/8wUJ/8CFnrY0Pf0BsrHAfENjOUAySL
         fsoSbsHrxdLoeEI1VWt2/ihmq0ydKLusw4cBDzynkUSm8xiMs/o7S5MEXstfU8zOkNgf
         SvKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796398278; x=1797003078;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=IVtFWxvF4rsw80DPVpdVQEwSgxu2KByzUdfq8CSY5hM=;
        b=wZmAa+/csVH2wMFGE1ShKrFIofMSY9VhMaHzO5ldS0DYjczo+nh0EO/TjcbNZxtzFM
         urjOdDUKWhvLKYwedZubrGSDX4nYw9MSGX6z6TPRdP4JmDbp7m9crcXeEPAS5VsQrcvD
         SYFRpDKjs1lMTWiz7lb73ANdcKj6TmyVPJTM7rzPf9xL3qEws9nWHcf9Bh8KrP/3E1Fo
         KscAw9nKsWYwnXGCs+I4g+VUBnSVxVCqRF7iP0PGdSbc9zwiWlmkuJFZ2JgfWP+H+sXw
         fP7tWWJ4C5cJiTDM7bLgsPO6wryqnH3ll6ofZQpKpWN/3xsqZT0cYxm6XxnzKBCsAsMk
         SmRA==
X-Gm-Message-State: APuU4Z8Tb89TbBj+r6qxd8xiQgY04+hu4Uzhzzz1uK4pfr9X7aZaIxZc
	NtQlVnax7dIDLlYgrq+rUBxr0wawyxttMn6aNzcMz88QgMrwiQ6z0EKs0SHLR35n
X-Gm-Gg: AZFdTZfBPygy6882+QKRGl0G/i75NoNbQRwxmDdXm+JPufW12fOYEHSMVOVOokaGIlg
	/jKTGHfPspPx3YKXVduhXmkxDQISs7CzGJXoPQI7dBVv3Yey6hz3pcBmgIj6zZUfsHThoOiBmKP
	HUyRK19HarIBlcGQ9CRxWz8rIqpn4gV47A88Y8RxJUp6UUgwEaFADahyYxeqnLrV2DtBWVdq2+T
	c8ZcmvoEYkYMPs0euppd7jPhHmC0Kz9Rmj7g7x9YfCaBPM9YAjIEfDA4t9yklc+eFt1RCpkClq8
	P4iYTaxLIZMu/eLiVa2/SS9zYWuVjWDVjlu9pO20LpgiEcdnmDT3rvdB/+zBLRMPLdG9MztnDbG
	XNSZ2h8vgMPCNdNE9nqDomnZZQXdrPaXVsiBEzYg2zAGSDPRYNf5R3HX729skko2JlyuXTpaiL/
	b/TRwDP5B10QWIQjnbl6K2cTeS/ccnZHhT0b2Txyu7QBNZnxQAtwYkiHdLWhCC7V7IqB3cptlCD
	jzWzKss08QYvwGK02USVA2yqTjoYw0IV9ghWE9luAVC/ceSlc/GllUMFZq97p0QrPMwIX4t9z7j
	+lG+oNAri1XuasZdoZkDA63AfqFSgmX6gYvYHnB3/rbuoxgnjZamSM7Os2HkfTWKNpSbiZbWTqq
	ENFJmeVhmPZNB1VRFXE6snpzD3g1+sYNNB2c/c0givAM3R8UpWUCA3HXu
X-Received: by 2002:a05:6102:290c:b0:7cc:2cef:b330 with SMTP id ada2fe7eead31-7daec76cf01mr2037217137.12.1796398277884;
        Fri, 04 Dec 2026 07:31:17 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dae927925csm1347436137.0.2026.12.04.07.31.17
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:31:17 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v20 2/2] Bluetooth: L2CAP: Keep credits from completing security upgrades
Date: Fri,  4 Dec 2026 10:31:05 -0500
Message-ID: <20261204153105.1183145-3-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204153105.1183145-1-luiz.dentz@gmail.com>
References: <20261204153105.1183145-1-luiz.dentz@gmail.com>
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
 include/net/bluetooth/l2cap.h | 13 +++++++
 net/bluetooth/l2cap_core.c    | 70 +++++++++++++++++++++++++++++++----
 net/bluetooth/l2cap_sock.c    | 37 ++++++++++++++++--
 3 files changed, 109 insertions(+), 11 deletions(-)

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
index 6d1f56ff8059..47633f5d1896 100644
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
@@ -7820,6 +7851,8 @@ int l2cap_chan_connect(struct l2cap_chan *chan, __le16 psm, u16 cid,
 	struct l2cap_conn *conn;
 	struct hci_conn *hcon;
 	struct hci_dev *hdev;
+	bool pending;
+	int state;
 	int err;
 
 	BT_DBG("%pMR -> %pMR (type %u) psm 0x%4.4x mode 0x%2.2x", &chan->src,
@@ -7868,10 +7901,24 @@ int l2cap_chan_connect(struct l2cap_chan *chan, __le16 psm, u16 cid,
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
@@ -8384,8 +8431,15 @@ static void l2cap_security_cfm(struct hci_conn *hcon, u8 status, u8 encrypt)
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

