Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796392942;
	b=ZqZcxMWh2yK0cHfZfytMlopImybQQ9ovKlGD8XReKkxsu5EdSkeu7hrW8V2r51frRI5i
	 Ls+Gkb0CninbuCuseIJQuDXXawUkO+xoDuN/V+CSgc5ZOpls6oq+/b7AeXT+Ci+v5ES3a
	 vF4kibsNUtkW+rzE0KcSMr9VPY6Rav8/J6g9J0oRWB5U2AQoL/7MiSCBCOP2W8JWLwn8u
	 87kOOkGGfhhSkXALYRiPLZKhwxZd2S/vYoZNdd7cvOQqnr+khKhqzs3at9lngxCifmH4t
	 RXVMZxtWI+JG8IEcvCkc7BCs8moZCnBFugnLUCM3fEZxGQmhlz27wQTyQZElA423MVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796392942;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZK5uLIPkssGVDF0EsBdWN+wt8TpW/YkNSMg5zB2zZ3k=;
	b=V7KudQoZGTVY2nMqoHnFb82Fe/6Vnlss7VpcUPesjTared0n4VYVBqVWXzQVGGL+OpwT
	 e6KYPibt/m8JMAb5eYuRTNPfKZtzCdsnXw9siIkOcpJdphMs1TjE0bruZg5YCXDNoYUYs
	 7rRgfuDgSQp4m7/bluItEdpnOs4xRsV3o2C3SVC7JOB200GYwjHggQdNHlSKM8SvE2+Nk
	 5Umog3mqsz8K0zevhGsdD7u2m7Gv9hSTrRsD7x2Uk/4+Db1MMXyR/Lc0X7K9ga7Zp/cmu
	 tYuxkHjJ5IuagGjQc4slYOqBXN8QQk04Yo/mPVnPA+avggfPzIFpQKbEPgu7eNJUGOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QgzAgvfk;
	arc=none smtp.remote-ip=209.85.221.172
