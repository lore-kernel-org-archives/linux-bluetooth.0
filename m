Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798577888;
	b=RYt+lZb+UmwMtdAfgrYbheWu2ELtYd6cBFDIJQiZ1a7a+2ffNYIVqhN7qELqY3rW8DzY
	 jXxJ2PyttMl5QL52R+bFHIrjKNOcDtjc5lK25ulobq85QdcROKLRYagIiEWYuwMLZklRV
	 Nou0u3fivIBqxYwhJmOHGEMV3SfW8Trh6ezD5eRyWUD+NH2g3Lf1A9f8vTroK44O+Hsl1
	 Q3uSsJnRa6ADUK4fiOPIpF2gL0numDOzp+yxsFzbywR8oK7D9zk/muCWUEMmtuHZnCxSV
	 DIQq/6q6Sz5gAJWn/iD42aXHFhodDWOjR/gkCE1ptiZbtLoIjTDGLx1o/PCFk8lzVCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798577888;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YEpT8BOsk0B4dO0AxZ/v1KwNFzF9+dnE//++RCshEVE=;
	b=aXTzlsw/RsKXGWB/nMtVo2nZa3Iw+AEMGPtgiD5umHyhy8qrWNQxTMTMhFNgQA3Seb12
	 qqbp0Fia91Xo2h3LHCIIZ99xzBn25R+6/3U5lp00X8DTzENlk5sSwepZueRBboPC0PEk1
	 fh8EvpI+K7ASXm88ipEnC6DnoHmHPeiki2bSohNnwQYTemTvr1qjjqyjp0gFulHyi/sUJ
	 1Hl5tYOKNXiEcd98QwliCIYcTJ87olVUGMQdjGzjdjVM39/DKp056T5X8UYOCcHJi32RE
	 X1NBrf/rW0ZWBnlg1CFGwbecHNcox29RNXRySq+prsu2LPk5fTNh0CI/UpHt7WxDImA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G1Y5PpOq;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C9A0606A68D
	for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 20:58:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C9A0606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G1Y5PpOq
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4eff4ed9feaso770331f8f.2
        for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 12:58:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798577886; x=1799182686; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YEpT8BOsk0B4dO0AxZ/v1KwNFzF9+dnE//++RCshEVE=;
        b=G1Y5PpOqWcBeyoammK/CmmkAHkP2GDP3RT9GLFeUV3GLnOrMyJHHc7PkNBY3PfIbU6
         3DNf4P8RolFsGFnjGn0sBKzuxdOHvTrnrizs0kXLym/2mdbL704rcxsb4Jkm/+lwViW9
         /927lLsE4/4YrfaeeAS6ldTfDRURTUvWRwwEiLGz/zCBEQUYFhluj7E1D2IPRFDxgApX
         QHQ1913aaJkTuMgdBIFG7einMY3FnTD7iogs2jm1KYOVtbYZxopoUbblONaYjLrosd62
         b6QVFpjVZowhDxVXWUYgVCHJ4gmZts+g44ulJlxSDgheqUDDap0LK0cZOJInb8d/NtRg
         V84Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798577886; x=1799182686;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YEpT8BOsk0B4dO0AxZ/v1KwNFzF9+dnE//++RCshEVE=;
        b=Pz2zOKcnSvtsd93R7450N9HzmG/9RYQZdqVua0UW+q/xsVIKs3RqYvSKrZMhOEDn7J
         fYCKD8p9Y1zdgQkKJGjnSSfYYs0ljTuFki8o4gxKBh8UtuhAEkZ9RLHqWWzNwUsBatff
         9uAglZ+nBLWAkDpMJp6ednxihj4aMkB83H2suLV18JPwPUN59ay2YFuq5xK7ySFEoI//
         Y+6J1Zo1PfYSt9GlZRAgNo48VcqrJ+tUihuXHvnKJxFJO71OVCfcJFopjoTJXLt53Kuf
         5QMUlLow3qvSlmKpzao0xAWeQ+uj+4wRP9WcDQtyARf46ZxiFp7h0MO3otG5ZyU9W+p0
         cJ9Q==
X-Gm-Message-State: AB4q+uFcAwgcWuOEwqudGb3fIlEMRqZSxRXthOoSlMIotdCUqLy6pZxY
	5t0ZpzuzzQIawqX0+4GR6APaio961YPwevLvKrm1cE8wuHo70ZcZjLCad4RTWUf9
