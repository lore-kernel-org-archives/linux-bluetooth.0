Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798200951;
	b=gan7RhU4nkKPZMNztLvwwysx/suUnodxWr+LURMpm91E8zsyM1tfIOlAjV7gPA+i1M36
	 GCu6tjEQOU6wL32S+3ZxbCIRJ18jLDjzoJaCrj3e6tXW+N+ezou8z8SJ0RO4F9n8mKTn2
	 ucnwJ25tTSZfofJ+IlimuzS9M/k+OoBjeKMJy4fPt23w6qz9h+/JB8ZJ1XDN1p8DTw4Ln
	 ME/KGBrCuq2DPmgMLq4MBvNaahm3vC3u07ZLu1F9ZO0PphZI7TG08aFi4mwZOcapn2KHC
	 CJrpeVpDP0grm6OOhDiYEGm7SmlKeZjQ6m2y7lCMra7noyHaJw/AKm5H5y1XWUKkxaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798200951;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=l7JG1nOI/ckrzHFsSSsszde/gLWpoS209Ie3UZlzpVY=;
	b=0unFOUQOXydv9lloUlnP2zxOzByfOV13VDVoZ4JYEo9DBIcXDj5PYdXPzM4UzOy27xsW
	 owiqAaz/y4rmRlZ+Dsjb4Yrm6GjTpdKiiOfd1uRqpYGmE3SsS3+WnH2HlKEPCzHPrqMKk
	 iyykZHMHQ2Ane8NCOM9hmfLGE/RzPL1X3rZOdTbAklzJouzjO1EjOYy8tqFNEmab5dvHU
	 Mxqq+3eWgSUU25sh9tD8LqOQVM3p/P1zgxiZTggs2c3tCqYx4xEZY79/eE2qdq0+61vtf
	 X9wqb8CvE1gLp5CNFc/tnt7CDn6Qzbvn+T/YH8pmFKDOCGGZjatzQHRUqnNzDPnOmQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=swnnWSV4;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1196B606A31F
	for <linux-bluetooth@vger.kernel.org>; Fri, 25 Dec 2026 12:15:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1196B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=swnnWSV4
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4f1378581f6so261974f8f.3
        for <linux-bluetooth@vger.kernel.org>; Fri, 25 Dec 2026 04:15:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798200949; x=1798805749; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l7JG1nOI/ckrzHFsSSsszde/gLWpoS209Ie3UZlzpVY=;
        b=swnnWSV48dU1QQlOfXHfszAsCgfKZIZUtiBpDb51jAJOVV8+wVddpXSjQ7NjsSzjFu
         PrLy68JKmBYlFWEdVI232SVdVoG5yXfzLTeEH5ZEOMxjdbQwGBwXvGFjSDdTg5zSeRWr
         BEmdn6/MYkljFcchG/2+xLjRfZ8+SFLVq2R83crKZfA6eF01zoT3go27hvq7Veot+9X6
         3qopAVuZwrxAM6S/Kz/AyzoEac7Qidjv8o0lKWvCrklujDeWahxN5UBYvk759Wbd8rk2
         d1SqAr0dcvudQlSO3k/SOTSyPoZnDKpvsAAw2WfDBlY00dangCGVPirUyZEHtWU4/V87
         EWMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798200949; x=1798805749;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=l7JG1nOI/ckrzHFsSSsszde/gLWpoS209Ie3UZlzpVY=;
        b=IJ7NlFKYSkebHtPkiJ3aJCm+UGdMh7odoqpOD2X+nyy+IqlaVWxV0jmpi6tm8f4jpc
         n3Pe7+RiHHTHybgZnhL/kKlX5sG22AhpzMGMbERq0QCBzT4g4kQNpa9JswLxJI28QSv7
         4sxpAgWQlrR+3QD5URseLNw7Pa0sKNFs9znPY69WJQAqtIqbzuw8UWy/Az6TpAr+VqPS
         7tkj4A6mgJxLoRr/1TMETDkfL+HAV3arbSXsWfDaVXEZ2zu4CoGr5ixJFNoaxO1WwEjj
         C0svKFQ/nbcfuEStnc1gzuVekgl/rWbJAdINAjxp0DpZOoR5NcAHcEbc31eWB9K3IqSg
         2vcw==
