Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798042462;
	b=KwXO33hkbXqWjPS+29xz5IQl1yggRsD7VjU6xCIGcEOs+dIZny4MXxAowMDvBdqo7e5B
	 EdBDfU13AbginTvyXIS7N8XIRQXFGOU82LlYqbZ85+hiFTdlK1sNT+d2QNl+nWd5p2nJ5
	 kd/oUSDiwYSnbAHHYGGNkW8gwze7wIdwut0Fbhk64c8x0hG0LMIU2+OlMer4pUFLNi9Tp
	 rH9W7+VpExCTZllljXBddrL9PaD1jC0Ilag9zpJ8FSizNmGcS/gTAPqSy5/yl2c8KRRrN
	 gCstgtGAA+CWUOwnDs2XLDfnEq4dlWzVb/SzwSUg8ZSOFliELEf+vvvs/qDutayez7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798042462;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=L+a/9UqQkuPQE2t5LeC0p0zb5B2LhQjQyFHlAkfp0us=;
	b=zJfKvVjP4OGcJ/YdKU/JgmdVMsLz/2AKy6dllvq3+pAi14TbG4MsxoFMsuSKShY4Gx1g
	 lMG9nOlA0ID7605UfM0clcCO+Doj3i9egHEp1rS0zWRKl6Alp4U8XB4hhYWKYj87Hmmd5
	 Z1ObYYGn2ONF+mgjksUiipbAWkV3mLslOWDbj/WBK99NYeA1xjIQa+SxwbJm3eJvx9I4i
	 M5tJGjL5+MhJPOcWAbyFoxxdBCJhHXYnCY291MEWWAqyZ/60HqP+eSo5ji8d6uNmYi1h2
	 wl10vipNpXIrS2+tSDOkWfwKNVgKr3omT3ncieL4O2pM5KtkhDFYEtsKGB4KRffNf2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="pnQPOMC/";
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1346A606A31F
	for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 16:14:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1346A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pnQPOMC/
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3bbd5501dd9so662619a91.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 08:14:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798042461; x=1798647261; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=L+a/9UqQkuPQE2t5LeC0p0zb5B2LhQjQyFHlAkfp0us=;
        b=pnQPOMC/jjyrAj4ihYNFrc0K1GKVuS84PHfDRRaen6a2hyQQgDvbTxEkiNivVBh/mj
         3rWLBMP8qoAB9sM3QTyS6FVdB2OL8umxBYjMu1ySsTRbgSe9ETRkGix3vfwnDLTMj1L0
         2AdnT1cKuM6f/2mIKQL4Lrlr8L3gfEmzz/LXV3209OjwmDAe7JeRdw1L25jPKTg9EiWT
         sCqeS93p0UsqiF78dTaxbkFWGH//Fw1z4PrgUqXT4grobSWaEeOsbjl92FEnvCIfcmAD
         JA+GUHrGNorzwd0kdLNRXa0x/a3JlzOb//0YrPcoHz5VceCqjO6xYH3uvlS1XbECuW2r
         qeAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798042461; x=1798647261;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L+a/9UqQkuPQE2t5LeC0p0zb5B2LhQjQyFHlAkfp0us=;
        b=xrAoAwAWGmMw3dweXeg40zC6jWlZXbQqKrXvDOs7QLgdzorV69aUpyyjtAa4weV1eJ
         oiKyvxqtzR6aNLhdN8MVd7BTPl85ivqHZsTbZ8ROuqje7mUstp7/cH7dE33nY59hDmpK
         aLfWLnPloFqx5kr87hd8su78mfTvvE4mIhFSG35BfhItEJ0owZmIZSBRuwZAUxm8ApPt
         CtY5Rf+2KRhGml28rtqzQykzTiwflVikCJPU1je8tyFzowEC1tICdFAJnwQT22ORJxWr
         +3iNrAimb2pNeAkYCtPGLulErLEdCfJgbrbxMNNccLlztMwM4Ku3WCBmSQJIq/SjLRo7
         Ykhg==
X-Gm-Message-State: AB4q+uGa0dwOwLt7bDIA8wfXghYYTfMPK0i3jzpTjmGv6QYZRV8j3HNN
	rrcd3Qkq/SZYdplcbe2uwZbQNxFqvMi4GbQ+1iOwP36f/AmxGCSABkHz
X-Gm-Gg: AZFdTZfpLu/iIYEZddKlIPufuktPZTRiiuAgkXlZvExJxuwiRQsxXLaycI9KNwlMNT0
	8+C7GKIDY24LPct9nqoTevVVluELR994+xfJdCsEpgK7qDCeSwrSK82/3IMhVpmZ8SFQ/17SWeI
	/NIjbmduejafJL0AWvRRoZLxf0Rn3N/VlNjC1/63eR5KWl3PJue3rFTOhafbb7PBp1ubQMnI5Rh
	1HbrWBAvZSVwoeIgSWnhahLEUD5Jxrrx/GhK8CXFdFlGKmwcbfMepjLYygeQkl7r9KLW97wucq6
	MLJ6goZyLzb4mqTIzcvw5ohPAyVNROkCz/FGiwi6WV/In8bmVcfsJrnDfYiw9OsGkJAavRxKY8n
	7OFeTev+x738zTsDB2doiVV5gpnAXoLj1ifG2KyumRaY7vf3wcVz3wCL1l7+nbTfguWK8YoQd/9
	JqoNOGSbRj5602QSul/VFryO+hwmiaKeMyd/Wn/5hYJCb09Xvnq5X92iiD57yOzyRcLTk5trNFq
	DEEjHU25kUlHhMXlBEigAxeyhxw1gb7/Vrvepg+5ffBPbSV8nE/rXKMKcYvRY1x/M7a59M4M6yP
	beWQmZvlBeO41mTtc00NyZcmYYa3zSOVXordYZMEnKwkI/t66YvaW8w+ZJNuAWSEzFGtTAO5Dmk
	=
