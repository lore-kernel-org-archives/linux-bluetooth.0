Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614716;
	b=Y/qZvPYBHMhYEqujjjfcPJdkskwtVOTR//har0gwdFLoTHW2RQs3ucXHiXJo9gqCxiek
	 Fg6kRoXaEBBMnpEuyx9kMgpv3LpkjVJYrlGt9S4ZRAPST0CUCqv6gCc7vZMOGgm7lPZQf
	 YOpTCN+cEYbwm0WEl1T4/v3YQT/zidir48XUDGGQRCWWXqQh6TND1DrdJwAWQDwK5D7Yl
	 5BNaWCodr9/hL9FgJ/zZbJ9tZm87GW2MBizef/psUw8Zzh1hKnymzkljeRkhiuYYhdUmG
	 EXDr3xe4nU7fyIw2h5HupOaopPMTWd+oeM6wnZgp9cv4EujHKx80AIVBuF0wpYqB3vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614716;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OYgDSszwsZkhVNzdqkwT3+n2dg0j+zoBeCcWOTiLEDc=;
	b=k6Y1u6pqNG2s2mjTecCeuMCdvpAoWoKXjkw37YfHt2zpH1i5/7su4IRqY5/44rW62Yyn
	 z0l3zapAa6JVZROWBm5tpnqrVk7ncFQEoXSS9D2U2juhn0Jd7Jvu1DRSqkAIZM1T3jLxJ
	 4Mxcf9OphaPXLDnRtyr82UXjF0wrRZGTCu6o/ZvyL3pWdsDgT65643/uP61aVWlj8Y1NV
	 2SdPEgXFxx0A7xP4PlUDTZ2VT5QbLcexz+l3b13Ozfpo05rSvH1/X8aiRHAgYeLdHM4Hd
	 H46ro+wG923w83lZP87m+yMOGeoCfpbIRxxbgc7eHIjrtldEBZcEt5H/Fhfas2VAmqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DUb847Zg;
	arc=none smtp.remote-ip=209.85.222.51
