Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796398278;
	b=kcz3QG8xnNxfa/armQHpDZQ4QVRf8P9dbkSpaMLqfRQZdOxAdV+vNzDeA3ZrOZbxU+Fl
	 ozrQpv/sNuO8vyyLZtGrvYzdnZW1huVAUmiFQwCFo8khMnr1lWo4/N3ngFAQjzIG9nfbJ
	 fmRoVn7x5dtJuGOLbWfD2mVJGUYNaTyoI4v3UYeHJ5FnHwsWEOtmflt2JY2ihDDWZndTF
	 uaLAZwGcI15D5KpYbyQvIWy94OCnn7qU53z3kTrkAkjGJbTVqnASJlQKAAWj/GypB80T2
	 wZZfyovhwj87+gQpoubcJUrnhUHVGdMoAmbeRhYtUXxcYhmtf0zTq9CSbOy2mMI7gLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398278;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZK5uLIPkssGVDF0EsBdWN+wt8TpW/YkNSMg5zB2zZ3k=;
	b=0NflX9xKjJWrwwlBmPxuukpSQsRLiujEwKFEmpqu/z5ANtmVfojOvrMWzS4WAmOpGzVu
	 bsnGcyUdPbHmWwRyzymvklahN7unQ8T+0EJ3oxjl5Y/AAV8uDfCO9z2ubxE4NN5E11iBY
	 EOdhEZvmKfOGNUokHec7ukujmkK92S+Jq0tmXB5z3WxrevQQs8LhE5WVIlIVKetwb7Poa
	 aUoWvC6O5qgPhJcHDV7AA/wpPd4ROWn8wN2T9nLpffdqxUTjGLk5Hm9GZYtSII6sBXuOv
	 eZK2IF/ZseErla/QkLN/4voOtGuHNik6W9T1pefXWJRBIjBguKSD38SewLshp0xMutQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xO8zJI4I;
	arc=none smtp.remote-ip=209.85.222.45
Received: from mail-ua1-f45.google.com (mail-ua1-f45.google.com [209.85.222.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D806606A322
	for <linux-bluetooth@vger.kernel.org>; Fri,  4 Dec 2026 15:31:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D806606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xO8zJI4I
Received: by mail-ua1-f45.google.com with SMTP id a1e0cc1a2514c-9912c47367cso685267241.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 04 Dec 2026 07:31:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796398277; x=1797003077; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZK5uLIPkssGVDF0EsBdWN+wt8TpW/YkNSMg5zB2zZ3k=;
        b=xO8zJI4ICTKiHRs/QGysYHppXIWlOo2C9Ja2z7m5OGjQBOV+F0ZxckJ4ffaRrgUULZ
         fjD5eCf6JNsOS9H0bIgNpe1m8YlNsYkCFg/4/CfLpM8Uux+eBuWDYV9ISm400QLb+C7Z
         gpsdc2NmEDyAwSykvZ7MOMR0XJ7FIJdh5VRbfVncusEmIXkG15hR7HJGTJcZPdwreYoW
         u7UKsasFBYb58/N/Vlf3Rb+3VLdqqV/6KUERw3fZvngd8ALBVisQEOs13WlL7u4MFghK
         pWTUZHDDe8NEnJYtXGwUjn7uKdM00fIlo6PL90ft8s2jUtTNbw6kXaJoXhEPYGVYtOLF
         20WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796398277; x=1797003077;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ZK5uLIPkssGVDF0EsBdWN+wt8TpW/YkNSMg5zB2zZ3k=;
        b=Zpa3tBkppKVki7pmWaaADCIEK1zoNBY+o8V+GRSxhfCfj9WFvT8DDI1+kwJSr2vlOB
         /01y9yyscmWuZXza10qyqIKkwtPeSCNW245sdSi44ncb+NTriE2PNdxyN2lghZPAD+Fz
         gTXF5eUTKSPoLwz97M8rC6vCuqkEad74+q0e4YTynDCmhxYP5kBsiGqkm2gZUU9j/Gev
         3wre10X+MHNW5anFeLibTzeBUy+SzVGPsz+Vqp9Euau7UojxbL+wf/zQt6wArdz7nEhf
         kPv8sRJzJxH6Nsb5cdbfe71r0PpxvEBCaZRnVt07g48i5xTs4seJrUk0psXyY+gH8Wwh
         1oJA==
X-Gm-Message-State: APuU4Z9QNnKTiZVn727WuAxbE0jy77vMB7g7sLeEUmI7hsl5XeA6Sfg/
	RDpiLTG71phKkhE0MeIL2UadVqiwAdPHY+WYh0grFqR2FL5/xIgBZAp3C50SVFJo
X-Gm-Gg: AZFdTZd5hvCq5f7kj4uWcbLjexWMoRMbhUu6Wfj/g3gcD5Ql/lk43eOG2CWMak4/JLV
	pSnY4WNX8QNxPQzqMmy+ZX2h/iM/DUGZ9lB9dXZoH1OcCGSoYAu2/E4PNCGINqSIWeDEKGEXepg
	rqLbWE6ufkgQO2IRV+VTl6WS9RnIdQblvM9Ii0U3tTZpv/+YNC4Je9Qy4ojhQ9mFd395/D9RyJ6
	KU2PDMJtvsjrlwSGktexHYIFvbU2ZPJnVWEIj/3v0LSY2PsqsC8sLNws/lu0kPwgkk+NrSd30mZ
	7ZMmB3HRGfdZ8z0nIiZkqQPCRmMd7tncSO+XLD9OLbm6TgnywxPEjTwLP7AYpPJ8CDGV0d8sbzp
	d29zSWMfIW3fHkUkK7zpVPNBu9Ja9PHWINzynTxLxj2CMN7UzCjZdu+63UdT8yUux3lzSM6IyMZ
	AWt+rcThiSrk2WNQsm6voE0/v4m3YS0Mr455kOpLFg3De2CapAWG3HaOFm2AAewA/8gwveX1zqS
	IJRQ93QVpzFdDyR8/VUdA8W9XbfEYGFKX4LZnfimFH6WKCmYWOIPJxq7T9Ho8B3uboN2EPD0qos
	4KkJu12CYUEpeM3/xstLvkOMOC6g5iHlxPiJNsc0gYLlyK/tZsnUCDFvPy+oikdWiLjcLNgeOx1
	hhtdcVfk7obAsUNs3xZ+ua7E0XgyAe9Bgwyq3lmCsI5F1auufjOP3rmU=
X-Received: by 2002:a05:6102:3fa7:b0:7d2:cc91:1aaf with SMTP id ada2fe7eead31-7dad6b498bfmr4191848137.43.1796398277190;
        Fri, 04 Dec 2026 07:31:17 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dae927925csm1347436137.0.2026.12.04.07.31.16
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:31:16 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v20 1/2] Bluetooth: L2CAP: Restrict LE credits to connected CoCs
Date: Fri,  4 Dec 2026 10:31:04 -0500
Message-ID: <20261204153105.1183145-2-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204153105.1183145-1-luiz.dentz@gmail.com>
References: <20261204153105.1183145-1-luiz.dentz@gmail.com>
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