X-Received: by 2002:a17:90b:17c9:b0:3bb:a7c0:662 with SMTP id 98e67ed59e1d1-3bbbb7d387fmr4645798a91.38.1798042461299;
        Wed, 23 Dec 2026 08:14:21 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.218.132])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd376a0c2sm7183770a91.13.2026.12.23.08.14.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 08:14:20 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH bluetooth-next] Bluetooth: L2CAP: serialize LE flowctl tx_q and tx_credits
Date: Thu, 24 Dec 2026 00:14:17 +0800
Message-ID: <20261223161417.2826407-1-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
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

Unlike L2CAP sockets, Bluetooth 6LoWPAN transmits on LE credit-based
channels from BH context (bt_xmit() -> send_pkt() ->
l2cap_chan_send()) without acquiring the sleeping l2cap_chan_lock()
mutex.  Meanwhile, incoming L2CAP LE Flow Control Credit frames run on
hci_rx_work under l2cap_chan_lock() and call l2cap_le_credits() ->
l2cap_le_flowctl_send().

Because l2cap_chan_send() splices segments into chan->tx_q without
holding chan->tx_q.lock and l2cap_le_flowctl_send() checks
!skb_queue_empty(&chan->tx_q) before calling skb_dequeue(&chan->tx_q)
and decrementing chan->tx_credits, the two paths race on both
chan->tx_q and chan->tx_credits:

- Both callers can observe a non-empty queue when one skb remains; the
  second caller dequeues NULL and passes it to l2cap_do_send(),
  triggering a NULL pointer dereference in hci_rx_work or softirq.
- Unlocked skb_queue_splice_tail_init() races with skb_dequeue() and
  l2cap_chan_del()'s skb_queue_purge().
- Concurrent chan->tx_credits-- and chan->tx_credits += credits can
  lose credit updates or underflow tx_credits.

Reproduced on v7.4-rc5+ (d14d00a5fea1, KASAN, Not tainted, with
runtime-disabled local tracing hooks and no out-of-tree modules loaded)
by transmitting UDPv6 packets over a 6LoWPAN LE IPSP link while the
peer sends L2CAP LE Flow Control Credit frames:

  KASAN: null-ptr-deref in range [0x0000000000000028-0x000000000000002f]
  Workqueue: hci0 hci_rx_work
  RIP: 0010:l2cap_le_flowctl_send+0x203/0x340
  Call Trace:
   l2cap_le_sig_channel+0x2ccb/0x6fd0
   l2cap_recv_acldata+0x8f3/0x1310
   hci_rx_work+0x58a/0x950

