Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620880;
	b=SFvBTQoasA0uLj8EH1GUI6W6BgH53N8/d4j7QOfVpZRM47JP6goO/HMz6yoLSxVbuaXh
	 h9dDGu9C3QzRuzzES1vTJBETyXa7Rjs32qQiDYNN8vbLhWMOwJhOwXeYxILaWc+QURIyw
	 ppwbSW/efd+ELPYg2SeUY4Axhwm4UW14urNK3gVyVJOISSMIRS42un2YsXUuyXERcT4E6
	 UmI9w+sRTEcPblPCFDwyhl0RC5HiTs6vnIdj7XeeFwNDAm7GkiFXSnBI2PA47PKh9ToWr
	 O49IE4iQGYUIXVSoT7sWc0/7LCVeUh1+Fz3XUDD+PPLRpOYuO4NR1n3YdPMTwcrJ3og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rheTj41JGrhW32uZ+2Lcbi6epgek6PG6mccohj908Cw=;
	b=SPnpkE0kuYEb6pK5QDrppxrQKFRVTG2cqQT2us4sRBqcJ5DIWGAA9jSZG6EyPYMhfywm
	 YyJ0zioY0mAeV7i0aoOTXcOZlfRn0wKxaJkO8MaBrcmQ6VBXp1JVn4Bo7jMz95CUNbIeT
	 RI/c6fjoFNO/CXrHM36lMlUWiRfGGYZvUBD900zzpVMrSnv7HFKT7VR4ln5db0GnvZ3y9
	 qfigPu3xemSbB4gDbyAMFYmAjc4puICwPShhzRh9kmHEpIUsSw2WGPc2NCcuxxGNpjW/q
	 IPUtLcUj/nu8ZW7iwnHd/EbSgzh7tH7KmoRRwRapCQLdOdI6s6gvj/ZkbYmQW+8RyDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k8QX3WLI;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA7D6606A31F
	for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 08:54:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA7D6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k8QX3WLI
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4f0a64bf454so292215f8f.3
        for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 00:54:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798620878; x=1799225678; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rheTj41JGrhW32uZ+2Lcbi6epgek6PG6mccohj908Cw=;
        b=k8QX3WLIMR+76l7MbKs1A99HJcziUzmeUp1BKiSG+ekdqN4ORRAo4uTX2vvIGlJ0JF
         hLDXVWjz0WIAXcuzwzvbw0wgrwicyIq5jKkocn1mMnvQDfTGY1hSBTRZ6D7CAKnswU1O
         yJV0CoRMLs29Mcx8/L+IpuNU9D83jtr97nYetDSVBHFmpi4Dw1vZ2WRmjsX5aUV9b9cf
         WI0OUsdEaGmVIBW6g7ZSAKjGEBYnHgiubkGDW5gNUiUZ9B+/eaVi5kFSKv6YycKwDWvO
         2hySPRTyUjTFnCYe+ww2V7t4Xbl74G1juOK5Q2Vi5s2FSB/71uiCY1+8vXTJLgu4j2a5
         lFMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798620878; x=1799225678;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rheTj41JGrhW32uZ+2Lcbi6epgek6PG6mccohj908Cw=;
        b=cXhWzJhX5eU8PBcIJZXM1fm8eh8nfJdqeNaYeJxpL+mt/lCAWvVtFFkVr/QtCHmaN3
         oIcx2QMNqAq83UwxYnWDay0ZigDKsv4O3BMOP0lbQBNP/VKwWwpOv1s7FyXP7vDj6K3D
         vyJJQrUPldHAYA5XU+REPw4Hlm9e2lsdY+8gZAWK1wLb+RGKR9Tbh4gHZVDmQr5HeDgR
         qh7F/dc7Ppv3KuCEnWdSiseiXK+ux5dijhz/OWs1J+pxOnAwcL94zKqLyi1GuUlv8A1F
         Ze3ALYLj/Tq37u6a49UuQ62tvd/UASdOWyI9yjQvJPR9AcZtgnC2h2IvyOCCMR123c4B
         yNKA==
X-Gm-Message-State: AB4q+uHPsMlUyIfK8VdDHyZFzuJ8d+dsWLJPWG0zkMAqal2qmeyE9yjV
	NwR6ykqoqbUJIruZ7lUO4IjWMdJDfG5x0FfTWXo1/piqgMJVmzsjYU7TyCltFw==
X-Gm-Gg: AZFdTZeTl7ON25OzVQYz5Wl+dDg9fNfhG+ZSjSYSxkfsbt5R5d8/RN2DgtWKsk5hxVC
	WpucWj2Ms9vAg1WuaRYgOi2MOxTtUOxVrJiuHJtQz5O+kpYdsVVQng2JV9HfP+/hjmqB5pU4z4y
	pK5bQhDTbWv2qEg4Yu6javDqAMHydXSCBKRHnplU5lxFoJGXUBLbqO737TdxGQoT57FJCSb4qP5
	7dAtcWfUvxXs+WmjjY1eQDnvICU4pyeQ/1foPLs2ej34qK8o7qzQtkI5dqTmPpvFhQazmlPSVeN
	oBzZW6CHI0rIePRLM86xKu2Y83MHpGoEUXRubV7YGbAXu0t5qHLuELAxLBzGg26X+mwuAf4UUz5
	X1sqYBfM9PQ7WGdr2Rl6TWbjVFrwsgadJntOolwU6Vb/0Una5dbbidkGnw4ixsFPvKPqqgvOhNZ
	znAdB35aH0v29J630ki6fXnisWOvACYJR7PLoBOoM6wk71xvu5fWfRacshTSbqdIWty9MOUP5yd
	PoaDSi65qdajj5liupN7p82pJaroKJcILjnBNy9mVtkNkk7mxzYHK5X2S9e/vCno8bEhmAxWaeK
	jaaqSIb28/bEQmZYoltuxsHqPn3GtVWqjVKFQyqw/neeP0dfmyk2MtkMS4CUshs6nHJ6nSPRZjU
	=
X-Received: by 2002:a05:6000:38d:b0:4f1:5c4b:9116 with SMTP id ffacd0b85a97d-4f15c4b93fdmr21924327f8f.6.1798620877950;
        Wed, 30 Dec 2026 00:54:37 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b3bc:7f00:2919:6681:3446:5e6e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f01653ea71sm52831309f8f.13.2026.12.30.00.54.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:54:37 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v9 4/6] Bluetooth: PA: Set the periodic advertising data with sendmsg()
Date: Wed, 30 Dec 2026 09:54:20 +0100
Message-ID: <20261230085422.1462650-5-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261230085422.1462650-1-rolandschober1968@gmail.com>
References: <20261230085422.1462650-1-rolandschober1968@gmail.com>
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
index 9bbfd41177f3..ef446f06274f 100644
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

