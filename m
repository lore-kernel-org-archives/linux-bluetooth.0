Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796138405;
	b=3yrzGsWGDxHowF8mWEggRDD7CmlmJFAS7plUI8XLn9BhZMBQhkEwEQPalwmyOE9vAWcy
	 sGBZ2YsSfFeI1Zw/OrC3u3yz49hr9HekzyzJXwtlNLN066A7SSdfCDvuDwmsL8sJY7c0R
	 +sXYRSu7FoO6cb22DFpkS/K5VFLaiCBWKjK5Uly+8wsdXlUA9bx0WSJQLP84molX0fa8o
	 9BS+iV/ymY5HcO65yUOSmWQ0xviU7zYIHtu+gX6cLr305tAXA/UqRDOD4l8v4GTDngWAi
	 VaETxkC2EAboDa93t/F4uJqWm+yGds9PbP3/BGwouwZAbs//Ul+HhBthmGjmowquc2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138405;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VSeC5jI85Ky+9MgBvuoGpkGw0022u7OSCesTqD45aNg=;
	b=SgCI+mE9r/d/Snm/ynunoGIu1VKCq4RXK49tssJg5UFfwoi13OdWf9yAqIkAqC5dccI3
	 Kkoo6L9BdGAMMk4HNM7P3U10JXi+awpffJPCjM48HEHNooOOtTL3UtE3jP1KUdlioDLxA
	 apWI0RgCvUxCdBKO7x867AV9xWYwTL5vepEtlLAsBO4S6XXIrEh++BiAKpOh0qzBuYR//
	 6GyWbxAVwF+cFRAp/TWd2cDoItZjJ6wGQh2IZRGe80o9aynWaZ4j4QVd+uS9NQQThMD0u
	 5X3+pWiScPXM1WJ1d0ZExtfb5L1fW7+6+4ogsQIofOfFvlIqlcnvd7mBV6wD4v3z9SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tqd4zL6L;
	arc=none smtp.remote-ip=209.85.217.50