X-Gm-Message-State: AB4q+uG4KGV+6qBXGWozUq7hGL/XBEtKczGVYf9B9K/ui0kAWpugvJVq
	UihMNsx8T49H2GWzSxbWs+RdRwV1cdV+q8C4YzTOKvkEL5/VCNnVZcfNBTnxLeDM
X-Gm-Gg: AZFdTZcLQpvNGUWfUmT2Gl8/FwSgRrXudAEV3glK7KPxLX4FCkXDPBfxsp75DBbr78U
	BmCV2BKIrM4K8nlIEAa5rx8jkjzzsGDsG9m7gE7UWeq1jBizeErAQFh/d3YC4o5ryGHe0khY2eH
	0azctHdDHtiN5D65ZkoXid1onXgyG26vCW0V4d3WO2LbLr2v/LhGYTn0AvyPTM7Izq25U5/ximO
	It1/uFmUv1XxBtcFm6hr2QubWisFbUnu5w/l2CzVZTEbw+WdrkPtEYerOQRvCuXPljXpVfUJuNa
	twBdXPLl92sAUQVzBCZgCGxH4/3CgZRk4EXmV8Dg1A7tLXkUz+dHYc5BeVQDgfjdsV2cHYCMvHD
	ihAomFCnlhT4noERCxLmszaLcX1AFeVQk6KUra87mXuy4lz+xQzIrXBPJCLtCUeVlHkr+Mg4fxy
	lYKAKE5Kf3YhOolfEWA9grKATf3qvNBQzzaxAly8Fq3SDNUkCFtNDtKE5Mhqa47dXGv7XREavKE
	UOJixZrp4bvFoofIJsfsWNMM/O1g18cympyHSMGL8DqTx6A3G/zeymSoChPfT/4fJKQG4KEA8Br
	8j0Eg1ot8gPn1UkqlfFlGcK4dKsn+CTNEF7tdqfuhID27wD3H8U5wDG0JDgoWGSuda4A2bzibsU
	=
X-Received: by 2002:a05:6000:290d:b0:4f1:3c9d:5b9 with SMTP id ffacd0b85a97d-4f13c9d084amr15378022f8f.3.1798200949407;
        Fri, 25 Dec 2026 04:15:49 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b3a3:5600:2d9e:cf0d:4543:2d54])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm38907580f8f.58.2026.12.25.04.15.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 04:15:48 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v3 6/7] Bluetooth: PA: Set the periodic advertising data with sendmsg()
Date: Fri, 25 Dec 2026 13:15:32 +0100
Message-ID: <20261225121533.2049115-7-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261225121533.2049115-1-rolandschober1968@gmail.com>
References: <20261225121533.2049115-1-rolandschober1968@gmail.com>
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
start sets the data of the instance, and after the train has ended. A
message whose train ends before it is sent is dropped, also if close()
ends the train: close() does not wait for a message which is still
queued.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Roland Schober <rolandschober1968@gmail.com>
---
 include/net/bluetooth/hci_sync.h |   1 +
 net/bluetooth/hci_sync.c         |   2 +-
 net/bluetooth/pa.c               | 119 ++++++++++++++++++++++++++++++-
 3 files changed, 120 insertions(+), 2 deletions(-)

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
index efdf91c4eb9c..b04b8d968625 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -1928,7 +1928,7 @@ static int hci_set_per_adv_params_sync(struct hci_dev *hdev, u8 instance,
 				     sizeof(cp), &cp, HCI_CMD_TIMEOUT);
 }
 
-static int hci_set_per_adv_data_sync(struct hci_dev *hdev, u8 instance)
+int hci_set_per_adv_data_sync(struct hci_dev *hdev, u8 instance)
 	__context_unsafe(/* conditional locking */)
 {
 	DEFINE_FLEX(struct hci_cp_le_set_per_adv_data, pdu, data, length,
diff --git a/net/bluetooth/pa.c b/net/bluetooth/pa.c
index 03ae7f1200bc..e6d5f15bd3b7 100644
--- a/net/bluetooth/pa.c
+++ b/net/bluetooth/pa.c
@@ -690,6 +690,123 @@ static int pa_sock_setsockopt(struct socket *sock, int level, int optname,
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
@@ -773,7 +890,7 @@ static const struct proto_ops pa_sock_ops = {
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

