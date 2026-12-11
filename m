Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000947;
	b=vLfGE/5tR86Pwa8t3OJ0c+s/QV+Xvao6OIw8h3rIiEDeGo6uE1x2GIkBAu1GzSYFjncc
	 gV6ZmtqJir00vPYh8LriF8FQ2h0SQRv2UaDqhVL02stMvlHwQorIBIC8xfQDAaCrLc0kS
	 3FDhz8VZUBDcNYrpyBM1ifDH+T5FVeoFWLB1egVDRmx2GN9LUN/knMnzrcSO1HRLhLrBb
	 Er61gVn0VTAWOPSYHsvixL4+NPv18FimvgXBbnTznCQhbIAi3v9/uL1dw96FDdcUWaQRK
	 /8FEFiYnR1gHlXM91esy8eT8I8NniiBsryiP1OtxRjaR3Dge8YIRMhH+MycnSxR910g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000947;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=wVArRTIvpBztLraCgaBaaTdK6qZgwqx/pGw7dgu4C2M=;
	b=BSWt8qhJV79rToYOgAdhlIy3sc9B3TYGQB7G9zij40schvJaZux4FNacAz1Nj8jKC99Q
	 g7qLQIndUYjkWhVKNwqTQ3SRKts1u/ToFVKSXANy7AkSjv1wlZBkHswcBhOnw0768MYOV
	 73DzEHObHzFakC7qfItEw95JIkfTgLqpglDseHMcU1KDSmIcYM9AHBEcOBDXFDhWJAPpy
	 EjUogVzLYR9A1APW4SUdptMQTGucfYLPiK1eya1z7oovswcwxcWpat184I44Mc1NkOR3t
	 yYSb/MJeaFWVdTiWKuBIvTS1qcJms0JUTuRsYbt0t2T3SSiUqKFgm6Ff8D4gNrKE9NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=axqr0i6j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E9FD606A68E;
	Fri, 11 Dec 2026 14:55:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=axqr0i6j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD7151F01569;
	Fri, 11 Dec 2026 14:55:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797000947;
	bh=wVArRTIvpBztLraCgaBaaTdK6qZgwqx/pGw7dgu4C2M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=axqr0i6jpx6WrPoC0cRPMRzZSx3Wkt33Znn8HWSF9+ScgNbo4QaRmY9+2ygBTKVRY
	 OlAv/EB8xBnBKP7Qt25jC2+/7xK97zEWTOzBXwpN+IH1cCYXnc4Zia/nkh9cHx+vO7
	 EjtLyeyT+B//DS8lrFWHbUEwvtyYEiah8r4iKKQE+/g3T1hBaH9WLn4CQzebhmuVKa
	 BFklPMWtuwibsK9pyz6dE9SRrAxy5p2dwLwp8C0SayHvHaDkYWzqJGz3XHSp8OVV4W
	 a2u9IbjRInldJF6hJAffVvxuSnO7kc/BtbxTNDijPvkjn0QsR5Ca42OQTw5aSYx2cC
	 Xl9E222cv75Dg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	"Gustavo F. Padovan" <gustavo@padovan.org>,
	Maxim Krasnyansky <maxk@qualcomm.com>,
	Johan Hedberg <johan.hedberg@intel.com>,
	linux-bluetooth@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/9] Bluetooth: L2CAP: Set LE flow control mode for unbound LE CoC connect()
Date: Fri, 11 Dec 2026 14:54:01 +0000
Message-ID: <20261211145535.4008466-2-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211145535.4008466-1-lee@kernel.org>
References: <20261211145535.4008466-1-lee@kernel.org>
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

l2cap_sock_connect() switches chan->mode to L2CAP_MODE_LE_FLOWCTL only
when chan->psm and chan->src_type are already set by a prior bind().
When an unbound SOCK_STREAM socket connects directly to an LE PSM,
chan->mode remains L2CAP_MODE_ERTM, causing l2cap_ertm_init() and
BR/EDR ERTM paths to run on an LE CoC channel.

Set chan->mode to L2CAP_MODE_LE_FLOWCTL inside l2cap_chan_connect()
under conn->lock and l2cap_chan_lock(chan) once chan->src_type has been
updated from the established LE connection, after validating the
channel state and type so active or rejected channels are never
mutated.

Fixes: 3831971355d9 ("Bluetooth: Add LE L2CAP flow control mode")
Closes: https://sashiko.dev/#/bug/linux-00527706-2d7d-4f36-a830-fde55cd74787
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 net/bluetooth/l2cap_core.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/net/bluetooth/l2cap_core.c b/net/bluetooth/l2cap_core.c
index afa44ceee784..c29d90865024 100644
--- a/net/bluetooth/l2cap_core.c
+++ b/net/bluetooth/l2cap_core.c
@@ -8056,6 +8056,11 @@ int l2cap_chan_connect(struct l2cap_chan *chan, __le16 psm, u16 cid,
 	bacpy(&chan->src, &hcon->src);
 	chan->src_type = bdaddr_src_type(hcon);
 
+	if (chan->chan_type == L2CAP_CHAN_CONN_ORIENTED && psm &&
+	    bdaddr_type_is_le(chan->src_type) &&
+	    chan->mode != L2CAP_MODE_EXT_FLOWCTL)
+		chan->mode = L2CAP_MODE_LE_FLOWCTL;
+
 	__l2cap_chan_add(conn, chan);
 
 	lockdep_assert_held(&chan->conn->lock);
-- 
2.56.1.987.g2ec0ab4260-goog