Received: from mail-vs1-f50.google.com (mail-vs1-f50.google.com [209.85.217.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DEF9606A336
	for <linux-bluetooth@vger.kernel.org>; Tue,  1 Dec 2026 15:20:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DEF9606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tqd4zL6L
Received: by mail-vs1-f50.google.com with SMTP id ada2fe7eead31-7d2e14babc8so6940255137.2
        for <linux-bluetooth@vger.kernel.org>; Tue, 01 Dec 2026 07:20:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796138403; x=1796743203; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=VSeC5jI85Ky+9MgBvuoGpkGw0022u7OSCesTqD45aNg=;
        b=Tqd4zL6LE/0d7jd7MDi/cxMFH6altsIGMCxYKyIF8J9PRd92EDL/bh9q4y0bLhnQAp
         P5xosMDNqLx2xVwtAP+jNP0cE7aBNdl1gMnpFWmPgJur8ThGpe/6ZLb25PzZDF6ZikpR
         1fYg7c6MrtH2HSd/aa0HmG/x1jFLOzp3ZVOJTQ9zEJ4AmH1OE+Pvve9Se1psMCIvVCj/
         TwYB0Szg70s4IuqbmZDJ6ZBhithJ1tE1oT4WyP6f5qHAMabLzO09BS7q0SpK9Fzv+SEu
         kJhBO+PBclFTAis1SdANEVz3A2SoDDNZYE8duYD7VHXLJ2oYV6xk7TYi1SMKowd+TkXG
         4SAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796138403; x=1796743203;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=VSeC5jI85Ky+9MgBvuoGpkGw0022u7OSCesTqD45aNg=;
        b=bpkHx3Qvt1LenUOrvTIxV8PhgCNUBfYU+w9GCbG3aEeTkXRVBfg+4BJIhf3AerGORN
         laknBqSdZzxWNxB8L6Qb7v+OnvuMi8OL7WwlKupG3Pg/izAojbKfgO/ta+IEx54ligDF
         rfjL+EGGhWYRsmfE8ZE6a8u+otJJ7QKhVAOfg2LxYZOmE4BwKKp0kv54DpKDdBszboHX
         wM8V3CQah1x2M6sU+N+TrtgbQNUK84zk0IdSpk6g3HcikWUd5yj/Af1VTgo5CH1gVoJJ
         mHgSq+1zQvhGmDIC1iIydWhWtZBSqTErW5exRC60f1+c8GCRJkUJqo0zVcS80gJFVFUv
         7PlQ==
X-Gm-Message-State: APuU4Z+gbXwcN0TdIs9b47iLDxHRljAyLzHh99jJIZSy7FgbQ860a1ys
	hFw/Uyr4QRsVd9vLzVBoFvAKanZ0u7R/gQwx7kYgSMkAyVeSharm/oRi8RzG9668hlI=
X-Gm-Gg: AZFdTZcLYfhfyy/ClpTTNIvcnBrfPuQMo04g4B4tZtNIn+Ws3NwYmIMupEsvEM9Emtx
	ipZaQMO+IhuPOm3Ne7OHwa3VGSLDgvanc/BmYTrWDkfJUkZ17xkzG1uTO9rFJKxfkAG3rgolcCs
	FhHM7QRer3R0B4IFa7jg8rSfQussu9d+aMPZcyx7ptnOhGRK/4TrZwk7UPl5qCSAWb20zOvqViT
	MC88fGgZ9aGMCmm/rVo57u/RarOACI901gStCEePaCa+IkVmZrG/N25VWvANSAQdmpp+NPgoBvK
	fteWPSnAjzjEivk3rzFsRbOBux2kdecKTS3x3QySxHY4sKC8ZuJgs9YfSiCow6mwVF+e4eRURfP
	J5AEPQaFZDxslpqMAP62pYyCoMnzdn82at+cAAUbn3wxIF7ta6wd5RkrME9iVzItThm5xOuk6Bf
	2lL83GzZKpliI1sU4usxVKWmR+6Drx6AnkYziEpPihhIrxPE5uLAxZt74zd7/R5S6Y/oreM4Dj+
	mbBoGdrVSbwFn5GvbPG1gmBNlqqJf7VvMxWczxLezLYQqx9YuJQH6sw/4Ft5JVuF8tFJTmA/Ed0
	F1Snk2my+JnGpwBnKn3HCX3OXSiJaVv5fV4dtTEqwq8e0yMAWYKzPu2Btk3cNvf4kHX7bU0Gksq
	/zQQ633cGCFT9BsD0dSW+k0nFER9tEIYyPOPwNJHzgT4JXaP1gABdAh/BEBRiUjWc+X+bCttQ4b
	71jK0=
X-Received: by 2002:a05:6102:26d3:b0:7cc:26a8:e716 with SMTP id ada2fe7eead31-7d739460f96mr23028373137.18.1796138403404;
        Tue, 01 Dec 2026 07:20:03 -0800 (PST)
Received: from lvondent-mobl5.taila91cb8.ts.net ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7d6e7b12eb7sm38796000137.0.2026.12.01.07.20.02
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:20:03 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v10 3/6] Bluetooth: L2CAP: Fix rejecting all Enhanced Credit channels if one is refused
Date: Tue,  1 Dec 2026 10:19:55 -0500
Message-ID: <20261201151958.1111284-4-luiz.dentz@gmail.com>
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

l2cap_ecred_rsp_defer() responds to a request that has some of its
channels refused with a rejection for all of them, deleting the channels
that userspace has already accepted as well, e.g. when the listener
limits the number of channels, like bluetoothd does for EATT.

A L2CAP_CREDIT_BASED_CONNECTION_RSP can accept only some of the
channels of the request: the destination CID of the ones refused is set
to 0x0000 and the result tells that only some of the connections were
refused.

Fix this by responding with L2CAP_CR_LE_NO_MEM if only some of the
channels were refused, with the destination CID of the ones accepted and
none for the refused ones, and by deleting only the refused ones. If all
of them are refused the response is unchanged. Whether a channel is
accepted is decided only once, per channel, when building the response
and the result follows from it, so the response always matches the
request.

A channel of the request can't be deleted before the response is sent
since it has to be included in it, nor be disconnected since the peer
doesn't know about it yet, so closing a channel that is waiting for the
response refuses it if it was accepted, and leaves it to be deleted by
the response if it was already refused, e.g. when it is closed again by
its owner or its timer.

Fixes: 9aa9d9473f15 ("Bluetooth: L2CAP: Fix responding with wrong PDU type")
Assisted-by: OpenCode:claude-fable-5.2
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
---
 net/bluetooth/l2cap_core.c | 86 ++++++++++++++++++++++++++++++++++----
 1 file changed, 77 insertions(+), 9 deletions(-)

diff --git a/net/bluetooth/l2cap_core.c b/net/bluetooth/l2cap_core.c
index 411b26b3de72..b0c0541dc367 100644
--- a/net/bluetooth/l2cap_core.c
+++ b/net/bluetooth/l2cap_core.c
@@ -864,12 +864,41 @@ static void l2cap_chan_connect_reject(struct l2cap_chan *chan)
 	l2cap_send_cmd(conn, chan->ident, L2CAP_CONN_RSP, sizeof(rsp), &rsp);
 }
 
