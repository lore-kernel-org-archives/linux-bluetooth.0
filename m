Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798460623;
	b=047gL7m4f+bGums9GCysPcCRdzlfUsH/cquTG3eZm3sjpKEc47oCPi+ZfkDnZux1JQOL
	 7dlCN8WsAnIr3XGRCps0g9ND4/Nu/1b/srR5rXeGfwo9ejsTrlQV3MB8jnPLfbAYmWzlh
	 WjUEoB2IBX6XZ82pA4V8tpT544vioLEORxMqYgCuN3vsBUUJFZ+hbcXzrM23xldNoM19+
	 vE/4SI7d6i65wWL8Csn73d+Vulb9ih8HwMdraVM90n+gswtUxcFMC9x9ySNsMN83/jpbT
	 zmP8SX3iR2c9E+XBqBiathKKUSqThXzNwHrd9v/YjWQf0IRDZypQCgyxyJNZOIevmfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798460623;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gDCmM8VrKv9bQTt3qLeJrQPMbgSoaYEhTTMHc+g1Lv8=;
	b=Mn7Cw3X79OpnxlIL6n6Eh0NuS7Y2boZ/rYd4aDhlCqYLz/GifDNpozjZhLt0zR6XB6Ho
	 Lla3DkraRkzINQGyw6E/NzEwnqJDryqnS+8uZDHNMnE502txPB58pcFne7PLxclJ2hP6c
	 XYekAbw5/xo+TkuEhfBiFjPjOucX9I+8BDCOONOxXxB/ZeAIQIthRUDxPFbfuJxyQasZG
	 Sw176+Q10Qx/S6WAZ8ozpB7I29d+v53P4Ez9pqRbbN44SvjdX8VeVXD48Di8MhH4mKyDH
	 Suizgfd1NCUlQ3IXrlSnnvR+W90NNz/w7jairsE3+fhHrAKBpwZrp7C/VIWW81zJrhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="JPAb6DC/";
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AC57606A68C
	for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 12:23:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AC57606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JPAb6DC/
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bdd0335d30so5122805e9.3
        for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 04:23:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798460619; x=1799065419; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gDCmM8VrKv9bQTt3qLeJrQPMbgSoaYEhTTMHc+g1Lv8=;
        b=JPAb6DC/aD9gp3NEelLONkCzy8NZ0OHEgEyioc8jKx1fpfqVKIeEzSm/EmQaFVZKGk
         Qv4yBq5D2Ja+RaDChXLAfrgvwrlxkwNGktaqmCgR9/PeCt7fJ3VVOydGthu/uLYRHA2Q
         iCCb3UovD2jHpktPSFfidolfrZT43xDBZDmUFtnHvndij59Bx4rUALbiHCIIaYsP4w76
         YA2ABQqA8DcmRSoRJYGzR7aBjMBmP7n1EmjkaI32nqa3bbaqI+hWKvz86lIvIhvwVFlo
         iTuQe/ixpKcknuPvVV5nPO8W4y0txhnvkTeeztHONJscJN/W3AHU4PQcBIu58uA8sRf3
         9VEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798460619; x=1799065419;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gDCmM8VrKv9bQTt3qLeJrQPMbgSoaYEhTTMHc+g1Lv8=;
        b=RK/YfOtJi6YasTk+vwVWnA4eHOL46fWQsfukTcUhHuTZuCnakxXfexnTIXLVIY8SjO
         UNOJ4ToPxqJQjfbcGR55sTwuQ1s9rxl/vHjMAZFTDqiCvI2sMdo0tsXGI5w1jfCyfQPV
         QjOq2LLmZhEmS8GXxpjSIEXVgrNrKoUwlRl7kUagVCbYdPiJS682Dz8VxlI3W935dGlX
         k41xAM96pBpVWO3ZkiUaeub2/7O5zdJhTXfPRt0HL0tZ2DRWgdkvBuMGASSrtygc2FMc
         Egfg/duHTGtBbx4Iy4W6EPvTheYrrY7Tq4xGz3vRv/sIHw8KtmB6ybssYaY/U1Sz2DL4
         Jx/w==
X-Gm-Message-State: AB4q+uEONTl82k78Tr0wedfa51YXyRwtt96RsPyo9YHpUujYtvntcWDM
	D+zupubP/ng2g6GqufsStjJTDvPAlADMRRZb010uFpEx9glXiYUVgiL+yof2LA==
X-Gm-Gg: AZFdTZeahK/A3G1o4s5DHswdWnjHjFC7eyI3xE3OZRRLIJ6tBHiur0myjOCyuW+50WQ
	/gRCqRfTmHwyhwtK7JoP+b07rv9Dv1tEdsb2jEDJfVM8O1Ms82WskXvcEm05q0VfUaPdDMcA7fp
	Y8sFeO4ndfSPCiZqKO8A0JDV1LIxhaSqvA7H5sR3mwfRrv3J4a7uqGjaKy1xvRYrLPPf59bYjDe
	Bh3K+u4zL/xK2AOXD3gw9SsrWeo1P8xK2SxyaxWiWgFzed4Ctx3+72DBDc3rH1zRfAtJexsznjS
	Kw/ajgviYeaNhVAZ79+k7H3l1NQxPQn8YzZ5x7chIKQ6kWze+i5Xk2Hpf6dJN1DXQfB/0iKeNOq
	7eEIh1AUzCMvq0XZwPZePrj9BbREcQmdprASO0MWQSYAfmY8l2m/oOHw1sLVFDBz9PHPA/G7RNZ
	IwmYiFacRzCVFtCH+GPIvZHY7aVBQt4IGKPnLWdxTIX8RlQmR8ckus1b8b60sFcsCTJS0/Yf+D5
	bsSJCRhs7/E3vMgSBBy8+0ymCCuN9kHZFN+MQoLlIwajXU4/+DBtPFcAogDL0xSZw/Gy9BY33Nr
	GJKvXzQpTFy5fZFBR+8NbQyY0gKI4/mbhDk4B/Li+krXySWNjtp3M6KZBI4ukMVNIBENKKB+2A=
	=
X-Received: by 2002:a05:6000:25ca:b0:4f1:5400:81d3 with SMTP id ffacd0b85a97d-4f15400840emr17408869f8f.1.1798460619430;
        Mon, 28 Dec 2026 04:23:39 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b399:800:cc48:2076:d2df:7277])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13c5eb94asm32612754f8f.43.2026.12.28.04.23.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 04:23:39 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v5 4/6] Bluetooth: PA: Set the periodic advertising data with sendmsg()
Date: Mon, 28 Dec 2026 13:23:20 +0100
Message-ID: <20261228122322.541639-5-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261228122322.541639-1-rolandschober1968@gmail.com>
References: <20261228122322.541639-1-rolandschober1968@gmail.com>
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
 net/bluetooth/pa.c               | 123 ++++++++++++++++++++++++++++++-
 3 files changed, 122 insertions(+), 4 deletions(-)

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
index 531777a86e9f..09623b05a9e9 100644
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
index da8782560ccb..6a51c4922997 100644
--- a/net/bluetooth/pa.c
+++ b/net/bluetooth/pa.c
@@ -199,8 +199,8 @@ static void pa_sock_ended(struct sock *sk, int err)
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
@@ -799,6 +799,123 @@ static int pa_sock_setsockopt(struct socket *sock, int level, int optname,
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
@@ -888,7 +1005,7 @@ static const struct proto_ops pa_sock_ops = {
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

