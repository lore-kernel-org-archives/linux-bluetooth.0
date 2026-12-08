Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749165;
	b=XzvgVMG9pDxIcrMp3RwWMFwHc+d3/djEMs8k8RsbMYg7XBydbU87PW9jhvuAAhaEOcW+
	 qdaZ+IXXB/YBtKPT7mO4eICdA9hadrMfhIjf64rupRfH2YyUTbr0M8ReW9UHfcngbHo0f
	 RsYy2lc6TDxTsqXhLM9xLeMPTv+HaWAsmrNP2rn6D1LlJ6qmCTRYD5oNC176x50dMzP1w
	 KRCLsTK8J9xDfeeh3wtAM0SAoSypA1WIa2P9khU0ez3gIkDuSTcJBgmvTuir9qipqpAVz
	 HDPzphUSV7qTBbH8c2e+6TTPW6i+8OcHvSymW6A1dB9J3s2WBGp7dmLffAHjQzKFSbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749165;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZK5uLIPkssGVDF0EsBdWN+wt8TpW/YkNSMg5zB2zZ3k=;
	b=w356A8TijOY2Ns/XGhRlnJwK9aw8WX3GQ6xLPuLGFX9n7FJvMeu3Saaz5qRprFeMXvDk
	 RLFJITVrj1joto5q7iAKMohc4N37Ft4FBkAa4XQNiSr7mvbXi/gfY23ZbBU10vQIej0F5
	 bJePxYDFetDkKOdxFwG/emlYxNKoyWcyX/2gI2z7iojfhuJWrf6maAqcaMeWPJKI/fWjq
	 7U4+q66RNQjQpKdLmDUsvBMtBem9h13DKMpVIaDTP7eCpoqCNOsG64nKICNC7VUgeE0mz
	 bfp7n2lbpoBL/TcOR0VrnUQExucaDd/kAm6+tJmK+Y0nbZ6NAUD5ypf66QGzDGmne9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EiYBK2xn;
	arc=none smtp.remote-ip=209.85.222.42
Received: from mail-ua1-f42.google.com (mail-ua1-f42.google.com [209.85.222.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FFAC606A31D
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 16:59:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FFAC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EiYBK2xn
Received: by mail-ua1-f42.google.com with SMTP id a1e0cc1a2514c-97ca72f2cd9so2414661241.2
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 08:59:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796749164; x=1797353964; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZK5uLIPkssGVDF0EsBdWN+wt8TpW/YkNSMg5zB2zZ3k=;
        b=EiYBK2xnX8P0XCRgoO/o4RHr6d2AmY8VIiwaGZjPTsjJ1bmes09kZ6IuuPl/EakNi7
         cQ7Wrmk+gxvnXoES6qtsTy3L4APpJkek2BMruztDohkPqGrq3ZOYELPJ9ut8sfUiwvlL
         uhRmV47zGsvTdCK2maOrdXfbpTsa3w1HYocvO96lph+DGX93j7O1X/Ts3+Fcf+yNeK5q
         Y1ovOnNVDjOHQrJb8cD1L3XLaa2bRoD0XQw/TC6wy3MMKDIy5HfJUN2wq6K9nFYwvkaM
         QeXPkTCOfqEsEN8n987837e020GWso8BghIj3fZW2Jz2ffcNDPvtx4SmEZJQRvuV8+Pt
         2WRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796749164; x=1797353964;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ZK5uLIPkssGVDF0EsBdWN+wt8TpW/YkNSMg5zB2zZ3k=;
        b=O2uGgHAsHXGXO1T3WmlqrTsHkVdk/LAfXtezUuU67K5kqdV+0nacePcikpLESYXxR/
         Q01wn6o6HX/iyF5kMbCKNMdYgcmJze9VfZsJ6lgh88EBrYW7jnY//z/0L98VzYc3txET
         kQ+ImyNc8O+v50hF1GI1LTSi/AtebTfmFVJy7gXcTiScnpNgC8R6UIUmJj4tLDiZOWWl
         tueE5qVMwYiLDfI/glEMqrwR/nlG8oAXa2D3nxEjr3YyftTVirxHojhY72wHMDHyuYfe
         HG5AFza4KOzOyJvYFvTWJkiae6AAkBofCHgqNxutXyXEiZxReukyGY1P0nH00Cy+SjYc
         Ly3A==
X-Gm-Message-State: AB4q+uEbRCTovG3cPAocA7O6JeQZ9X6y5rCoCaXxz+Alqfk43FUetGqP
	7uA6S7Z//aBf5MjTzaqgqFVVmiI1fyDE2kxP/D6L9A/fUgTiKylIi97av4155KHY
X-Gm-Gg: AZFdTZe6Rg5UYWIuxyeBhxUhuP0YoVzaG4ruCaQXvpJVMEKeoGjcDp+jkup9Mwty2Qy
	3p8aqohtudrk2v0OjOn2RtQmrGg/4TDWF6vQnD3Uvazzbyv8jciIkGILoqHf88iGKj7TxYWzM1t
	u4HIri0UZaWL0CB37WBR2ZBsQiD2wpFh3qQyFTYSKgqHQVtFxIxkoNaRiF7rxMGRk0VltvNJSyg
	FnsFIpTwPW5C4f4Iai6jfmTqXKmaptw+XjEwzGZQ0FPEdVXEh+lOgxXWVu5VZxJ8Y697YMcAjDJ
	KilGC1C50cZAAHlQaMYfO9ia01DTm7TPtBgz7Ah/+4fiGT2JvXTESCedJfnByGimiAtK2fGHGKC
	v7kydDE+P68UXRNFvYSxCj9B2IeJuOcSqXyigwVhJ00geIECPK9mJBHvnKAtMUR6NcZU2FpZrF/
	uzQYsCGYp8wzDX36cmPePr74PTW2GnQ82fklxrAd1glKWcQfQ3tkRka+CnlztLB6TTLbLNDnb+N
	E5K/WBtvkhnV0EEbaDZkANhjQyh4W9FLpMyxhM8IpibULaDJEwEn8oag8UzhrZcRYfaymZcOQ17
	ODjhAyGqYM7tMbXwlNaSEss4ne/KBEX8OJpXw+V8V+ogBg6J7AaH1217NUKTl6nHgLeH7O4YxX5
	GsXsCVwYsyvYT2ojnHq3/CfJUyZSPACvQqsl65AdgS7tRPz/92XnQhGQ=
X-Received: by 2002:a05:6102:5cc7:b0:7db:1c02:a26c with SMTP id ada2fe7eead31-7db1c02a435mr6543483137.0.1796749164146;
        Tue, 08 Dec 2026 08:59:24 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-99f22db0424sm6954009241.3.2026.12.08.08.59.23
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:59:23 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v22 1/2] Bluetooth: L2CAP: Restrict LE credits to connected CoCs
Date: Tue,  8 Dec 2026 11:59:12 -0500
Message-ID: <20261208165913.2736018-2-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208165913.2736018-1-luiz.dentz@gmail.com>
References: <20261208165913.2736018-1-luiz.dentz@gmail.com>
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

