Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849898;
	b=diKJKE5mXg75IB0UfffPY1TkLnZGh+gz09zTm+EQyBlfcdP8Y+HIw0dmtSN+e64LzbG3
	 xO0D914YUUQl+aFOrYKoM2NGcHKaWfVegZaQ8TfJWceSSthlx6EypXpdDJGFvuEi9sCTZ
	 olm/8dLW6MrwJ4RvzERcYxEKuCDt4fDli6ePAHTzKzdPh5IlyNcuDUDqDjSS9rH22Uf/q
	 oaolpFbylugYExHZSD0BVwgdsk28nFJLC35whgoYptTMzcC1Zrtgb933n6d4n6hSfHl5Y
	 WpTiNOKtVldNm5j4wrkkA/5SVFooQM4f5FWn5ziye2t6FyVBpNnL9UmLq7Lxs7HcCIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849898;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xBkgrX7C8q510vtwtdREsg3PKou9UpVYRj/UvnFw9zI=;
	b=r3CYVHcQVETDtxSRWjtar03H4SSZbWMJAYRXV2igFCHf+y1/ZZ5HoAih1GPd+siugWZG
	 rnBwhkr+xSkgepQJvQLfoDhsb8VPBSBrSgvGOnbVrzVOSo+GgXyMdFsZUQT0uPf0I/kGe
	 A4caWbdQWro61Ey03NIvuxw4QlfweP/1H3IdVoYuY23GgXeJVz78q1RFbRGtN+sIycWyw
	 Thv4+MTxsB+GJXcFQ089GI13Rk0mrx/HA4uVIYrLBh6hz5fNOVgEg7skGww64MkdszedV
	 MToEuw2BC6WuRMcagGydCCvNhbnh/3Elc9mcrjnbA3oKFgzvm42F2gl0aE497PagwAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BKMI6Z7z;
	arc=none smtp.remote-ip=209.85.217.51
