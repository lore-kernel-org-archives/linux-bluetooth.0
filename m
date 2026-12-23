Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798029633;
	b=FEw9shbQwPTaYqLrAJ9N0ipA5DxFZ9oYD1M+dAxD8YlONSu+KcZB9HiytyW+MtHTCVHQ
	 367Ddlji17lHrJnwzswGdAUU6LwZEMgr9Adjk4BMtGuovkHWazNpCgeB41VfFdfboDAcz
	 PKEgALHle7jv2O8SE95n9bs07LS5vHF6EgalRElBLZuuvEtSAQ2mFQhYHpJOqC9PDPklL
	 YIZz6WOQWBR9D7homHAFOCyupo3sApFQjl/xH9xhOMLbroXi7SJ3MunCrX0blvXkcKHIB
	 +DXqng8UpM5hJd5OPpFDXC+qt/AzRLcTkvcm+pLClFbU1UQ9bE93VVDbKbKeukTi8cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798029633;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TpGmsSyICDEbu3U7LehtoQZ1ZdJ5AOsuYyPhHy3gVXA=;
	b=uBXJpxHsmuaE2UikhyTlNv8iUvV9sM4wYIspWYIbHwMRia6eHywLfxRHIglaDpfQ8Vdx
	 0ZPMVP3tshuxA7ytDEy1jkFEwcP4yg6qV8GeXnomi8gqt9ysSWMES5Jr11yaPFjKU3/9y
	 ytjXbFmdzXiq68N5V7K9oa9ANq5ccm2GhOuTlwmgy88KE1eZDCgSubRCALpjHsNlN6rgy
	 wrDVYv41y5O7k8uBC8tI2iIdkJhMbtILBo1jLt8xGI2KsrhXeEMW/HEY4Fl0TaVEFEizu
	 455H3jccdtpb8v4D/GiQbWNVvHkKy/XBJLjmsbV4+kV5eYXS0Djk7gmm5tfvbie6aXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xu9LPZpw;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0F8F606A31F
	for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 12:40:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0F8F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xu9LPZpw
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ef4e8f1678so249426f8f.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 04:40:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798029631; x=1798634431; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TpGmsSyICDEbu3U7LehtoQZ1ZdJ5AOsuYyPhHy3gVXA=;
        b=xu9LPZpwnujl47m7ADUMe/KOHYuKszfgEJEA9UROK8PQBnXXKCY8cu5tockOBMl3l4
         AxiHuk6sW8VK1EJUpGKpYbNWujTPWEt8xTFvg2/tUuF80Lgqgkj8SnXXGYR1L15YdY6T
         QfCGGYf32PQD0diMiK2/mSRWViNfUleDBha0NTzMv377/DMWfnsiO132Sd2pOpAtvSRf
         gJ8N88aTXeW0OomVDhev5VyPNi71xSwDqJS+A7bSoxu7ilQdLbpKQo3KY/qOa06+ZXOS
         uBNt576OlCztfrFRlbyAPjR1PgTLpalpfaFqMwv4U7eQrCNmZ7wJKFsdQCJlcX8IpEXx
         BaeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798029631; x=1798634431;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TpGmsSyICDEbu3U7LehtoQZ1ZdJ5AOsuYyPhHy3gVXA=;
        b=Pu9W0CtUbnMZDFHUQZiJQ3NaB2di2YHfATo/xC8MgD0ncpbdXdRG5wJFcLLvpBzYYk
         CK2sFZNddpNcJ73y0vMTnYa9n7FhStSfMBJPs/HGBXo5LXOXuGrWJHAOv7u9KxMTGEck
         kSAAcr2/jTY6iKfOfiyhvSsrxA3W2b8amtlWsly0gFrnU2aiDligkxeKnYWZeUu1zBqo
         WLH7a9sH+d5PQF+jXzIFY9V1het4jmyccD4DaIs/APDR2XdXbqw2qTh1hrOBjNfzor73
         1HaLny3BYfONB1fnUNullN7TSNfe/yicMzCjFFh+YU7Lbm68u3WUjX/SDGG5kuawHcqF
         Doqg==
X-Gm-Message-State: AB4q+uEQpr9ieSUJg2iy7cwqGHFMPdggA2WKvNQKRaGxywlpgCJlJrac
	2GAcJiaDg5ssIVps2GCosO+RDwPVA05H08gLkJjSa9nsADNuIF+ogwWBbrDwgYOx
