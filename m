Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797948455;
	b=QAvr3EzTJSOxXQ1TSfHaHYU62c/t13QV1QikgCW+bT6Bzr5T/Lxzzb6jCt5ox1O57Ryo
	 0Oh64zgW9iAKVPiNsWnynuav2sPnMeU91KpKkdH4jhTPoWPo3NPlZZrTDxkDYhLV/ZPNx
	 aOJtNFJjIF8J50RLbYJbe6WonWNqAG8w4FsqPAyCu5e5Ae1G4W/0WtZ+YM298il1QLQAq
	 jwXyolJV0tmOYDjfdVX9vlvvTu4b6blOEc9BTMJMFZjxUhsGEm7PAUaFlAdFo83HN8ET0
	 D3k3Fu8rQJwOMER+DJDOBjyQLJ8ZF/+E+cdqwPgjOkNc8U3dahGaPKGnw3eo2l4t9ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797948455;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gQO+rXEI6KC1ybno7E38BFkQcWqFwZSPgX5XL+8TPaE=;
	b=h8uAuUwDILR70mQCrAhPtWmytjVl7Jbe2dU/+KoAvNyEPIBTeh+reUXm6yVDG8mudAnb
	 EODlWljz+ga+myZF1jpD2J7G6D7wuTzen73rUka6qqiAOrHex0R8AaoWokDBbvOZdZMyI
	 saI3DMN0U/NzmMXQfUE6T/wQ6GiZNcNU2fIRgI9jrhPylFgAmm+CXvRM45+t1d5D8ZNKI
	 jCB+YueDCSEXcv0+vSWFsVnGGDcN5Nv2JK4DxMjrxHFNC2kSu7pj2jkkJVAvQ4gGKQsq5
	 dJJ9soXHmhPxZqfK7uG5gX3Kki4OXDCx16tQwupGBN4Q0fpOfQacFCdi1hkF7QUdN7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cOpZ8vLz;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 239BF606A337
	for <linux-bluetooth@vger.kernel.org>; Tue, 22 Dec 2026 14:07:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 239BF606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cOpZ8vLz
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4eade3d8aeaso89035f8f.2
        for <linux-bluetooth@vger.kernel.org>; Tue, 22 Dec 2026 06:07:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797948453; x=1798553253; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gQO+rXEI6KC1ybno7E38BFkQcWqFwZSPgX5XL+8TPaE=;
        b=cOpZ8vLzzUtpLsRPudd0eyPNHrBl6+5akFJvRn7+uCA6AlpstPb6P8JmDqQFPGlCsX
         Z5nY/cAjCv2u5U80UZFNNmih6qnR8MfP2F/AGXcCAgdKnoVOEncjCnRG5Jr/6Y7b9o88
         eM0MSIhkLg7kqJWtJRoELjUXI5GZ+Y6g5ZApVJB+pBvS8dCKuYLF3Bd1PqRtXtC9vlgK
         ETNiK3mZYff9ikSsBYhWdBP0gatUoZHv4Zht96FHnRujetlA1heVBix/aqC0s3nz6a9G
         yB+1lciq0frEzzlIWkE49Uu3Gv5zQk0rGJDuxkXLc3XsPT6aKFY95AMSCZH1CJVupFsI
         +ezQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797948453; x=1798553253;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gQO+rXEI6KC1ybno7E38BFkQcWqFwZSPgX5XL+8TPaE=;
        b=CDkIyO+p0sao+JjXAZCQoCw8nXvSdnYVw3eqbdGtllasbsJktJNDuv3Tz9l2YZMhl8
         9F55K33dRvxs5+04PNwpwRq9YQ5Oaen2tLXJ/YoGq4n8mEnRQjvr3hbPQZc+fRiyYbUI
         padmOuLFtyj5IV7Da7Pf5hdbr4c2gY7pdXfqcREfEQXxeGID0Kwy+FQHTVtp0emdR63G
         U6lkd3BVt+RM1xvb1Ae9l7y0euVtCR8jFxhuSMwvFEN6/iV5QzEm7Fq+bB5GHkqUPW45
         PrloFL2WasUMaiegZJc18nOzwJ+zflQseZmGF2c35EPvmSvBErP4wIL46UBM0rYoWisS
         fZMg==
X-Gm-Message-State: AB4q+uEQwg7/kTh9jVdWaxsXGgUfSrzfW4rV/liTxJOs3JrGrzpL1FzP
	6BAEpgK5h0YBMZk6veZ1uQMz+FL+iN5eGmx9QMIpCKYHFbf7uB4LGJy1F4KsUeiZ
