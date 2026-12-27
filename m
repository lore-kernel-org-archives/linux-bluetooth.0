Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798367201;
	b=ni4DT1Ki9sBjexrKEa/Do67sLBLHWPfABgx+zfUA1qtekt+64XwvjTPujQOoG9u7cy4d
	 WDSMYz4N36qAkbNBBbxmiNqTsVyeN8DKzu9QdJYCNWBMjWkCJiPtICdEAwwOSi7ZpPPzr
	 Nnm6sDOF9Tum8XSGSvuDRVHlYjXyNPCcMm0qnAtPwPWc6SFxfqZp+Q88BQpJ6p2L0Nq3+
	 PSk+T/v6mCHvCgBMu16dYU43EVeVipHSTvd7yEXQR4yD9SYNKNuFabcAZb/U4Rulu1Gof
	 vdUg7bmY0cdvE2q7gko2vJHITmZTOY4Yxp2FwPoCqTZVPm9ZiW8Hg76LA4zcZV39CaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798367201;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dK18abRA9ACLA7xOMYrv0BpqDsZM8sxnfcZNojiDnhw=;
	b=Wv8pzipLfcU67006/mZ49j7HpNsDVfwO3MbEK+OCKLsQCp324qFAnwup6WAw1P1XrlQz
	 H+Cu5NXpB9qUUd2Jt1PRvnsvWrgh7uj2q/STYhZJZlxfKGC+aoyuTfPckmcYH1vErTvF0
	 WZ3TSXWBp4poG6GmjcTxToQ1zepxTZ/PuZ1hQ75Zv8JBkS+Kje49N+fLeM91TZNC5mQg1
	 5h7Rrn4tGha7T9fNGH1hGn9rudJagAxFbP2EPHd5bUZNbiMd/V1s8GzMkkJnErdu1t8E5
	 lCFJVW2CuBMvjzSQi5KXbB39pjHUBIEMGdDf5sTJGsXZYNljIr3GoNnG0xn0KNzWAKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="K1aH/0LW";
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0D6F606A324
	for <linux-bluetooth@vger.kernel.org>; Sun, 27 Dec 2026 10:26:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0D6F606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K1aH/0LW
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4f136311ce7so388607f8f.1
        for <linux-bluetooth@vger.kernel.org>; Sun, 27 Dec 2026 02:26:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798367199; x=1798971999; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dK18abRA9ACLA7xOMYrv0BpqDsZM8sxnfcZNojiDnhw=;
        b=K1aH/0LWAJ19slz2+vIs2+j99T6Qbnp6e4Wqi7I/dUN/OeYhdobZgU+GaMOD0vLXk5
         Zm4oMt9+l5irXr5GV76adLZrDZWZyIwMZCX7q1/J7j4JZeXYp9tQ6M3t1X0ctgM4wlHf
         U5gSIun2PdeQGWbU8iD+nDhNLvTt3/Wbscdxl7RHxXiXhmyENp1pW+UeCRRaBqn4wvfp
         Q3cj6n4jtIvLNDKgf+UWKKPWCffehXBcBhThcRm5+SsnWjjHlHPD1pJ0vvyCl413UtOr
         QG0asGUqmCphKWf9PJJt8GkGAonuptDUXE3+vDk0DoeX1gzhEcICFGZsIzPsJLFFZIoD
         z5TA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798367199; x=1798971999;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dK18abRA9ACLA7xOMYrv0BpqDsZM8sxnfcZNojiDnhw=;
        b=PFiDvaLxbA+0EeHZoU2eOYh56LZVcLRWPENtjf4ZeZRt5KrMbc3azlRQJppg3OjNnJ
         UuJ/HAOEOMVTOBn523vNA0DWovGWPOKqn/r1cq0XP3gYZ9S9t986JAl0fOLog6SsIL9h
         C/ipXaaydsREuvi+wc8NuhYUUvzV+w0y4v3accY3KXYkhTmqqA6R4ULkuIKASzBxwz6r
         VoljtN+cXftiHCiyDgTBsj/O3yUtNZ8Zisb4Eg2T1+yirg6ZSOZyHESlhYHIPq+LCVJu
         mkUoM2cNYzt90wBaxoi17E9jZ7AcsUTRqSuWdrMiLCtpUHXduPin3EJ5yLcVY5Gaf2em
         l8AQ==
