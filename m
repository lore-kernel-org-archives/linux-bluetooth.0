Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658579;
	b=Jg9g1FrPa4qFuXMukg2mVKXGHvuH5rWDU977CM61A+GyBHp+XhcyxVahOi9gASnwVeHr
	 UF6NJ0MXYoFTmyXX4zrFHH3c+PbpSTfxBs9anOIkRqJO8t4QfHIX+AW2ztC4NqJjw8hf+
	 dzjQLxQVik2BDIJ2IF7RTFjnjC72a1x8zCXLXrrh9xOi0NWWK5sShr2qOFBEnd26cGBHn
	 kVMJJ56J93dCs/LU0651TfL8GzQW6ggxkrjjzqDzeDTUF8SrBipXcc19GXoGfagpr/j9p
	 2J5LwxjaGhYY7GpqJcaf/trf/y8II2SUm04DPyR249MXK+TxdLON6KZA+JL523NQCzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658579;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=VGLxI/Y5kyTr9m3VPGCjlpRqxUlXRhjYmiNWjaebAgw=;
	b=ahSSlb7uDLLTFN9usqh3LomOb42zjjFmnYSehktMFlp30kwfY3HIpbfOCY9w0Lfiha4N
	 e+lTREJXQx4+KCUDScwG1pDh4tn/JAGjny9CaP9TYOXfPnCqzcKfhWIqYJEHfsLWGwnSU
	 coDD0z/6mIf3nfvj0WMk9NqINNf3Ue7y4x0jt5HhaeGXfKK3zsx/sD6NadQ4jlG8BwHOR
	 +neW1WDEgjodor+eiTHFRPMzHzNzHIOmi9qUO0kxRpSie16j1N/KXTTgd9shG3Zeoy9Cs
	 CkABEaCAFnBuU/im32sP75uAWd5hvaj22onxM/p9rCwMbmEQCQQZ5vfeKxHUl4xmslA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y0E2sI3O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 112F5606A322;
	Mon,  7 Dec 2026 15:49:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y0E2sI3O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACEC11F00936;
	Mon,  7 Dec 2026 15:49:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796658578;
	bh=VGLxI/Y5kyTr9m3VPGCjlpRqxUlXRhjYmiNWjaebAgw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Y0E2sI3ORB1JnTbD1WThyUEea3UI8fGN75aS4KrPm4E8TQaMuO1g18TOV2A1seJP4
	 7izkepMgU1CN1nXr778ILSQ7EZdBcaPhneS9hVYFTSTsTZosJiLDZbE9NJPs3t0qi1
	 gMoqLh+b2W9n6+EUqnGwcER1SLfI5nii+zJ1FTeUO5+i/Vv0Gn0nenL+az+DZLNDaN
	 YsdJEYUViY7K+d+DqO6PNyfO4ZKL/8bfcRsH83bp1Yl0OOSKkE5BECFjmhD9hgBsBY
	 03x4XbKqNOxtS/et+rW4gE+rDAu0VqGq7azTV9/JcjgGaIF3Bz1Ao51dJgs6VFyfDT
	 edwwc73ndm20A==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Jukka Rissanen <jukka.rissanen@linux.intel.com>,
	linux-bluetooth@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 03/10] Bluetooth: 6lowpan: Acquire module reference before setup_netdev()
Date: Mon,  7 Dec 2026 15:48:24 +0000
Message-ID: <20261207154915.2417-4-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261207154915.2417-1-lee@kernel.org>
References: <20261207154915.2417-1-lee@kernel.org>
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

chan_ready_cb() calls setup_netdev() before acquiring a module
reference with try_module_get(THIS_MODULE).  If module unloading is
already in progress, setup_netdev() can allocate and register a netdev
that is leaked or races with module exit when try_module_get() fails.

Acquire the module reference at the start of chan_ready_cb() and release
it if setup_netdev() fails.

Fixes: 18d93c176641 ("Bluetooth: 6LoWPAN: Count module usage")
Closes: https://sashiko.dev/#/bug/linux-1a03ff19-6cce-480f-9ce5-0cce68e1bc7f
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 net/bluetooth/6lowpan.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/net/bluetooth/6lowpan.c b/net/bluetooth/6lowpan.c
index dd9283e97e8c..655e51856edc 100644
--- a/net/bluetooth/6lowpan.c
+++ b/net/bluetooth/6lowpan.c
@@ -742,6 +742,9 @@ static inline void chan_ready_cb(struct l2cap_chan *chan)
 	struct lowpan_btle_dev *dev;
 	bool new_netdev = false;
 
+	if (!try_module_get(THIS_MODULE))
+		return;
+
 	dev = lookup_dev(chan->conn);
 
 	BT_DBG("chan %p conn %p dev %p", chan, chan->conn, dev);
@@ -749,14 +752,12 @@ static inline void chan_ready_cb(struct l2cap_chan *chan)
 	if (!dev) {
 		if (setup_netdev(chan, &dev) < 0) {
 			l2cap_chan_del(chan, -ENOENT);
+			module_put(THIS_MODULE);
 			return;
 		}
 		new_netdev = true;
 	}
 
-	if (!try_module_get(THIS_MODULE))
-		return;
-
 	add_peer_chan(chan, dev, new_netdev);
 	ifup(dev->netdev);
 }
-- 
2.56.1.915.g69d5ec7298-goog

