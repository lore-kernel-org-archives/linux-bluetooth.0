Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921427;
	b=VfSZggA5UcnG+OA/PQlpGwO9MXrjwnTDUEI8I5gZ2C+JoVfML4rH9xQMZbntYrN/miWm
	 2hCxmhSVncCRbaCaZdkCaOxQhcgIB5oQLR9jY5mdSAMnYhcyTaK64UVXEdFTpr4nxcFqr
	 cwJFzdyO7H8mPirg7wfubI+7Km4PLLyIsLxXZcJ48VaMgfEaAQlRjv3DaNJdd0WiKegAN
	 nu40CPedmYkqV6YMnNXL/H8n7X+rJaQGoOTV4de5vRnYVrqw4KHwl0uFO/qWoE+Oji5Nv
	 nf1vrtQYxgteXi9Rkf1yuPpiuZv/8LxSxrzG10SoZEB7BmLBp9RfuZZ3r/ZA5df9Ttg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921427;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=90nSzoCY3fQWupKhIsgnHrTC8XNxl2JBBCvrk70Eof0=;
	b=Xp0endZ2fMm9a2NTKpnDLzGundziRb+qGCEuqf9KnG/1rMCyY/GeyCeM7T7bQPEzHrXA
	 JeTewvkpkLjXiGqR8i/IV/qkPYYVhn3TtL1CAYTRLzVTojqOzBNzBfFD/wdq09BjY/psY
	 ywc74tHZSjpgx/BmWilet+keGaTWm/1mdWibvEfEXaVYJNT45H/zUdnopGKcTGEljbut/
	 oUyiLTAoY0SVULCWMr7bZ2IV4qsIO+f8DX0l0sznolr7Rl6/bK0FAnOXT9Bxg9Zo9MH28
	 gbFmWCOAawVvWKZ9lkUAvxP2DZZTOoEGqI5rzsCAJLV3Uv2LaWbjj+h8rVRtjRYB29A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fl1fdZep;
	arc=none smtp.remote-ip=209.85.222.42