Protect LE flow-control queue splicing, dequeuing, transmission, and
chan->tx_credits accounting with spin_lock_bh(&chan->tx_q.lock) across
l2cap_chan_send(), l2cap_le_credits(), and
l2cap_chan_security_resume(), using __skb_dequeue() with a NULL break
in __l2cap_le_flowctl_send().  Keeping l2cap_do_send() inside
chan->tx_q.lock preserves FIFO segment ordering on the ACL link while
staying BH-safe (matching hci_queue_acl()'s spin_lock_bh()).
chan->ops->suspend() is called under chan->tx_q.lock so that it cannot
be reordered after a concurrent resume(), while chan->ops->resume()
stays outside the spinlock because the socket resume callback takes
lock_sock_nested().

Fixes: 6b8d4a6a0314 ("Bluetooth: 6LoWPAN: Use connected oriented channel instead of fixed one")
Cc: stable@vger.kernel.org
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
Note: based on bluetooth-next/master (0c7c851510a2) because of the
recent security-upgrade changes to l2cap_le_flowctl_send(),
l2cap_chan_send(), l2cap_le_credits(), and l2cap_chan_security_resume().

 net/bluetooth/l2cap_core.c | 63 ++++++++++++++++++++++++++------------
 1 file changed, 44 insertions(+), 19 deletions(-)

diff --git a/net/bluetooth/l2cap_core.c b/net/bluetooth/l2cap_core.c
index c2e3327e6..eba9ceb5d 100644
--- a/net/bluetooth/l2cap_core.c
+++ b/net/bluetooth/l2cap_core.c
@@ -2757,18 +2757,25 @@ static int l2cap_segment_le_sdu(struct l2cap_chan *chan,
 	return 0;
 }
 
-static void l2cap_le_flowctl_send(struct l2cap_chan *chan)
+static void __l2cap_le_flowctl_send(struct l2cap_chan *chan)
 {
 	int sent = 0;
 
+	lockdep_assert_held(&chan->tx_q.lock);
+
 	BT_DBG("chan %p", chan);
 
 	/* Hold the data while a security upgrade is pending */
-	if (chan->state != BT_CONNECTED)
+	if (chan->state != BT_CONNECTED || test_bit(FLAG_DEL, &chan->flags))
 		return;
 
-	while (chan->tx_credits && !skb_queue_empty(&chan->tx_q)) {
-		l2cap_do_send(chan, skb_dequeue(&chan->tx_q));
+	while (chan->tx_credits) {
+		struct sk_buff *skb = __skb_dequeue(&chan->tx_q);
+
+		if (!skb)
+			break;
+
+		l2cap_do_send(chan, skb);
 		chan->tx_credits--;
 		sent++;
 	}
@@ -2834,27 +2841,31 @@ int l2cap_chan_send(struct l2cap_chan *chan, struct msghdr *msg, size_t len,
 		__skb_queue_head_init(&seg_queue);
 
 		err = l2cap_segment_le_sdu(chan, &seg_queue, msg, len);
+		if (err)
+			return err;
 
 		/* Data queued while a security upgrade is pending is held
-		 * by l2cap_le_flowctl_send() until it completes.
+		 * by __l2cap_le_flowctl_send() until it completes.
 		 */
-		if (chan->state != BT_CONNECTED &&
-		    !l2cap_chan_security_pending(chan)) {
+		spin_lock_bh(&chan->tx_q.lock);
+		if (test_bit(FLAG_DEL, &chan->flags) ||
+		    (chan->state != BT_CONNECTED &&
+		     !l2cap_chan_security_pending(chan))) {
+			spin_unlock_bh(&chan->tx_q.lock);
 			__skb_queue_purge(&seg_queue);
-			err = -ENOTCONN;
+			return -ENOTCONN;
 		}
 
-		if (err)
-			return err;
-
 		l2cap_tx_timestamp_seg(&seg_queue, sockc, len);
 
 		skb_queue_splice_tail_init(&seg_queue, &chan->tx_q);
-
-		l2cap_le_flowctl_send(chan);
-
+		__l2cap_le_flowctl_send(chan);
+		/* Suspend under tx_q.lock so that this cannot be reordered
+		 * after a resume() issued by l2cap_le_credits().
+		 */
 		if (!chan->tx_credits)
 			chan->ops->suspend(chan);
+		spin_unlock_bh(&chan->tx_q.lock);
 
 		err = len;
 
@@ -5633,8 +5644,10 @@ static inline int l2cap_le_credits(struct l2cap_conn *conn,
 	    l2cap_chan_ecred_rsp_pending(chan))
 		goto unlock;
 
+	spin_lock_bh(&chan->tx_q.lock);
 	max_credits = LE_FLOWCTL_MAX_CREDITS - chan->tx_credits;
 	if (credits > max_credits) {
+		spin_unlock_bh(&chan->tx_q.lock);
 		BT_ERR("LE credits overflow");
 		l2cap_send_disconn_req(chan, ECONNRESET);
 
@@ -5649,14 +5662,20 @@ static inline int l2cap_le_credits(struct l2cap_conn *conn,
 	/* Don't resume a channel with a pending security upgrade, it is
 	 * resumed by l2cap_security_cfm() once the upgrade completes.
 	 */
-	if (chan->state != BT_CONNECTED)
+	if (chan->state != BT_CONNECTED) {
+		spin_unlock_bh(&chan->tx_q.lock);
 		goto unlock;
+	}
 
 	/* Resume sending */
-	l2cap_le_flowctl_send(chan);
+	__l2cap_le_flowctl_send(chan);
 
-	if (chan->tx_credits)
+	if (chan->tx_credits) {
+		spin_unlock_bh(&chan->tx_q.lock);
 		chan->ops->resume(chan);
+	} else {
+		spin_unlock_bh(&chan->tx_q.lock);
+	}
 
 unlock:
 	l2cap_chan_unlock(chan);
@@ -7443,13 +7462,19 @@ void l2cap_chan_rx_avail(struct l2cap_chan *chan, ssize_t rx_avail)
  */
 bool l2cap_chan_security_resume(struct l2cap_chan *chan)
 {
+	bool has_credits;
+
 	chan->state = BT_CONNECTED;
 	clear_bit(FLAG_PENDING_SECURITY, &chan->flags);
 
-	l2cap_le_flowctl_send(chan);
+	spin_lock_bh(&chan->tx_q.lock);
+	__l2cap_le_flowctl_send(chan);
+	has_credits = chan->tx_credits;
+	spin_unlock_bh(&chan->tx_q.lock);
+
 	l2cap_chan_le_send_credits(chan);
 
-	return chan->tx_credits;
+	return has_credits;
 }
 
 static int l2cap_ecred_recv(struct l2cap_chan *chan, struct sk_buff *skb)

base-commit: 0c7c851510a20a7151e0df64861ed380f17e07dc
-- 
2.49.0

