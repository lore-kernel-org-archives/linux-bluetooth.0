Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798523474;
	b=rHCt67rkii2bSE0kz5/J/GUqFZ/WpMv/Vn3KsfQ2b0Vw6Ri0dytJPMf5LhJ3j51z+UTK
	 rElDsjAfHcKarSRnhqYoCKfTAkxP3YTkZsgWX2ccy+Bp3CkhKCW/cLiwhdWMOh5h1V0oC
	 n5QWXwdc+SKVVzV/ift/PmODK8noHDtn/RKfPy0i6nfSLBI2dZU6DbhfKwZn6uN1mZ+99
	 EJAHa6fj3bMvQRvaHPL9kMRt/67aTvTniM1ejn2Dz+YOqaFNxwAyc2jSTuKX9ZdIKJNkV
	 OthjM/tLYld3uxeNNyS25oKE34+BdptnfgYmU2mhkQC1rI0YpbuB5xHFQam76HoFCHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798523474;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YHmgBImD05qALr+kp2xi3AD9l+OLl2lj26t/D0cz6OI=;
	b=aSCcAUWaVISujc8LRFrVAq3o+t+D3Gzv24zhWPxog1FS7waeFrOySJDwxmRePv3dSgTU
	 hAp+GzwpN6o/hRBETPGfoLOa4tlgjC8bIC9wKUS13o6fw+qDtQBUunIZGvazCTB6x1udX
	 RpnS1iD/WyEPGM0YZaDL897Mjp1z68il0bWrMJ+gANU2K35G1eDOnReP3OnGxkk93geaS
	 5YntVAzKVDiKn3+1eDkXij7VDM9bbePuhYhdx82N8rFAukwK+9xmFRFdFZ/YsYBAov5pI
	 u2UiRbbfRPjxX92HiOK+tPR4Vbs7uVdJsW0NIQFIMpXGCcm8gj6hivVChtB4A2LdJxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="UFgdRj/c";
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BB52606A682
	for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 05:51:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BB52606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UFgdRj/c
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bdd0335d30so5805055e9.3
        for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 21:51:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798523473; x=1799128273; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YHmgBImD05qALr+kp2xi3AD9l+OLl2lj26t/D0cz6OI=;
        b=UFgdRj/c/wM3ol50VYOmQ3Zdog85TAIuxgUYNM/+39Iew5Ck3cBkLZi5TkX5JmfNDJ
         XuwEKsMSSWOCf0UwJS5Cy0VQexCCWzWUPNjFM58UrUOKZGJyjK4XdrsGvdne9GV9ojB4
         OSeocqQCu0MafhheMiuP9H9EE2RTvAcfhKwdqEwJpeAAGnqaf9YgV9cl8HMGKZYhc0NH
         MJPtYus48URSqheKtldMHMH7Oxg7Z6Law563tOhueHQhwrdojpLjOxqAVIm78xQ1R6U6
         +J57D5tvUcpaZn8xJnOEGq/wJI/cHBc8MqJF/vVMmkuVvZOAvHVMLX59WZdY6ceZ04A3
         91DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798523473; x=1799128273;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YHmgBImD05qALr+kp2xi3AD9l+OLl2lj26t/D0cz6OI=;
        b=bpeoUZaYL1/frFpa4PvqVZs+pRaYd1K8DdQyqAdC+XA8wKpE++cyJNovir69bOUHaX
         jHjT9lwTkvgEz/H7w/ueHjbvVLMyvF4McqltRKVph7j2XsTrFBclvxd6n/xJepziEm63
         dt+AS4E1gARuWH9sNNYwe3pyiTwf1P3hSzXXl07U74da8aGvEl5j/JKKsYEodYG4sPx/
         ChO961m+kCNran3Y4re/bbkDyDa2qoopyW6x31YvLqbhFvS8EjnDJUhRvOGsT8+A2LZr
         siocMcelAwOyu3mYbUa3CeFdr5P8k2WpTTy92TK/Yo1lN//0cTCteQfK4CKc0UDIRFH0
         GQhQ==
X-Gm-Message-State: AB4q+uGboQQiXE7qcOW6tx4Hi4fjeGgPlx4eIuMxpTLn0y2FZVp13k9i
	iG6gYwRV+X882F3ylWvoPaHGsI9yAxuNH+DT/sRiDrCD1DBB7luYwuC/gei//A==