X-Gm-Gg: AZFdTZc5MPar9rpsVRGx7VIB2GU169FBo5YQT1vtPEHWOUapPDu2+gqPY42xi3tg0Vw
	AOme63yZY+lvJdvULTWL7Wdd/O3Eeyqag1L4pKzA9E/DEVO8i0gCY7chIor7REvs6nCpOG6l3Wq
	R7RexCUyTJwYB1rrQorqTSvRprnrQgQ43IRyddh9/F+MEhMuDRpvgKJM6kuIIVZ0xNGLrg6HrjJ
	5u89fTFUZolK+ecxGcswiDH1WhdJMLOF4dkz55QNpYnokZJpDT1vNp3GXDVYz7/93r+WqZXLsie
	a32D4U6MmM78DLGw0hzVSzZn96YJFbecPZKkj1Ory4/LYonJjczI3iDDFYR5Ein7cKRYkyEp/1O
	xjQCaTC5tSZc0fpeQMR1uABWq5C2xG18Z+vejwI3BJxnGZnsTvBzj1T3pmX83GtkbcRPnSrEtL7
	haZXv9eMYtzSI4eYOsh7mp2xQ4m5Jmpbe3HorKFtcvY/a14wNAVPNaCqw6tTDgq0Aj944AjXYp4
	ylHTcy+Wwa1J77lA46vm3GgnlAXwvlDSM4pftQv4kRa9EMQ5EAc2plbTB8HdkkdVtrndl5dHmd9
	YjHSDrzMNj2T3fRfRR9qOyawZqpD8uf3XnLUT7V9D5bmpwd7mploworPBslcQHH3e7rvdWwOcmI
	lr6GEoWJj4JXwEF+FersQ
X-Received: by 2002:a05:6000:288d:b0:48a:f5c5:d077 with SMTP id ffacd0b85a97d-4effb77438bmr9995752f8f.2.1798029630939;
        Wed, 23 Dec 2026 04:40:30 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b3bc:c900:ec0f:ed9a:49d5:69e7])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ea1423fsm5732930f8f.0.2026.12.23.04.40.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:40:30 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v2 5/6] Bluetooth: PA: Set the periodic advertising data with sendmsg()
Date: Wed, 23 Dec 2026 13:40:19 +0100
Message-ID: <20261223124020.355308-6-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261223124020.355308-1-rolandschober1968@gmail.com>
References: <20261223124020.355308-1-rolandschober1968@gmail.com>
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
message whose train ends before it is sent is dropped.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Roland Schober <rolandschober1968@gmail.com>
---
 include/net/bluetooth/hci_sync.h |   1 +
 net/bluetooth/hci_sync.c         |   2 +-
 net/bluetooth/pa.c               | 116 ++++++++++++++++++++++++++++++-
 3 files changed, 117 insertions(+), 2 deletions(-)

diff --git a/include/net/bluetooth/hci_sync.h b/include/net/bluetooth/hci_sync.h
index eab827dfa829..f55458e2f0c8 100644
--- a/include/net/bluetooth/hci_sync.h
+++ b/include/net/bluetooth/hci_sync.h
@@ -118,6 +118,7 @@ int hci_start_per_adv_sync(struct hci_dev *hdev, u8 instance, u8 sid,
 			   u16 max_interval, u16 sync_interval);
 
 int hci_disable_per_advertising_sync(struct hci_dev *hdev, u8 instance);
+int hci_set_per_adv_data_sync(struct hci_dev *hdev, u8 instance);
 
 int hci_remove_advertising_sync(struct hci_dev *hdev, struct sock *sk,
 				u8 instance, bool force);
diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index 3412be35f8cc..ea7a2153254e 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -1902,7 +1902,7 @@ static int hci_set_per_adv_params_sync(struct hci_dev *hdev, u8 instance,
 				     sizeof(cp), &cp, HCI_CMD_TIMEOUT);
 }
 
-static int hci_set_per_adv_data_sync(struct hci_dev *hdev, u8 instance)
+int hci_set_per_adv_data_sync(struct hci_dev *hdev, u8 instance)
 	__context_unsafe(/* conditional locking */)
 {
 	DEFINE_FLEX(struct hci_cp_le_set_per_adv_data, pdu, data, length,
diff --git a/net/bluetooth/pa.c b/net/bluetooth/pa.c
index e92e806cb870..124348535d79 100644
--- a/net/bluetooth/pa.c
+++ b/net/bluetooth/pa.c
@@ -540,6 +540,120 @@ static int pa_sock_setsockopt(struct socket *sock, int level, int optname,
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
@@ -623,7 +737,7 @@ static const struct proto_ops pa_sock_ops = {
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