X-Gm-Message-State: AB4q+uEbqhLSafGlPKXhnXlkAoJSCovI2FuN3LIkvf9bbqGWhHvlLBHi
	56EbA9s/3dFE3Mb2RYQbhgj6bVLhT0jGmar2K7u/GPwnhvFvI6DzVmzgLw2+XNgW
X-Gm-Gg: AZFdTZckCZ2F1veny4Ql1jo23vO18+nCpTS6MOcMSzF047v5BsMV3eC9Ey2+TKs41oA
	2STxxDoWdhLmzpOKAxWe59iJEim2q5dN5+3M53o/7Z/3WrBbvVL6F5QWn4fKAV2CL7sWtBJFX9X
	q/CngE93ym2xrJiR3AUpiWg/jA9IqEAj3dn/mQRygZpzpybdDeRh52+k5NtS8il+qEd1IA0dt9v
	6X1PdjtG01qU52fpB5XFOxAAk1BmfhcJI4+h8yna+qQh2YhwTni3GpvD/qR1mwrzfPykt3XoviR
	U8YjGacCG0WJPbO6xh2EwqBGRBBBsrJMaLhlt5ymOBz5HTmZI8UTnD6pesO9wf03HoVHBIXmiKo
	bKKiN11KOg7OQofsaH0b1RnVhCT/vF9x6wDXHzRqu5dDyHL3c2QEWVYVGCjrNgjV0DzyFFeoXdN
	jNZKLhabHRPRyi97iH8AHrpffj9TJc7Sf0sO0LKGieTWRuEDrVNGY9jZ0II/fdz5Ce0YBCMOKpF
	MTjALMlTDPnpQ8nXTWorUC5jXBhIRSUFpeD5zEwnhEG7kJGA+vrim4EbOV15lYl1PsHxF7X+PF/
	3QzYb1r3gwM0nFAQzPnsb0Ma3I500IkT0AUeiHfDliqFjKbvHQLTlRUjA88Zq8vTCaU5dFHGvUs
	=
X-Received: by 2002:a05:6000:41cd:b0:4f1:5817:ae2e with SMTP id ffacd0b85a97d-4f15817b04bmr10054682f8f.2.1798367199277;
        Sun, 27 Dec 2026 02:26:39 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b387:6e00:9abb:9b4e:2a14:9e95])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8187493sm35638844f8f.33.2026.12.27.02.26.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 02:26:38 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v4 5/6] Bluetooth: PA: Set the periodic advertising data with sendmsg()
Date: Sun, 27 Dec 2026 11:26:22 +0100
Message-ID: <20261227102623.3485585-6-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261227102623.3485585-1-rolandschober1968@gmail.com>
References: <20261227102623.3485585-1-rolandschober1968@gmail.com>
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
index 9880092b6190..29c29c2fef29 100644
--- a/include/net/bluetooth/hci_sync.h
+++ b/include/net/bluetooth/hci_sync.h
@@ -118,6 +118,7 @@ int hci_start_per_adv_sync(struct hci_dev *hdev, u8 instance, u8 sid,
 			   u16 max_interval, u16 sync_interval);
 
 int hci_disable_per_advertising_sync(struct hci_dev *hdev, u8 instance);
+int hci_set_per_adv_data_sync(struct hci_dev *hdev, u8 instance);
 bool hci_cmd_result_unknown(int err);
 int hci_start_pa_train_sync(struct hci_dev *hdev, u8 instance,
 			    u16 min_interval, u16 max_interval);
diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index e087adfae382..81933b638141 100644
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
index 43d02165d5ba..3132949a7f46 100644
--- a/net/bluetooth/pa.c
+++ b/net/bluetooth/pa.c
@@ -721,6 +721,123 @@ static int pa_sock_setsockopt(struct socket *sock, int level, int optname,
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
@@ -804,7 +921,7 @@ static const struct proto_ops pa_sock_ops = {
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