+/* Check if the channel is part of an Enhanced Credit Based request whose
+ * response has not been sent yet, which is only sent once all of its channels
+ * are authorized or refused and has to include all of them.
+ */
+static bool l2cap_chan_ecred_rsp_pending(struct l2cap_chan *chan)
+{
+	return chan->mode == L2CAP_MODE_EXT_FLOWCTL &&
+	       test_bit(FLAG_DEFER_SETUP, &chan->flags) &&
+	       !test_bit(FLAG_ECRED_CONN_REQ_SENT, &chan->flags);
+}
+
 static void __l2cap_chan_close(struct l2cap_chan *chan, int reason)
 {
 	struct l2cap_conn *conn = chan->conn;
 
 	BT_DBG("chan %p state %s", chan, state_to_string(chan->state));
 
+	/* A channel waiting for the response of its request can't be
+	 * disconnected nor deleted since the peer doesn't know about it yet:
+	 * refuse it if it was accepted, and leave it to be deleted by the
+	 * response if it was already refused, e.g. when closed again by its
+	 * owner or its timer.
+	 */
+	if (l2cap_chan_ecred_rsp_pending(chan)) {
+		switch (chan->state) {
+		case BT_CONNECTED:
+			l2cap_chan_ecred_connect_reject(chan);
+			return;
+		case BT_DISCONN:
+			return;
+		default:
+			break;
+		}
+	}
+
 	switch (chan->state) {
 	case BT_LISTEN:
 		chan->ops->teardown(chan, 0);
@@ -4070,6 +4099,23 @@ static void l2cap_ecred_list_defer(struct l2cap_chan *chan, void *data)
 	}
 }
 
