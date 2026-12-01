Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796138404;
	b=p3mhWl0ltESvPSb2AOexoz3RZTBNU3/1oj3vuoijQfTuZRfrGq0tN8PxP5cHx7EMjUD8
	 72aCazVJtA8H3LUVoi7gwynPkiMRpyhzJuqjCN8jRDH0KuLT1xFrbLpgZbjxzBD8e8L4o
	 pJ1kQA0jkmWXQBj1r/oAsWXO2OI5TQrQFhJnnlf5QMm8110avdqoOBnIN2Qy2EDV/gI+1
	 434rgM2Rc7k9MjYJ6WYSdSiONT6wi1EOkqhQJZL91ze071O6g0CsT35p5pJVH7wpL1ou4
	 pV6yPEbe2MJNqQzYNyUjHPvWSAj/SGWHkgbBDR7tRsYmFgQ62gRhzs8eiU7B1PkjnNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138404;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9Sz7oZlVgRbdpFLiwz7qwppy3s6qmoayIRpCqoJoB20=;
	b=i03ylsCc0cZjYs3Emb771YN7jBRHx4RnEIxJzyteIsUvfY41uqiUJpHqFvUcWmvDcHnp
	 ATL/cgPBRJuDNl/ad6Rk3zNzTonCGW0yTNOEnTZKra6MHzZSt7RjV9pRUdbgCcwLy1VAQ
	 HZqCU4zdAlkiInHfXpxQSy37XmgJsQXPPgT2xqRoE3Kny2GbK6pdQf2LWJEjofAiY/iih
	 fXmr9MIhgE4QAuMEFCLfjUBdP3DjNvykRcvJcGoqUEJ15m3QX9FgDmHIW0/vE3e0ERMm+
	 GDhdLWW0Uu1R6+Qrb3S3ozq7sP2wVqmk5pDJyIlRvyyzaNEab/7HpK8C1nuPKTNhKeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="gH0Y/lxQ";
	arc=none smtp.remote-ip=209.85.222.50