X-Gm-Gg: AZFdTZfZ4CU6DMND607iseTujW7h+obEAfjwmVvnBsAi8DVIB6hmvkxSFDudLH26nET
	v5g5/2BaFp8jUAGaaLoRneHKL0anCkdviuNV5r1wCutssOnDNzdMu28CvxVMYQa/C/VL7A6lL57
	VjtPkQddu7NWtqHQmxgNHFtPt9ysPMHdSixBoVP5q0olEaHYbZs8Zn16yddGpLGi+r/cQlNwNjX
	KFAgxNAxQvUjrmZf/kbKskuuZAnbD39V2/vOyMWDXphIRdpZmuPYDN8pTjDIWvqrx7HKa8+se3C
	xYpC1xXhRn5XyPRTQ7V/5rG7uVbPjdqPAwFokTCxAf4ICL8fUcFoIajpkiOxzEcw5zGoSQEu1Ac
	q6dQVh22tg87JaubTQM+ek6ZBX+TmBWrZZSZLrl8xUeoJj6nV4/gkZVCGooAFBlMrXThjsCf40k
	G9uWnYl2ABSD+6TjWsx46060F+4xX4WMvjEtMj8wisHST1Nz7A01UGUksX50jA4c3PQgpI4Ew/C
	+ANcdNskcr+vWIh3FS1SpqsBn6VTULQa9jMvvUnJ7oiOXnIRWbXZqMVmebzvTQzm9L0h0AlfUS/
	2wYuCjFjDlkjdFhCK25/T+saS348b/qnxE4iEHLy1h8JnJr3xj2okLchtN9cH9JgZFDsCpUpBCc
	=
X-Received: by 2002:a05:600c:e558:10b0:4bd:b4f2:264 with SMTP id 5b1f17b1804b1-4bdcf895a63mr28090935e9.2.1797948453479;
        Tue, 22 Dec 2026 06:07:33 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b3a5:7b00:6edb:a554:bdbe:1b26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f95dcsm301629175e9.7.2026.12.22.06.07.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:07:33 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH 6/7] Bluetooth: PA: Set the periodic advertising data with sendmsg()
Date: Tue, 22 Dec 2026 15:07:17 +0100
Message-ID: <20261222140718.653612-7-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222140718.653612-1-rolandschober1968@gmail.com>
References: <20261222140718.653612-1-rolandschober1968@gmail.com>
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
reported. A queued message is counted against the send buffer of the
socket until its command was sent, so sendmsg() blocks, or fails with
-EAGAIN, when the socket sends faster than the controller takes it.

sendmsg() fails with -ENOTCONN before the train is started, since the
start sets the data of the instance, and after the train has ended.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Roland Schober <rolandschober1968@gmail.com>
---
 include/net/bluetooth/hci_sync.h |  1 +
 net/bluetooth/hci_sync.c         |  2 +-
 net/bluetooth/pa.c               | 80 +++++++++++++++++++++++++++++++-
 3 files changed, 81 insertions(+), 2 deletions(-)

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
index 6f19bcf5778c..361a33967383 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -1900,7 +1900,7 @@ static int hci_set_per_adv_params_sync(struct hci_dev *hdev, u8 instance,
 				     sizeof(cp), &cp, HCI_CMD_TIMEOUT);
 }
 
-static int hci_set_per_adv_data_sync(struct hci_dev *hdev, u8 instance)
+int hci_set_per_adv_data_sync(struct hci_dev *hdev, u8 instance)
 	__context_unsafe(/* conditional locking */)
 {
 	DEFINE_FLEX(struct hci_cp_le_set_per_adv_data, pdu, data, length,
diff --git a/net/bluetooth/pa.c b/net/bluetooth/pa.c
index 8bd3a1598c45..7253ad688c00 100644
--- a/net/bluetooth/pa.c
+++ b/net/bluetooth/pa.c
@@ -486,6 +486,84 @@ static int pa_sock_setsockopt(struct socket *sock, int level, int optname,
 	return err;
 }
 
+static void pa_send_destroy(struct hci_dev *hdev, void *data, int err)
+{
+	kfree_skb(data);
+}
+
+/* The data is that of the train the message was sent to: the removal of its
+ * instance is queued after this.
+ */
+static int pa_data_sync(struct hci_dev *hdev, void *data)
+{
+	struct sk_buff *skb = data;
+	struct adv_info *adv;
+
+	hci_dev_lock(hdev);
+
+	adv = hci_find_adv_instance(hdev, PA_INSTANCE);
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
+/* A message is the periodic advertising data of the train from now on */
+static int pa_sock_sendmsg(struct socket *sock, struct msghdr *msg,
+			   size_t len)
+{
+	struct sock *sk = sock->sk;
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
+	/* The start of the train sets its data, so not before that */
+	lock_sock(sk);
+	hdev = sk->sk_state == BT_CONNECTED ? pa_pi(sk)->hdev : NULL;
+	release_sock(sk);
+
+	if (!hdev)
+		return -ENOTCONN;
+
+	/* Counted against the send buffer of the socket until its command
+	 * was sent, which limits what a socket can queue.
+	 */
+	skb = bt_skb_sendmsg(sk, msg, len, len, 0, 0);
+	if (IS_ERR(skb))
+		return PTR_ERR(skb);
+
+	hci_dev_lock(hdev);
+
+	/* The train may have ended meanwhile */
+	if (pa_pi(sk)->hcon)
+		err = hci_cmd_sync_queue(hdev, pa_data_sync, skb,
+					 pa_send_destroy);
+	else
+		err = -ENOTCONN;
+
+	hci_dev_unlock(hdev);
+
+	if (err) {
+		kfree_skb(skb);
+		return err;
+	}
+
+	return len;
+}
+
 static int pa_sock_release(struct socket *sock)
 {
 	struct sock *sk = sock->sk;
@@ -571,7 +649,7 @@ static const struct proto_ops pa_sock_ops = {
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