X-Gm-Gg: AZFdTZe7nIWbmQPp31B8eF73QTm3D77k0/W5jK+2OAWg2DYa+d6Y0WOi24U6qJTy83n
	7A1eNw6AwLHW7MvZAfXRg+//vtgLkz/yWhQGqgbMZevV2QfYTOhO4QeRaL346nVh53AUjptGidk
	n9D4cV97h1oqBFQ+h69Xay0HfVQU/YUJMmwDCY31HNu38Tem2BIZUUSQUqbFLDRdfXVOYt5vMUz
	P79FCHNd/PvHdAH3edfGSllTgwpCrOKpMyf5g4bS3bOA+mEqvD3nbcDid+yTIeKTjhZVL8aAma6
	EMjEC3L+YDiHvI+qQrStOL2iECCVwb7G/0i+D+wR3hyEgVKgqZ714x5oVxvh3AdMWXWwFh7pufK
	TPBqjCpLPyozniiDmzQma7kAJrlf6oUhuV0L7Q0GiZr7ut0l2U7YBatn8DzEkVtbg67LCaqjOuS
	hgGtjZtGQhpVSDpgy+Dz8JDquv9q8WRwDL3MU4yvJEVgqZjFvaz/jyN2axHqtlq3jCFMSYCBeZq
	NrZ+/49F3eTOOhYKzgzYWw2sdG7G5yHW7T2ug6H4PT5amn6MhzPVTYBkcxBvVq8+h3Kfjbesu+B
	R9fVR5/QGUhOcQPiyZjQ9xSO/w9jb6At3eiM8fCaZQfr63wDEyTNpJMUXSySfdI4cF+psgw22A0
	=
X-Received: by 2002:a05:600c:8b74:b0:4bc:3a46:f6fc with SMTP id 5b1f17b1804b1-4bdcf88d743mr367883175e9.1.1798577886378;
        Tue, 29 Dec 2026 12:58:06 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b3aa:b900:7d93:2466:f67f:f0ad])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d3a5f4sm764391165e9.15.2026.12.29.12.58.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:58:06 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v8 4/6] Bluetooth: PA: Set the periodic advertising data with sendmsg()
Date: Tue, 29 Dec 2026 21:57:51 +0100
Message-ID: <20261229205753.1380167-5-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261229205753.1380167-1-rolandschober1968@gmail.com>
References: <20261229205753.1380167-1-rolandschober1968@gmail.com>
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
sendmsg() waits until the command of the previous one was sent, and
poll() reports the socket writable again then. A socket which sends in a
loop thus has one entry in the cmd_sync queue, behind the work of others.
A socket which does not block gets -EAGAIN instead of waiting, and one
which waits longer than its send timeout, 20 seconds by default, as well.

sendmsg() fails with -ENOTCONN before the train is started, since the
start sets the data of the instance. If the train ends, also while
sendmsg() waits, it fails once with the error of the socket, which says
why, and with -ENOTCONN from then on, as on an ISO socket. A message
whose train ends before it is sent is dropped, also if close() ends the
train: close() does not wait for a message which is still queued.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Roland Schober <rolandschober1968@gmail.com>
---
 include/net/bluetooth/hci_sync.h |   1 +
 include/net/bluetooth/pa.h       |  10 +++
 net/bluetooth/hci_sync.c         |   2 +-
 net/bluetooth/pa.c               | 131 ++++++++++++++++++++++++++++++-
 4 files changed, 140 insertions(+), 4 deletions(-)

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
 
diff --git a/include/net/bluetooth/pa.h b/include/net/bluetooth/pa.h
index a6f4e4a583ef..c9e7bc8bcb41 100644
--- a/include/net/bluetooth/pa.h
+++ b/include/net/bluetooth/pa.h
@@ -49,4 +49,14 @@ struct bt_pa_params {
  * in front of data which has none, if it fits.
  */
 
+/* sendmsg() sets the periodic advertising data of a train without subevents,
+ * up to 252 octets. An empty message removes the data.
+ *
+ * sendmsg() returns once the message is queued: an error of the controller is
+ * not reported, and close() drops a message which is still queued. The next
+ * sendmsg() waits until the message was sent. It fails with -EAGAIN on a
+ * socket which does not block, or after the send timeout (SO_SNDTIMEO, 20
+ * seconds by default).
+ */
+
 #endif /* __PA_H */
diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index c190e49043ae..e369caca04be 100644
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
index 4bb40fc6d424..f680b3bd016a 100644
--- a/net/bluetooth/pa.c
+++ b/net/bluetooth/pa.c
@@ -202,8 +202,8 @@ static void pa_sock_ended(struct sock *sk, int err)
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
@@ -845,6 +845,131 @@ static int pa_sock_setsockopt(struct socket *sock, int level, int optname,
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
+ * one waits until the command of this one was sent. It fails with -EAGAIN
+ * on a socket which does not block, or after the send timeout.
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
+	/* The start of the train sets its data, so not before that. After the
+	 * end of the train its reason is given once.
+	 */
+	if (sk->sk_state != BT_CONNECTED)
+		err = sock_error(sk) ? : -ENOTCONN;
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
+		err = sock_error(sk) ? : -ENOTCONN;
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
@@ -934,7 +1059,7 @@ static const struct proto_ops pa_sock_ops = {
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