Received: from mail-ua1-f51.google.com (mail-ua1-f51.google.com [209.85.222.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A528B606A32E
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 17:25:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A528B606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DUb847Zg
Received: by mail-ua1-f51.google.com with SMTP id a1e0cc1a2514c-99e145569c6so471150241.2
        for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 09:25:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797614715; x=1798219515; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OYgDSszwsZkhVNzdqkwT3+n2dg0j+zoBeCcWOTiLEDc=;
        b=DUb847ZgKk2L5HTG3DFh+LcpGmMsQwYq42Jq7Skr3hw8qL8ciX2rllt7IVlJYIzi5z
         V68eEFSHndF5XJDnweXzRYNxiOqkG2AQJzEVz6rcUQtPQBUkuSTuW8d/y9t7q+8gTERB
         c/IYlWNXYVWlBfMu7Iq7iF18ylnmWvnEMikpjMER0vqgOWhtTys0yZRMyCHQe/x2XQM2
         5+r0F7d2YfdnSHlhkuVGBAzjNrsAxnmv5fT7OQtBBk/uSPA7+5ylZ85w3nR5kXLgTuTq
         SqYDfxNHlFb2w9hIpk20hAc4p4tqzGVNYauQx6CBJdnybJEcj+wvzcgkiLJIGGWIF8CD
         YwOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797614715; x=1798219515;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=OYgDSszwsZkhVNzdqkwT3+n2dg0j+zoBeCcWOTiLEDc=;
        b=mnK/Ar3Z8+VxAiOl2+VQDgN7jYPKXSbWyOmgpQQ0bM8kM4/rVi8e3NaeOoLgrx2T1n
         27fWneoOd3YOGWoX6X9EpA3us0KTa3wgk9u9DNUD5vUDiv7q9Zn8DxfDI0yvszVCvV0s
         /6CheiZrvF6QE4T4W2sIvEzvgqGhKq6v1ETfXe7/MrpgNDCbC9/l1YNVBKzDhQeU3h3J
         eWBrd/emNVHqfG5/mSc4eeRkZ223/vzXg2LS9oXJtfsY5DwqYTl8dBTqTJEcf7ZQsy9z
         C1lJgcvjYjeKbIT3bAClwI1UAzXXvWYPdX/OdqoFhHTr9R2XbZxidVS+e+iAn7tknd+s
         4vHQ==
X-Gm-Message-State: AB4q+uEV+R1YCjYE/GRy+biN0BCChGi1X0wrUqOBqO4E2LJXdniGBMOc
	bkFAJIqXFkjzhbiaDyKhnR0kJWd5wkl1/xgO/0xD/El/uhDNgRUKPtKDEN71ov8+b+g=
X-Gm-Gg: AZFdTZeaGEACwLelyW+YT76p9ZxCoMd+Qoel8GP6AkUDYdNeLxQySAQARS7wVlUGAJl
	bI3SEVgMc00JM/lpL6MA4BqbRo6PnQGUDz8j7a7eFJ19NsKC6h3qT3uDgZ62fRvHb0m9+JVSddg
	1AOxH6q4otQt3j6KNodz+gyXsvUvLCDYk+tvsJ7dWbic8+TbdmeyZJYJqsNx+VUihC+oqfcEmEZ
	00WjkeP4Cf0oD7W79v7F9LQG8ct4Vyud4CBFuDzJ73KpYOaP/rGYGsgaWJzeAs4UkQmb7JeXPf5
	PHkJR49tvQmObHDIiqXBUGLX5TU5wJAdlVTtkr/Edo/qvzVs1InauYd/GlykQsaWKD6rJU+0ejN
	RX0PTHBRUNWmGe2aoVnxq2msY/LE2/XwLqCSGChOfBy+6wx82OgG6s1qnLZu/qfyrKs9NdR0ZCV
	8mf+SMML+zul7Fgk3pOkbr2gDiETD/6HRJv68gCa5lbIst86z+nmcH1Aedee8FEadZHkovj7fez
	b0C44L95Dh/iODmk5ZmrZQoFY4QiFmTEA4bmEiuBcz93pZRDQ69yeWwWTm6m1+IF3qrD5XC6KXB
	jTrN9CRSnZ9pemkRwxiTEsoTBBzsl9iThiKqyxc5EviWEc+DoGdfaOxZJPEQYpAocNy2rebJqpe
	cRtB4rYrnTZD5BPJ5fHofW21L1a+PbRypmQyl45UuwNUrWHZp5N2JLJxPMNe1N0aa1uSG9hzPdM
	4W
X-Received: by 2002:a05:6102:a46:b0:7db:8ea7:8ef5 with SMTP id ada2fe7eead31-7dd7d11873amr1008905137.37.1797614714647;
        Fri, 18 Dec 2026 09:25:14 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dbc07ccfd2sm3858860137.7.2026.12.18.09.25.14
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 09:25:14 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 3/5] bap: Ignore unicast listeners when checking for pending PA syncs
Date: Fri, 18 Dec 2026 12:25:00 -0500
Message-ID: <20261218172502.2092634-4-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218172502.2092634-1-luiz.dentz@gmail.com>
References: <20261218172502.2092634-1-luiz.dentz@gmail.com>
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

A unicast acceptor can still have a CIS listener after playback
stops. Counting that listener as another broadcast discovery makes
the sink discard the PA sync used to read the BASE. If the second
sync stalls, the selected BIS never becomes active.

Only check broadcast sink sessions for pending PA syncs so the
first sync can be reused when switching from unicast to broadcast.

Fixes: 61a2b3d93897 ("bap: reuse the PA sync established to discover a Broadcast Source")
Assisted-by: OpenCode:gpt-6.3-astra
---
 profiles/audio/bap.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/profiles/audio/bap.c b/profiles/audio/bap.c
index 361917c8334e..24f9a2f4703b 100644
--- a/profiles/audio/bap.c
+++ b/profiles/audio/bap.c
@@ -1825,7 +1825,8 @@ static bool pa_sync_pending(const void *data, const void *match_data)
 {
 	const struct bap_data *bdata = data;
 
-	if (bdata == match_data)
+	/* Unicast sessions also use listen_io to accept CIS connections. */
+	if (bdata == match_data || !bdata->bcast_snks)
 		return false;
 
 	/* A session with a listener that has not synced yet is still
-- 
2.56.1