+static void l2cap_ecred_list_pending(struct l2cap_chan *chan, void *data)
+{
+	int *pending = data;
+
+	/* The idents are not unique among the channels of the connection, so
+	 * only count the ones l2cap_ecred_rsp_defer() responds to.
+	 */
+	if (chan->mode != L2CAP_MODE_EXT_FLOWCTL ||
+	    test_bit(FLAG_ECRED_CONN_REQ_SENT, &chan->flags) ||
+	    !test_bit(FLAG_DEFER_SETUP, &chan->flags))
+		return;
+
+	/* Still pending accept */
+	if (chan->state == BT_CONNECT2)
+		(*pending)++;
+}
+
 struct l2cap_ecred_rsp_data {
 	struct l2cap_chan *locked_chan;
 	struct {
@@ -4077,6 +4123,8 @@ struct l2cap_ecred_rsp_data {
 		__le16 scid[L2CAP_ECRED_MAX_CID];
 	} __packed pdu;
 	int count;
+	int accepted;
+	int refused;
 };
 
 /* Lock @chan if it is not @locked_chan, and has same or lower nesting level.
@@ -4146,12 +4194,21 @@ static void l2cap_ecred_rsp_defer(struct l2cap_chan *chan, void *data)
 	chan->ident = 0;
 
 	/* Unreachable, check in l2cap_ecred_conn_req. If reached, drop rest */
-	if (WARN_ON_ONCE(rsp->count >= ARRAY_SIZE(rsp->pdu.scid)))
+	if (WARN_ON_ONCE(rsp->count >= ARRAY_SIZE(rsp->pdu.scid))) {
 		rsp->pdu.rsp.result = cpu_to_le16(L2CAP_CR_LE_NO_MEM);
+		rsp->refused++;
+		l2cap_chan_del(chan, ECONNRESET);
+		goto done;
+	}
 
-	/* Include all channels pending with the same ident */
-	if (!rsp->pdu.rsp.result) {
+	/* Include all channels pending with the same ident, which is decided
+	 * per channel while building the response so it always matches the
+	 * result: the refused ones are responded with no destination CID,
+	 * which are dropped if all of them were refused.
+	 */
+	if (chan->state == BT_CONNECTED) {
 		rsp_flex->dcid[rsp->count++] = cpu_to_le16(chan->scid);
+		rsp->accepted++;
 
 		/* The response establishes the channel, which was already
 		 * moved to BT_CONNECTED when userspace authorized it, so
@@ -4161,6 +4218,9 @@ static void l2cap_ecred_rsp_defer(struct l2cap_chan *chan, void *data)
 		if (!chan->tx_credits)
 			chan->ops->suspend(chan);
 	} else {
+		rsp_flex->dcid[rsp->count++] = 0;
+		rsp->refused++;
+
 		l2cap_chan_del(chan, ECONNRESET);
 	}
 
@@ -4175,8 +4235,8 @@ void __l2cap_ecred_conn_rsp_defer(struct l2cap_chan *chan)
 {
 	struct l2cap_conn *conn = chan->conn;
 	struct l2cap_ecred_rsp_data data;
+	int pending = 0;
 	u16 id = chan->ident;
-	int result = 0;
 
 	if (!id)
 		return;
@@ -4195,17 +4255,25 @@ void __l2cap_ecred_conn_rsp_defer(struct l2cap_chan *chan)
 	data.pdu.rsp.result  = cpu_to_le16(L2CAP_CR_LE_SUCCESS);
 
 	/* Verify that all channels are ready */
-	__l2cap_chan_list_id(conn, id, l2cap_ecred_list_defer, &result);
+	__l2cap_chan_list_id(conn, id, l2cap_ecred_list_pending, &pending);
 
-	if (result > 0)
+	if (pending)
 		return;
 
-	if (result < 0)
-		data.pdu.rsp.result = cpu_to_le16(L2CAP_CR_LE_AUTHORIZATION);
-
 	/* Build response */
 	__l2cap_chan_list_id(conn, id, l2cap_ecred_rsp_defer, &data);
 
+	/* Only some of the channels may have been refused, e.g. if the
+	 * listener limits the number of channels, in which case the others
+	 * are accepted. If all of them were refused, none is included.
+	 */
+	if (!data.accepted) {
+		data.pdu.rsp.result = cpu_to_le16(L2CAP_CR_LE_AUTHORIZATION);
+		data.count = 0;
+	} else if (data.refused) {
+		data.pdu.rsp.result = cpu_to_le16(L2CAP_CR_LE_NO_MEM);
+	}
+
 	l2cap_send_cmd(conn, id, L2CAP_ECRED_CONN_RSP,
 		       sizeof(data.pdu.rsp) + (data.count * sizeof(__le16)),
 		       &data.pdu);
-- 
2.56.0