Received: from mail-ua1-f42.google.com (mail-ua1-f42.google.com [209.85.222.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 614D3606A31D
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 16:50:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 614D3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fl1fdZep
Received: by mail-ua1-f42.google.com with SMTP id a1e0cc1a2514c-99ac154431bso469880241.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 08:50:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796921426; x=1797526226; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=90nSzoCY3fQWupKhIsgnHrTC8XNxl2JBBCvrk70Eof0=;
        b=fl1fdZepwDHDLsNfqe5iU8145F/lrhr8Nv1mBnCSjnSplyJFChcA3JljJ0MwMyCveS
         iiVdvjfBKIAAADAr4V7Wd/SbiAjcEUE2MxW3jcCyqmv9Rc5D7efLihJ24aTTQ1bPZarN
         nkJ7Oh2bV8r4qXQ2V75p5psJGGrRtsoeqmk3Dpx52RL+fTLy+OmAQcxn2m23GEeLuIiQ
         1HJiPzzS62Avl0xV/2HyBaWZ2lYeDygmWChWCvZaG4hooYP/j6KXq47qCGN557j23vTS
         vrV9pZUCtB2YyWbrZTzEH9j063ham4D+wtySrW2pcpt3Wrkj95p9RWa+lflmGuOcc7EY
         ZWxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921426; x=1797526226;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=90nSzoCY3fQWupKhIsgnHrTC8XNxl2JBBCvrk70Eof0=;
        b=TwLJAYxRaailx0gx7JpYgvuae3/OgNrmOY3ozVUNVVLWBcqhHt52DyrCSZYO2PE+kH
         fbmfP/2+2+HNbqohTHKy+q9qJdeqRtmAf5T40u6KWUhRggz4usa3kDnAq9lnaplIztas
         TY2g/u1Fbjt7GColNvtuXWhRd0ESn7TVNlxV82r8MyKZieOq/OzoxWOA/M8PGnS/DIAj
         d0IcRFPBFbE5zIUzsDTT36WnABAfNDgCjxRLrfwWxjxwPAwqEZqvo93cRdJKJtXA7ajd
         3DpEKtGd9KPlJlmPNZcoEkNkpv1PldTaELPzcQFcp7Siuzzg7GDlr0kRyUQJrcH2TpnF
         Oavw==
X-Gm-Message-State: AB4q+uGrNr1GpmKysriPYTdbLxT9ldV4YpCDyt7JdreAnXXkfqvS179r
	QorBDMsWKhEJhguUad0B25qX2rgapop8vhq64uh/21aroxtYjd9eLLUuAC4nOTrS
X-Gm-Gg: AZFdTZepcuhGU0zvWPSI1FN4zaVjOsLPbmAILIuGL+mxN8H/WYqEI2zIjoTmON/Aw3n
	dL9nmseXJqvQ0ZHJfefQ0pGSSy+fm/h7x/coHyPbQ5dlG0CKbbjfiwH2CmklElCHFDoXHHWmtkY
	sQpRD2mpJPMzUqB3R78G79/KZ/0cIfJDwLH/ZuPIM1S+peWo8/dzv6bk4dunRrDW5LyE0WGYE8l
	Lb7VafsomVwntzj9tzzxoSX9DVMv7Jk8VDCGJldEvjPor2Qckb3To86+W0684P5KyWFkrDwnxyX
	cG9JoNPtxVZwf0IOq3VkR4igM64lPmn2WkRIC4UHbiRxdwnFfh6oCqv2TQa4xV1oG46eR45829g
	8ncQqFFmu7o+FxCiNH7yKsIOcGsgPw1GMXJ50vSJlyGwH6GYqqFEktGigOq3aDY2Vd4O4VvS5+s
	vDr9grG4slSKlJMrnAd83t5twHoOkBWXt6VuQi4/8VCJYNuc2lx0jY6kVWwiDqrVqYHHtLg1Oij
	qab9TAwrqACI/IBg2Hpo/GxDi66ht13zEtdToxuryjew4jOWctuvOFEKEXu7X8dFUR5Go8E906t
	LexlugsVN+S1lq9bVAqJq0LR1zbs9ePXOeEU3tD5IMrSyC8r462x6EA2kr8BKhKKS1AEOv0U2q0
	/s9LVeRyWtMbEjb1+yFX7VnzgyA8iaKgAJaaDfNA3oo2alZXo32m9zc4=
X-Received: by 2002:a05:6102:1489:b0:7db:34b5:d908 with SMTP id ada2fe7eead31-7db490326f4mr4079236137.31.1796921425797;
        Thu, 10 Dec 2026 08:50:25 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a12d2cba58sm21141241.7.2026.12.10.08.50.25
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:50:25 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 12/39] shared/bap: Fix QoS direction when synchronizing to a BIG
Date: Thu, 10 Dec 2026 11:49:36 -0500
Message-ID: <20261210165003.3579200-13-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210165003.3579200-1-luiz.dentz@gmail.com>
References: <20261210165003.3579200-1-luiz.dentz@gmail.com>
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

bt_bap_qos_to_iso_qos() is used to set the QoS of a broadcast sink
before synchronizing to a BIG, but it set it as transmit QoS, so the
BIS sockets of the sink, which only receives, reported a transmit MTU.

Set it as receive QoS, matching bt_bap_iso_qos_to_bap_qos().

Fixes: 6a03579d170e ("shared/bap: Add APIs to convert iso_qos to bap_qos")
Assisted-by: OpenCode:claude-opus-5.5
---
 src/shared/bap.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/src/shared/bap.c b/src/shared/bap.c
index 4e9be6b5c74f..649fac2dc16f 100644
--- a/src/shared/bap.c
+++ b/src/shared/bap.c
@@ -8663,6 +8663,7 @@ void bt_bap_qos_to_iso_qos(struct bt_bap_qos *bap_qos,
 	iso_qos->bcast.sync_cte_type = bap_qos->bcast.sync_cte_type;
 	iso_qos->bcast.mse = bap_qos->bcast.mse;
 	iso_qos->bcast.timeout = bap_qos->bcast.timeout;
-	memcpy(&iso_qos->bcast.out, &bap_qos->bcast.io_qos,
+	/* Used to synchronize to a BIG, which is only received from */
+	memcpy(&iso_qos->bcast.in, &bap_qos->bcast.io_qos,
 			sizeof(struct bt_iso_io_qos));
 }
-- 
2.56.1