Received: from mail-vk1-f172.google.com (mail-vk1-f172.google.com [209.85.221.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C917606A339
	for <linux-bluetooth@vger.kernel.org>; Fri,  4 Dec 2026 14:02:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C917606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QgzAgvfk
Received: by mail-vk1-f172.google.com with SMTP id 71dfb90a1353d-5eaaa9b1591so667553e0c.3
        for <linux-bluetooth@vger.kernel.org>; Fri, 04 Dec 2026 06:02:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796392941; x=1796997741; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZK5uLIPkssGVDF0EsBdWN+wt8TpW/YkNSMg5zB2zZ3k=;
        b=QgzAgvfkdJ6e3H0u2MxlUVKn7/v+V+uZDrI9SlS+3GwfcZ6IWmtGIl93XqafdQ0+VY
         ILcUchZ9Q26IH/RnaRhRkP7QhtvkGhrwi3UxuyETDp6n+ZBB6a7V3cKyABS4Yr56H+L/
         x6UxBx0gd7qHKG239rkaDioRCZfuWg4hjv5ldiG4/dggWvpNMY75k0ka08C+SIW6KHi+
         k0ZFa8Gjki9QLJeOhGw5ndhkK9flVZArHXTY/3sZomATM90T8tKqWQ4H2KRT+DAG4jdT
         5a2GCNfzTfvkgHpBzX3G7ZoAGsrMnSRf+/LhkPaGBgPod7+/rrGohv3d2IcJKx9t3F0E
         L95w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796392941; x=1796997741;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ZK5uLIPkssGVDF0EsBdWN+wt8TpW/YkNSMg5zB2zZ3k=;
        b=gCh1nEpg7m1gkCfPh5cSjLL8y6W2rIieneyMepJi3kLPw06CkR6At2Ngwm6t/yZm97
         5TKmWWi/2And4WmU9iuvTQJD13e0/d4CVwAbHjXSHZfPkzOZGOuVe1UUDDWv/6Pd+SCG
         Q45je6HRooDeF7K5TqR+uCaYF6WR7BoOzfqWw8/w/8YhNBfc05bV695hiKZG8BthF5b6
         RJvziVbTLpGJEKSfgtyu16I/8ekqaQqxf2VJrbXjXw8IQK/xg9Bv6Rxog8QZzmIXex23
         EVkVpxqVKiSUSHvJSMCUjkHEb9zTs3V8UuAawJjsutHdFkFkkSKAVSUfY+XAi774A2vn
         NS/g==
X-Gm-Message-State: APuU4Z9d0NIjkoGq6Mv7r+8Qrr2Q38hXYuJV5QvOAsjNZiLChw6KtgZj
	xIKNqH0sQPz1Uz+ojUI9nvBzeKUOT/XekYTvMLEQeTIeiUS7weaLjc6SGKKdpAh2
X-Gm-Gg: AZFdTZcgL8t3SjdO/J8ZwxPL4sF16mH3+Fo06YuPfo9D31Ft34KvCCiwzCnVKj8PECh
	V6EuKf0JL+achNdRtqdalyB++qlkByn31yZFWsfEfzdm2wze/LYC38ZFvylA0x/DbVnJ6BOLbiX
	5QS919+RhM+6ujd/em+NkbAZaoWUXhjkqm0bIU6erB/NPAm84N/zp2j8C0M7mLxJ9dFyCvYN+hi
	hg77c9pYGilfYV0vNtX7GzIdhfnYjQgrtQJchgmfnGVZ1zJx22FZ81r1HeOKGQnM7JkV+FTqM0a
	8GvCejPHcEhwcqd0br6YXvjlGJcx7y59j+M2n8kaMpefULMTqwap5jWmXSBirhlVGYcgJcHkaP0
	G27Biro8qycSTSawK7cMCMW2HJ+dDOH7XX6O3XAbuu28E+6JrJmUfIBSGN7FAA4C3MVD3XkGiCs
	hIC18iaxMUeLHyCBnKf6CNJizyAE3jAqhKwZJzELpvDZycmfOV/px8p9LMO+/H/gZSymdFNlh4C
	EB52sBpNGxm7gEUMArWdGhZM7GHhS+0wIiLBSTUUK6cJJVbzOHz/t2ePfmLLE9OxewUTC4UYkNT
	VTUHEY14nkaciHnSyYnjhFrbZ/y9j0L1gSNTJQvgWXt1qUgTYqmS3vGovPtfIsK+AMsM7ZTRyYo
	/utwRCFxwclnOjzoDdv/4HlVvyX2OIQzJXhjh0ipNWNBsub6DFVvbRPGUa/3DY1lpqg70lvipIf
	aK
X-Received: by 2002:a05:6122:1c88:b0:5ea:c11b:431a with SMTP id 71dfb90a1353d-5f01cfa4c75mr1889524e0c.9.1796392941281;
        Fri, 04 Dec 2026 06:02:21 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-99f22dc37f7sm1160510241.9.2026.12.04.06.02.20
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:02:20 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v19 1/2] Bluetooth: L2CAP: Restrict LE credits to connected CoCs
Date: Fri,  4 Dec 2026 09:02:09 -0500
Message-ID: <20261204140210.1149344-2-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204140210.1149344-1-luiz.dentz@gmail.com>
References: <20261204140210.1149344-1-luiz.dentz@gmail.com>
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

From: Kyle Pepper <cochcoder@proton.me>

Do not let credit indications change fixed channels or complete pending
connection setup. Validate the channel state and mode before accounting
credits, checking overflow or invoking its resume callback.

Fixes: fad5fc89594d ("Bluetooth: Add LE flow control discipline")
Signed-off-by: Kyle Pepper <cochcoder@proton.me>
Assisted-by: OpenCode:claude-opus-5.5
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
---
 net/bluetooth/l2cap_core.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/net/bluetooth/l2cap_core.c b/net/bluetooth/l2cap_core.c
index edbfb775a375..6d1f56ff8059 100644
--- a/net/bluetooth/l2cap_core.c
+++ b/net/bluetooth/l2cap_core.c
@@ -5572,6 +5572,19 @@ static inline int l2cap_le_credits(struct l2cap_conn *conn,
 
 	l2cap_chan_lock(chan);
 
+	/* Credits are only accounted for established channels, including
+	 * the ones waiting for a security upgrade requested with BT_SECURITY
+	 * so the credits granted by the peer meanwhile are not lost, but not
+	 * for an Enhanced Credit Based one whose response has not been sent
+	 * since the peer doesn't know its CID yet.
+	 */
+	if ((chan->state != BT_CONNECTED && chan->state != BT_CONFIG) ||
+	    chan->chan_type != L2CAP_CHAN_CONN_ORIENTED ||
+	    (chan->mode != L2CAP_MODE_LE_FLOWCTL &&
+	     chan->mode != L2CAP_MODE_EXT_FLOWCTL) ||
+	    l2cap_chan_ecred_rsp_pending(chan))
+		goto unlock;
+
 	max_credits = LE_FLOWCTL_MAX_CREDITS - chan->tx_credits;
 	if (credits > max_credits) {
 		BT_ERR("LE credits overflow");
@@ -5585,6 +5598,12 @@ static inline int l2cap_le_credits(struct l2cap_conn *conn,
 
 	chan->tx_credits += credits;
 
+	/* Don't resume a channel with a pending security upgrade, it is
+	 * resumed by l2cap_security_cfm() once the upgrade completes.
+	 */
+	if (chan->state != BT_CONNECTED)
+		goto unlock;
+
 	/* Resume sending */
 	l2cap_le_flowctl_send(chan);
 
-- 
2.56.1

