Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849461;
	b=4mKtwxlFrSPMrx0Uen3XeuBl4t4lVVg9CnDJwtJ/0nBNHKLvczuezjrvrLOd8CU1sSbX
	 8ydqBn3q7YZk2ATMyfkB3ikNsVy2rVoq2vjn2FRoSayWjwz86BUWY4D4puBfrdYOisNUQ
	 eSvcxVpnmJxd+c/zftafvofmvBx9w7+LxRGWK8dr3/H/nqbbz55lPVcjD57KEHgmZPfSJ
	 iCqrWYoFC/P3CmfERpmStMFctSoLCsL2AXCuZ3vFG2W76tskqvq0x39AZsWGtdep/j9Ac
	 nhZRFw+xpy23DOb0JkgnvX7NYloD1Wb9v9p37VkszOv3pU/C9/mPfDBPLEJQoWForOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849461;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=90nSzoCY3fQWupKhIsgnHrTC8XNxl2JBBCvrk70Eof0=;
	b=1zr5Eyf0F2UmoIS/Cw0ghP/FxUINgztlBUGX9nrM4lkjfsefQI1pfLHYvoAcfKKROtrZ
	 FXU3za9fYtBFkLrZYM6bC2G+qfksXkNhytGEIH30CbIrWqKI71ILeAwvyHlOYbam0EMxJ
	 xc3hSUj645L0KoV6syOhJFkGpRcKu80H94bkXcQYB/NKYwDZG2IQoot25WRgUpzc6UnsV
	 4DNO8ach92SY1UCoYXnfTRP8BiF9alB0pofWH8vHCXuC8tqN7R+kNAyxDM6z8Xu5VAHXi
	 Aznsxh6xzSsrmZ2yJUAT5qPC7ZqhfdWs6PrF/NGkFNOwN7d7Wkb0vLKv521ycZKWCHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CJx47vEk;
	arc=none smtp.remote-ip=209.85.217.46
Received: from mail-vs1-f46.google.com (mail-vs1-f46.google.com [209.85.217.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E80C1606A327
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 20:51:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E80C1606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CJx47vEk
Received: by mail-vs1-f46.google.com with SMTP id ada2fe7eead31-7db1ef651e3so815342137.2
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 12:51:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796849460; x=1797454260; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=90nSzoCY3fQWupKhIsgnHrTC8XNxl2JBBCvrk70Eof0=;
        b=CJx47vEk2Nzb61JmhcWa7/3TN0sTfkdQ7nL1EywCe2AAvve1z72nGSpXz3WWjRrxuX
         YRqOR6XL/YFWfXJxr5ljkNFudmdc9pEiGuqjZp2SLRBfzkb91UAizvnZ8Oy6Fvk0HjQC
         QqhDo7o2x9kQLGdFsJFQHdB/NfbvsJWKpzRGKiJUfJaGiz0LEijr9+FNAlgynHV4KmpI
         5XSwDGH873xHZzfDJBrSnEcspcK3zFZ+nlQFfwbuQcRJf+BF9RraeY/GtRT00pQmcwFl
         +Ku9fbpxTy1BmrxkpHEjL1RLXSL9mBpgsRwkYusxjwQsQ2EdYAX30ETOepanl+NIGUf6
         vnDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849460; x=1797454260;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=90nSzoCY3fQWupKhIsgnHrTC8XNxl2JBBCvrk70Eof0=;
        b=rujyqW95hKvfr6w5iSPIcas6ruGNLWYUNw/F3UMlEUnyw9H3oa5gQwI1ELDZFjljrq
         Vd33Zt45J/o2QQ/dNPjuClZpvguJWQgK4IweXYLCtz370KtghFGxdAWlOZlTN7cG3App
         PuCqZb2wOHuWmudofeww9nQg7W4cSj0s1PHHWQrO3WfoHqUEnJ84mJ/98JhNWogVw3dF
         AXCVCCxRLXiXJ1/EHpola9GItqn87Oam6EbdkxEI03Kk40XWMDr/2T1prAQFhIivHmDG
         IALeqb9samIBq0eX1XeHqmUYikUhOwgI4QP6VuH1a61NWVGl1p4SQYS1krG0QV4eoFmr
         Y1SQ==
X-Gm-Message-State: AB4q+uF8GZCOmQYNv2kuK7kO9BBziupgyu9l4ZkxrJ4rKtyMfzht+leN
	Pui6tfwPOMvyogR3oQw3xz1LRqGcDQ6+ytviXCLmPW1ALHRRFL+ErNxSxPbsoQ==
X-Gm-Gg: AZFdTZd8XVoqbzEih533zSz6vVaNwbzwOHcPmU+WWX/ZaI7DKWoKhgvOpf6QzUkVdXj
	9+5sf99KMRFWWB/rEABulSBAjDtxoMHWgYB0dufyf1HCG9q1K4BD2PW1IzOJHyJJ3pwM8PbcFcv
	MfUlgYtVXE9oUPypf+Ly+9bzQr8pcAM4tR36LakwHTrKdfIN7eIH8uQAHC9pWZRvsXyJBVLLHen
	O72IKR7Gg2ztWMfNRoYdCLPY9uyojcerYaY/MyksCr1/bGuTHH9fb+wRRwtht5STFsxSgdKzZ9T
	1f8hQSHGATBI+7WSa2IpzGM3AL6kMTXsQyFtdYjo8sg+IKLNjEzOOwKQ5Cr/Pqd1JvlVRnz3nrH
	FPxy3xp312+9au6rQjgWmb/X+7bjV5YaBKAYaP8qpr8SCVR1g1Y1zxExVIRw4iSX8ZRXocHkhQL
	Jxay70GzujeC+gqRCEjG4NCr8Yqt+UzQIBBMbk1udHRzsaTaPyjoKLzMD8mZtFl5+uGXx8jxkUx
	qUgJyRs9Nm7FSejJrJsF5rWGK1Vf8x63iZJBlkv6/XNo8y10NXqfa698BdFmvz8IsOXGnuyzVtv
	Crjzj5hbM6eWRzkkIyIALL/92Wh7rAgOwXgcTG4llQTWYFGkYEBy9Gm1ls/1P/fBM37HmWhEcas
	V6ClTn+f8dMt62+7ELB8UY7uUQcaFUxb3gR0DdoaD/NtWxMirl4UZY4M=
X-Received: by 2002:a05:6102:50ab:b0:7db:38fb:9f38 with SMTP id ada2fe7eead31-7db48f3fe26mr1861666137.10.1796849459849;
        Wed, 09 Dec 2026 12:50:59 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db484bc0ebsm1364615137.5.2026.12.09.12.50.59
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:50:59 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v1 12/17] shared/bap: Fix QoS direction when synchronizing to a BIG
Date: Wed,  9 Dec 2026 15:50:32 -0500
Message-ID: <20261209205037.3312681-13-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209205037.3312681-1-luiz.dentz@gmail.com>
References: <20261209205037.3312681-1-luiz.dentz@gmail.com>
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