X-Gm-Gg: AZFdTZcxlkXrHvaSbrILVcNcRLXNxwd9qfr+lHzBJcbMsuXvxWa+PVpPNaYKXPeZ39l
	ynDkre9ESjRExjB0V/Jr9vjPf/HSd2njNwq8/nhQcsQFiEaYdSBq7Jw1I9KDTHeJ6MExzZ8FG5d
	JQVwGI/v/V3+sS1B6A0hP560btUDA4z4tNMA/InMl7u+kWRRJ42I5JQPioMSo70sG8ErbW7a6XA
	e74J7TpBdVtZGr5BkmYPDVWqXQKc7f4KF3eE7lLAF90dwJdc7yt83CgPxvrbcc3kV6BiNOMKpL9
	bAhi8W0qOkjzsjj+i+9kWgW8zk/irfAExf5G2ysR1/UC9oL6UJ4TJkWllPyFX2LE/b7uy2OAqU9
	TxMRkNykXfW9I29LtFP6cGmFp49SGL0pVi+AKGL/kyx+ahtedVGUdgBKdwSxlpELRXeTThdKHrY
	mNK4fBpetZq05au857wB5ZdLRKPnIJERzkDmgMMO0MdDndhi3jwsbBajvGxUsJ2hUszxqisyxyY
	Td5QrQL0lUjR3/RCXcN0+iWjPFOPgCi4be+X9YyNxNcDMOxj6uYZo3JnYxtlDMWDEqN0R6HX83B
	I3IiQDtX4/RXP5PjZVl4MiWSQQUuAP/BZWBS/f/vHgKUsLOLhOS1eC6L+fRkWV4JA7WFUwyfmDc
	=
X-Received: by 2002:a05:600c:8b74:b0:4bc:3a46:f6f2 with SMTP id 5b1f17b1804b1-4bdcf88f4ccmr339345435e9.1.1798523472635;
        Mon, 28 Dec 2026 21:51:12 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b3aa:b900:7d93:2466:f67f:f0ad])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4aee05fsm530955335e9.4.2026.12.28.21.51.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 21:51:12 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v6 4/6] Bluetooth: PA: Set the periodic advertising data with sendmsg()
Date: Tue, 29 Dec 2026 06:50:58 +0100
Message-ID: <20261229055100.922426-5-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261229055100.922426-1-rolandschober1968@gmail.com>
References: <20261229055100.922426-1-rolandschober1968@gmail.com>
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

The train of a PA socket is started without periodic advertising data.
Let sendmsg() set it: one message is the data of the train from then
on, up to the 252 octets one LE Set Periodic Advertising Data command
takes. An empty message removes the data.

The message is queued and its command is sent when its turn has come.
sendmsg() returns once it is queued: an error of the controller is not
reported. One message of a socket at a time is queued: the next
sendmsg() waits until the command of the previous one was sent, or
fails with -EAGAIN on a socket which does not block, and poll() reports
the socket writable again then. A socket which sends in a loop thus has
one entry in the cmd_sync queue, behind the work of others.

sendmsg() fails with -ENOTCONN before the train is started, since the
start sets the data of the instance, and after the train has ended,
also if it ends while sendmsg() waits. A message whose train ends
before it is sent is dropped, also if close() ends the train: close()
does not wait for a message which is still queued.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Roland Schober <rolandschober1968@gmail.com>
---
 include/net/bluetooth/hci_sync.h |   1 +
 net/bluetooth/hci_sync.c         |   2 +-
 net/bluetooth/pa.c               | 129 ++++++++++++++++++++++++++++++-
 3 files changed, 128 insertions(+), 4 deletions(-)

diff --git a/include/net/bluetooth/hci_sync.h b/include/net/bluetooth/hci_sync.h
index 363f562de15d..59dd9089650b 100644
--- a/include/net/bluetooth/hci_sync.h
+++ b/include/net/bluetooth/hci_sync.h
@@ -118,6 +118,7 @@ int hci_start_per_adv_sync(struct hci_dev *hdev, u8 instance, u8 sid,
 			   u16 max_interval, u16 sync_interval);
 
 int hci_disable_per_advertising_sync(struct hci_dev *hdev, u8 instance);
+int hci_set_per_adv_data_sync(struct hci_dev *hdev, u8 instance);
 int hci_start_pa_train_sync(struct hci_dev *hdev, u8 instance,
 			    u16 min_interval, u16 max_interval);
 
diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index 80cb455f499e..8df234b0ccef 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -1925,7 +1925,7 @@ static int hci_set_per_adv_params_sync(struct hci_dev *hdev, u8 instance,
 				     sizeof(cp), &cp, HCI_CMD_TIMEOUT);
 }
 