Received: from mail-ua1-f50.google.com (mail-ua1-f50.google.com [209.85.222.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C74E2606A332
	for <linux-bluetooth@vger.kernel.org>; Tue,  1 Dec 2026 15:20:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C74E2606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gH0Y/lxQ
Received: by mail-ua1-f50.google.com with SMTP id a1e0cc1a2514c-99071945aa7so6275925241.3
        for <linux-bluetooth@vger.kernel.org>; Tue, 01 Dec 2026 07:20:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796138403; x=1796743203; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9Sz7oZlVgRbdpFLiwz7qwppy3s6qmoayIRpCqoJoB20=;
        b=gH0Y/lxQfMFdzwUpZ2v3cXAnhceULTGZRgdk9OOOuGDAWPNbKNI2D0j4+aIIstX0t3
         up3TomJYriq/enxrvpu1aZ8iBgXUwknEyiTNR/wh+8QRjAL+S7UJM9mr4n38t7iAbdow
         3xGSkppOhx6vc4eJwQ4VLkIlpj7qVBynu1O0rZJoEsezP11NczijUZrP8fbxYihd+lYH
         MR5WR3kbGdru/S/3Z/oXbC0SAqlBYLtSufWec9A8nsjJTcHNkBXwM2l/jXft4HryEc+m
         S2datCb1CIYE920sV26uCnIdbGD8duN+iC74A7zhK94uEMP+x+FmuDdVh+/wp5RhW/9X
         b+JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796138403; x=1796743203;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=9Sz7oZlVgRbdpFLiwz7qwppy3s6qmoayIRpCqoJoB20=;
        b=ftZGTbc0MJsm/6ZMpIuMY9myPWxuyO0O6lYPBVMx/MAwh3oTwcd8sPW+2KjMI7A+lo
         5xgqStw6VQn2Z7ZI/L0n86TAoZpuh0YJoSFBt21Q71i0R4Lene00CK3kdwejHrpKq72o
         EPB1QFkJaRGzYB4r4U+9hgJy/5Zlb6lFn/hoQBy2zK0agoAkoyaKigqbtKCABLRJeC/s
         xIwnENarsLzsfGlZ7SEKgRXXnppeserIkftcwPazB38W1mFXh9jJmL3e28pxSdhbyjEe
         3tSwIz/EFrwTqCXdYYT95En2dR+skpzSmOU9REoJQOaBzEUdLDch3+p/DMgrie2EMfHH
         QVMA==
X-Gm-Message-State: APuU4Z+qVupS8aGipQDN944rYF9F1CmXgZdjOw/19BmGUlnicKlptJN2
	3fn+Zju+zI5SWuQE1cO86eZw7d5RYgn8x8yCb3kQircPy0SA5nfg0xyZJ+z4PPCrNNI=
X-Gm-Gg: AZFdTZdji1p5bTqpQ1tNVCBLU/8ou1K6Sw2n8MGmDx4k9Pyy3YUV9xJzvkPEeFWSrtU
	GtW00DurDvQBNLNsC/3qNZW1NKKSDaz2VSYxBT2BBvuGvUVbIM49gVgd5Czk4L9LAUKF4yaTJ8F
	Icw/YxAOOpUTMTIX+JGYK0rZAotW6LN78yGQIlipRh+8WrslFMSsz/EQFggZE+9CgoF17jbTD3X
	sXxOU0gWfrif3rp3qkuHCrSdrkQUdTX1f0l3B4gkLxE+yAoCMShaEXFIPB557EFDBGBXla4UJMI
	+dQ6mAIN5fOARtyAO2fQjkEf8yFi6vdsvYcsx2DUrOeye6Zh+r9lHjcqxWJ9aVd0RV96aDZ9whq
	TqzIU0Nhdmbx+NeitZN6/5mLqVZiUPPD3DWhAOhL+Z/ZvlFqC4A8JkJGoLpllHIXzk4AVUnCTa4
	cxomMWeVUfAgIZ9fvtNQjpBOmHeFjdJT3mW2OMxiGmcMRi0vMIxfM9ZEtZdP8GOWxNhLWYrBQV4
	i48kLa+f/NS+2AKNWTdMbsvEoXJuKeF+uXueBdTu1yF87JLb+bPi41bRHI172DVbCQM3u3Pw/Pk
	hR5KLH4bHbSj5LuwAVcH+zc3UR7q8jffDp5uUYvlOpt+YCkTUzNbH0Ilj9BKfJvGlhfzKNA5vL8
	Hgs2gCFKJKXWytrgkWycQUg9W8Sfhab7un3fOgaMKOvGihdxQEc6xYBTa1A6j3Uo98I+8CzkiX6
	jGh/sq/ElbhS7wCYjj9WOqKg0d
X-Received: by 2002:a05:6102:442b:b0:7d0:b125:79b2 with SMTP id ada2fe7eead31-7d72b3585aemr26605916137.1.1796138402569;
        Tue, 01 Dec 2026 07:20:02 -0800 (PST)
Received: from lvondent-mobl5.taila91cb8.ts.net ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7d6e7b12eb7sm38796000137.0.2026.12.01.07.20.01
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:20:02 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v10 2/6] Bluetooth: L2CAP: Fix deferred LE channels being disconnected once accepted
Date: Tue,  1 Dec 2026 10:19:54 -0500
Message-ID: <20261201151958.1111284-3-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261201151958.1111284-1-luiz.dentz@gmail.com>
References: <20261201151958.1111284-1-luiz.dentz@gmail.com>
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

From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>

When userspace authorizes a deferred LE Credit Based or Enhanced Credit
Based channel, l2cap_sock_defer() moves it to BT_CONNECTED directly
instead of with l2cap_chan_ready(), so the timer armed when the request
was received is not stopped and CONF_NOT_COMPLETE is not cleared.

The timer then fires on the established channel and disconnects it, and
since CONF_NOT_COMPLETE is still set l2cap_chan_del() returns before
purging its tx queue.

Fix this by completing LE Credit Based channels with l2cap_chan_ready()
once the response is sent, as done for the ones that are not deferred.
Enhanced Credit Based channels stay in BT_CONNECTED while the response
of their request is pending, so their timer is stopped when they are
authorized, as only the channels still pending shall time out, and the
rest of what l2cap_chan_ready() does is done once the response is sent.

Fixes: 27e2d4c8d28b ("Bluetooth: Add basic LE L2CAP connect request receiving support")
Fixes: 15f02b910562 ("Bluetooth: L2CAP: Add initial code for Enhanced Credit Based Mode")
Assisted-by: OpenCode:claude-fable-5.2
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
---
 net/bluetooth/l2cap_core.c | 18 ++++++++++++++++--
 net/bluetooth/l2cap_sock.c |  6 ++++--
 2 files changed, 20 insertions(+), 4 deletions(-)

diff --git a/net/bluetooth/l2cap_core.c b/net/bluetooth/l2cap_core.c
index 943effc86740..411b26b3de72 100644
--- a/net/bluetooth/l2cap_core.c
+++ b/net/bluetooth/l2cap_core.c
@@ -4042,6 +4042,11 @@ void __l2cap_le_connect_rsp_defer(struct l2cap_chan *chan)
 	l2cap_send_cmd(conn, chan->ident, L2CAP_LE_CONN_RSP, sizeof(rsp),
 		       &rsp);
 	chan->ident = 0;
+
+	/* The response establishes the channel, which also stops its timer
+	 * and completes its configuration like for one that is not deferred.
+	 */
+	l2cap_chan_ready(chan);
 }
 
 static void l2cap_ecred_list_defer(struct l2cap_chan *chan, void *data)