Received: from mail-vs1-f51.google.com (mail-vs1-f51.google.com [209.85.217.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A729606A327
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 20:58:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A729606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BKMI6Z7z
Received: by mail-vs1-f51.google.com with SMTP id ada2fe7eead31-7d2bf046ceaso751047137.3
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 12:58:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796849897; x=1797454697; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xBkgrX7C8q510vtwtdREsg3PKou9UpVYRj/UvnFw9zI=;
        b=BKMI6Z7zrne/aZxAkfRB0kqmlfTYL6CwNl3RyLgEh3aJYo6+yrbyN6v66xCTzgUPfQ
         B0M8nhTKz+qMI485zhW4AcHg/6c+32rL66mk/dZWjp7qiC+IA7I7x5g/BH9XSwBfQsp2
         sFfbCDTmX6k4u7cQsMujMt9PE0UKtRzaBh6Cq59YYdrIv2arISbnwyiBixUGa0KVzPoN
         nk79DZ08VgGmctQ7zPnyX4pwXCqpCDafbeg8C7Idi5u1Cs2Tjh7KN3S6uTo3+myuuKVP
         cEI32oNoaeK77yZ+VYs/Fdu9EMmUGAEJZIqF3lTXda7SuKg8ByAYKoFM8S02hDGV3t3m
         lTwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849897; x=1797454697;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=xBkgrX7C8q510vtwtdREsg3PKou9UpVYRj/UvnFw9zI=;
        b=hlaxyh0x2iErlExqtbukTR2RBVxczrkpvujfFAoPjHY4eHS0QpzzIil44BvPpTSc7v
         aP//P5Ae5Xg6h3lRt6dded0N0zZ8DE3qmZAV4vNzG2xxkiDUYF5iRjGpe28WTW7gdfBf
         3DSXDAXUzIMtZwAouXRzNGRwy61aTZvU8n93hC9v/XDIHzrZhyXak65NiqESGu3AF8uL
         qj/mr1UQWiOIHjDO2NkPxvjvo88z5CwdsmF5Z5kk/DQRMsb7fNs06Y40LoH4O7il5/71
         asbl1StuFgxpsCKjPVzfXS0/fnQoudGm+iLhgFeIHsGteEdWU6BJWFApB52TRAPICFOV
         5r1g==
X-Gm-Message-State: AB4q+uF0/uDqcuOJpscgrmhVMbxRmTLxvONQ/kuQXn8BdrrK+nDyilnA
	iIcVdxdR0xP1jj4jbPoR5rC+1uMOrUPWcgWG6fgD1ytmqDnYvoFSj6ia5frclA==
X-Gm-Gg: AZFdTZdNmKNfJOPS3oDuNsrw75Hx9D9IxCSjyNcXcK5HSBLdOJmAbXhT8Tkq77jTs/Z
	w/sMqJ3LVLTeULbX4n8LVAh6TP+S6y0SE2xqxPcSIZWDtIJanj6IIl4Yk4favQVAQdTEpcfpJqf
	QPZI3YhNF0FM7eYiPDAXV1kgsE1JVr3VOqk/Y0Jsl5N4ENV5fUwsluABBsD7Rl3NM2qR7MPidgC
	bZDPatMv5GrDKpTiWBemrLoKSfczZPAqfDbwZCz8j+5dm85XIec3o52X6ntVmj7rdF9bXfzZX0U
	LWz1wPA/mxmWHIRF8B1/qdaCJPRFLaszSmvOO09UuPAxRUqcIfN5VfRyzGuZFvU2HhpkfcYbJnK
	9dTJHHh6ysv5083YTGFqQW0foqeU6tP5ymEXhqyXld4Qn4Z7wPtB4c8K7UOToIJxC3lxbA1lvRm
	nx31uKSFrd8Ew4R3KznJyxYigiTZxAaTPDp77hrQ5PFNGiQFpSc0NI0jP6OYjjUHvmw5lgbFWXV
	YCf1wRubJ35J97YFmc+QRUoYUDb169bbU3VfpZHn26lcKk8Qk6jTh8LSBjA1vYJngAsyQxHGEzj
	1/9oPq1/DMM0AE2uxrpD9yaYn4aAP2guVI5n/cXQq7dvfSxOhIun84v3GEd8Tfgjv1eG4feGY52
	m4ExaHNaQfuUzGj/3rFRWw3BTCmM1RCf28AfQp9L1JaZbZ3cJ6/vTlQ+XSoty/NepbQRIizAhhy
	pL
X-Received: by 2002:a05:6102:2912:b0:7db:27aa:d702 with SMTP id ada2fe7eead31-7db48eac199mr2078046137.8.1796849897152;
        Wed, 09 Dec 2026 12:58:17 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a11031848bsm1117620241.12.2026.12.09.12.58.16
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:58:16 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v2 2/3] Bluetooth: ISO: Fix BIS receive QoS overwritten by the listener's
Date: Wed,  9 Dec 2026 15:58:04 -0500
Message-ID: <20261209205805.3324074-3-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209205805.3324074-1-luiz.dentz@gmail.com>
References: <20261209205805.3324074-1-luiz.dentz@gmail.com>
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

When a BIS of a synchronized BIG is accepted, iso_conn_ready() copies the
QoS of the listening socket over the one of the hci_conn, discarding the
receive parameters set from the LE BIG Sync Established event. The socket
then reports the SDU the listener was configured with, or 0, rather than
the Max_PDU of the BIS, e.g. 0 instead of 120 for a 48_4_2 broadcast, so
userspace sizes its reads wrongly.

Keep the receive QoS of the BIS once synchronized to the BIG.

Fixes: 1d11d70d1f6b ("Bluetooth: ISO: Pass BIG encryption info through QoS")
Assisted-by: OpenCode:claude-opus-5.5
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
---
 net/bluetooth/iso.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/net/bluetooth/iso.c b/net/bluetooth/iso.c
index e945bd2b33e5..1ce321c9afa7 100644
--- a/net/bluetooth/iso.c
+++ b/net/bluetooth/iso.c
@@ -2605,7 +2605,16 @@ static void iso_conn_ready(struct iso_conn *conn)
 		}
 
 		if (test_bit(HCI_CONN_PA_SYNC, hcon->flags)) {
+			struct bt_iso_io_qos_ext in = hcon->iso_qos.bcast.in;
+
 			iso_pi(sk)->qos = iso_pi(parent)->qos;
+
+			/* Keep the parameters of the BIS reported by the
+			 * controller once synchronized to the BIG.
+			 */
+			if (test_bit(HCI_CONN_BIG_SYNC, hcon->flags))
+				iso_pi(sk)->qos.bcast.in = in;
+
 			hcon->iso_qos = iso_pi(sk)->qos;
 			iso_pi(sk)->bc_sid = iso_pi(parent)->bc_sid;
 			iso_pi(sk)->bc_num_bis = iso_pi(parent)->bc_num_bis;
-- 
2.56.1