-static int hci_set_per_adv_data_sync(struct hci_dev *hdev, u8 instance)
+int hci_set_per_adv_data_sync(struct hci_dev *hdev, u8 instance)
 	__context_unsafe(/* conditional locking */)
 {
 	DEFINE_FLEX(struct hci_cp_le_set_per_adv_data, pdu, data, length,
diff --git a/net/bluetooth/pa.c b/net/bluetooth/pa.c
index 138acbb3ed83..0bc607152559 100644
--- a/net/bluetooth/pa.c
+++ b/net/bluetooth/pa.c
@@ -196,8 +196,8 @@ static void pa_sock_ended(struct sock *sk, int err)
  * With @remove the advertising set of the train is removed from the
  * controller, otherwise only forgotten.
  *
- * What is queued for the train does nothing once it runs: the start and the
- * removal of the set, which is dequeued here.
+ * What is queued for the train does nothing once it runs: the start, the
+ * data of the socket and the removal of the set, which is dequeued here.
  */
 static void pa_train_end(struct hci_dev *hdev, u8 reason, bool remove)
 {
@@ -802,6 +802,129 @@ static int pa_sock_setsockopt(struct socket *sock, int level, int optname,
 	return err;
 }
 
+/* A message of the socket was sent to the controller, or dropped: the next
+ * one may be queued.
+ */
+static void pa_send_destroy(struct hci_dev *hdev, void *data, int err)
+{
+	struct sk_buff *skb = data;
+
+	clear_bit(BT_SK_SUSPEND, &bt_sk(skb->sk)->flags);
+
+	/* Wakes up the sender */
+	if (err)
+		kfree_skb(skb);
+	else
+		consume_skb(skb);
+}
+
+/* The train the message was sent to may have ended meanwhile, with hdev->lock
+ * held. The socket stays as long as its message.
+ */
+static bool pa_train_runs(struct sk_buff *skb)
+{
+	struct pa_pinfo *pi = pa_pi(skb->sk);
+
+	return pi->train && pi->has_set;
+}
+
+static int pa_data_sync(struct hci_dev *hdev, void *data)
+{
+	struct sk_buff *skb = data;
+	struct adv_info *adv = NULL;
+
+	hci_dev_lock(hdev);
+
+	if (pa_train_runs(skb))
+		adv = hci_find_adv_instance(hdev, PA_INSTANCE);
+
+	if (adv) {
+		memcpy(adv->per_adv_data, skb->data, skb->len);
+		adv->per_adv_data_len = skb->len;
+	}
+
+	hci_dev_unlock(hdev);
+
+	if (!adv)
+		return 0;
+
+	return hci_set_per_adv_data_sync(hdev, PA_INSTANCE);
+}
+
+/* A message is the periodic advertising data of the train from now on.
+ *
+ * One message of a socket at a time is queued for the controller: the next
+ * one waits until the command of this one was sent, or fails with -EAGAIN
+ * on a socket which does not block.
+ *
+ * A message which is still queued when the train ends is dropped, also if
+ * close() ends the train: close() does not wait for it.
+ */
+static int pa_sock_sendmsg(struct socket *sock, struct msghdr *msg,
+			   size_t len)
+{
+	struct sock *sk = sock->sk;
+	struct pa_pinfo *pi = pa_pi(sk);
+	struct hci_dev *hdev;
+	struct sk_buff *skb;
+	int err;
+
+	if (msg->msg_flags & MSG_OOB)
+		return -EOPNOTSUPP;
+
+	if (len > HCI_MAX_PER_AD_LENGTH)
+		return -EMSGSIZE;
+
+	lock_sock(sk);
+
+	/* The start of the train sets its data, so not before that */
+	if (sk->sk_state != BT_CONNECTED)
+		err = -ENOTCONN;
+	else
+		err = bt_sock_wait_ready(sk, msg->msg_flags);
+
+	/* The train may have ended during the wait, and its error may have
+	 * been read by another thread.
+	 */
+	if (!err && sk->sk_state != BT_CONNECTED)
+		err = -ENOTCONN;
+
+	if (!err)
+		set_bit(BT_SK_SUSPEND, &bt_sk(sk)->flags);
+
+	release_sock(sk);
+
+	if (err)
+		return err;
+
+	hdev = pi->hdev;
+
+	skb = bt_skb_sendmsg(sk, msg, len, len, 0, 0);
+	if (IS_ERR(skb)) {
+		clear_bit(BT_SK_SUSPEND, &bt_sk(sk)->flags);
+		sk->sk_write_space(sk);
+		return PTR_ERR(skb);
+	}
+
+	hci_dev_lock(hdev);
+
+	/* The train may have ended meanwhile */
+	if (pi->train)
+		err = hci_cmd_sync_queue(hdev, pa_data_sync, skb,
+					 pa_send_destroy);
+	else
+		err = -ENOTCONN;
+
+	hci_dev_unlock(hdev);
+
+	if (err) {
+		pa_send_destroy(hdev, skb, err);
+		return err;
+	}
+
+	return len;
+}
+
 static int pa_sock_release(struct socket *sock)
 {
 	struct sock *sk = sock->sk;
@@ -891,7 +1014,7 @@ static const struct proto_ops pa_sock_ops = {
 	.listen		= sock_no_listen,
 	.accept		= sock_no_accept,
 	.getname	= sock_no_getname,
-	.sendmsg	= sock_no_sendmsg,
+	.sendmsg	= pa_sock_sendmsg,
 	.recvmsg	= sock_no_recvmsg,
 	.poll		= bt_sock_poll,
 	.ioctl		= bt_sock_ioctl,
-- 
2.47.3