@@ -4145,10 +4150,19 @@ static void l2cap_ecred_rsp_defer(struct l2cap_chan *chan, void *data)
 		rsp->pdu.rsp.result = cpu_to_le16(L2CAP_CR_LE_NO_MEM);
 
 	/* Include all channels pending with the same ident */
-	if (!rsp->pdu.rsp.result)
+	if (!rsp->pdu.rsp.result) {
 		rsp_flex->dcid[rsp->count++] = cpu_to_le16(chan->scid);
-	else
+
+		/* The response establishes the channel, which was already
+		 * moved to BT_CONNECTED when userspace authorized it, so
+		 * complete what l2cap_chan_ready() does.
+		 */
+		chan->conf_state = 0;
+		if (!chan->tx_credits)
+			chan->ops->suspend(chan);
+	} else {
 		l2cap_chan_del(chan, ECONNRESET);
+	}
 
 done:
 	if (locked)
diff --git a/net/bluetooth/l2cap_sock.c b/net/bluetooth/l2cap_sock.c
index d5663a4642a9..c1603495aab3 100644
--- a/net/bluetooth/l2cap_sock.c
+++ b/net/bluetooth/l2cap_sock.c
@@ -1288,10 +1288,12 @@ static int l2cap_sock_defer(struct sock *sk)
 			sk->sk_state = BT_CONNECTED;
 			chan->state = BT_CONNECTED;
 			release_sock(sk);
+			/* The channel is accepted, only the ones still pending
+			 * shall time out while waiting for the response.
+			 */
+			__clear_chan_timer(chan);
 			__l2cap_ecred_conn_rsp_defer(chan);
 		} else if (bdaddr_type_is_le(chan->src_type)) {
-			sk->sk_state = BT_CONNECTED;
-			chan->state = BT_CONNECTED;
 			release_sock(sk);
 			__l2cap_le_connect_rsp_defer(chan);
 		} else {
-- 
2.56.0

