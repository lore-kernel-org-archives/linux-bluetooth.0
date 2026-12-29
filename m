Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798540287;
	b=skup5uMcLPb0C4N6Yjau75FwJ1a40uL2WkiEELmwfLmNng9U7xyJvA/pCm6WHasx/vRs
	 p4lxGs5SIMGgYn4W08prd5/os0yKY0FjZP/berMr1eLbtcxy5lb9FnC91mYl0lHsoUP7J
	 iIevQLgOH4Y0xgQGTFaxAIwumibtIvb8ljTo+WiwqNb1y1ZCedlssekC68okfYnHINTFq
	 EHOUVlJewTVWQSDQ9Ie15jDc9P98b6EFhc6LDoph66dFST2SDy1whbbm/La4JGp4X4P3I
	 AzmFtHz4nveavidHfT6WrntM4yUYISg/bdAw9j2XGNDNASbI5dN1eVjBGC3avcx/HPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798540287;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=q4FsWkKnrSwjSPcj3OAcUVadxr4imRRmqet7ygq6kOo=;
	b=Utu0OZhMc94LcOm610N7/fIwLMmAe2YGppo9mXx4/fZ6kc4DqRKZDGpZCWl9xmqo5ePm
	 nrD/fdUJwy6yHLIrxmeawPieF9nAfxg/WldCNp+buvpQdFdpb6PTsgTnx8uiqtck3gxm5
	 sWZTP3lBB8tKgAZzX5tqqgO+yTtx+oHE8Qc+j6aaDWygPWqdWGffOBlSg5YQEaq+RNE/r
	 TdoFw5E1Lp8hP7fvMCk8vgOPWOffuK0rmLY+cLa1pcOJiYZwS3TElzfktIG0xRebwyg9S
	 gzecaeoz6P2Z1lPuY5I9/2JftR6Nizhb4dt/OND0BrKw0FopmYEeQBFZmgbpf7jV+Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BYcb54C1;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CD0B606A686
	for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 10:31:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CD0B606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BYcb54C1
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ef47a892afso679566f8f.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 02:31:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798540285; x=1799145085; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q4FsWkKnrSwjSPcj3OAcUVadxr4imRRmqet7ygq6kOo=;
        b=BYcb54C1F5EdO9Qey5BWngjHj528WACQRE//R+4hpu0cLwP19d9zlebEwNpoz6dAJM
         Y273EvfMpawOBGcKQQOKSrg3OCTGM9QtaGmsX5uiuZ9zyhDmXEbqxWzFKWSZwnFZIT8r
         XBRLvYmmKQcmI8hXUTT9INzT3kCbtR+kC2yvjkpqfUL/a1gTJSD5+lV8/5ww5ZlKN9NH
         EG1ikL3INKR03KxyYDji7o6Ie9TkREmfFroVGGA4MGy3lIs3DwC7vab0RxDRAqJWPbmE
         Ba3I6REbHBhjA35+l5Am+F7u6or+zYXMjPyHggNm3XkR3pk92ManmjhRQXm4bqkxOzmC
         Nj2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798540285; x=1799145085;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q4FsWkKnrSwjSPcj3OAcUVadxr4imRRmqet7ygq6kOo=;
        b=H0Cg9Km6ygy3p1fnHPoHpmiug+pRfW0r4qPOMj/CnURdVTQuhWI7JCfTYMnndmql8e
         quFRN8SwqvQoFXNesvRWIUCiBI8lo6uimRq7BpXj+0zTNkZrbrELnyggqn8nmGxasvjh
         49NgWtRH+wrALMEgKbBLbA6mvTR+olw2p8zVaRdPVXaqvwmz7kaUX1HOCWw7d7wH4xmz
         KHpUqdgGfUQLiEbLBI8cRxBzdVWyjKuFV3qY1pU1QaSstpIz91NYdhwy19SRkf1zlBOD
         cGDFeTPBTUznJXMZDiaPa+NiOzVJ12ZoKq3EBJqax7JLsNTn8QZwinLZZ2KVuNJtjcrx
         w8dA==
X-Gm-Message-State: AB4q+uFssM7Hd5C4P/ZQav9SHhiA2eLWKkXiSJOGq86s5GdaubG3qPBt
	OzyUD64raUPoAFZOaoEuExLwkhsaD25dYschtVWFoHu2jBxPwNpm8UkSbAvAhrx5
X-Gm-Gg: AZFdTZeI7qi8csmgp5/ucwkux5t+Xe2AIG1JSOkz+Jd0Eo59a4KvuxiPor4+qM0IaIh
	nWLR924TlyM3oGGFIUsRe2E4peRgjg15vkL/HIfZDaJNOCYP1fCrcFK+NdukCtbqlbj1WBNM8nQ
	cA0Zi6If8LoLi1J+Jymd19rEIfTe4NX7yh9m2/F4+nGZ9Lnrr55US0PvcMQ2UyjQfmvCEyn+QrG
	QV9weS/K1pfYbxrGujeCn72+q9Scmy2XNGfeaVY21FD9ZCy1ZJKq2XWQJFgnwXei1JiNADvhjpL
	D8DPeJsVFaoeBdcgdSaeMMfuwrarztSxpVnj3SAlu+Zvgm18g7u358k0lsGZrLH58uhtr/YXayp
	fSn72xCHfD7jACEEIY+3uz76gUFY4nSqDkFymgPz73T8YerhMG3aVpM+1yCXqpF/sO1pers5uBT
	ZAnVgi3mhusZ9FhFU3Cjdqd8wCzMUODuL8xeZT+Mrn3u4hxr8nDwjEQT8DdZKJfL4XmBN8ZhfEY
	/Rxv3zo5/QqlzY5zI53wZduRDdrx+EAftt+u1QLK5Oxlq9NAeAQJEbkRUIOIQwA7inyUwBunSiF
	FIaIJ10bDVWQyi8QNHl98JXHXz0VsTC/EsUuutHL1LT022QQ4efPDWoa2j6hbdMUV31bW88CNCt
	3
X-Received: by 2002:a05:6000:2c0c:b0:4f1:506a:d80d with SMTP id ffacd0b85a97d-4f1506ad9cbmr27202942f8f.1.1798540285473;
        Tue, 29 Dec 2026 02:31:25 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b3aa:b900:7d93:2466:f67f:f0ad])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efef94c775sm53568892f8f.31.2026.12.29.02.31.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 02:31:25 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v7 4/6] Bluetooth: PA: Set the periodic advertising data with sendmsg()
Date: Tue, 29 Dec 2026 11:31:09 +0100
Message-ID: <20261229103112.1236630-5-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261229103112.1236630-1-rolandschober1968@gmail.com>
References: <20261229103112.1236630-1-rolandschober1968@gmail.com>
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
index eb5cb6ddfe97..9aec88da4d77 100644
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
@@ -839,6 +839,131 @@ static int pa_sock_setsockopt(struct socket *sock, int level, int optname,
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
@@ -928,7 +1053,7 @@ static const struct proto_ops pa_sock_ops = {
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

