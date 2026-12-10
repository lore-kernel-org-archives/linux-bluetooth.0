Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937129;
	b=ufXGqL9r1jpslLYDY2w6MtO5LfQHDqMqTxItdgQ69r0Ad9aFtIodikko62sAI0lb7pfu
	 EYzvqgdYpA08v69ZPlg5tzkco8qFtcc/W8n8iEySqhtYQ3DZpGTnBmA9E+BXMsj6BLomK
	 eJyJQbF/gnmMXiVzfQqIIsg8qW5C/0xfgLFcyz8v3sLWMdY+c16Zv1aswwnEdbYbKlNvz
	 JqvVccSJQUWt32sCcsqsadLDyQoKN5eFBQ5pC2D5CILAWOtoBpK3K0LxyaDiaDo5z90Ko
	 qFQUpRRpf7eR5C8I0/kxcbgz8kg+hoMkhDwuTNRHCYExlzjO2jlQfQfKfUvHEtiGE/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937129;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=90nSzoCY3fQWupKhIsgnHrTC8XNxl2JBBCvrk70Eof0=;
	b=Axk3WVCsTMb3s+u+8feoB3wXb3qPQGBc8yKdmPkBE9CFOhRaCCSSz82pbdvMTC/pPOvY
	 RuV3pKIkQpvzzgWxDvpNIeY3mbaQUNnDrhjGgYRi+jPNXjvTwOdtdf96tKHN9ZqKJwCSO
	 Fuqc7a7IVTV6oZyDKuXW5pOnPN1+oYTGlwl5pbMPb98sPDvqKNwVPUz+erg+sviNQuFkj
	 yZjn9kSYY4dFnXfY4F5AwIwuX6RlLI/8W7CDxx39mfivOkbpY91crrDblXgGqu/X6Icx8
	 ZzLDWWKS/g/UzOymd8Frow0nNGxk4zM0aawNtwvDpLgnskkU0mjAH2FqxCHQu12s6aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wdKQJ71+;
	arc=none smtp.remote-ip=209.85.221.179
Received: from mail-vk1-f179.google.com (mail-vk1-f179.google.com [209.85.221.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D051A606A330
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 21:12:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D051A606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wdKQJ71+
Received: by mail-vk1-f179.google.com with SMTP id 71dfb90a1353d-5f02c224215so166629e0c.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 13:12:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796937128; x=1797541928; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=90nSzoCY3fQWupKhIsgnHrTC8XNxl2JBBCvrk70Eof0=;
        b=wdKQJ71+NuO6sEG9OoKXBv96y4wyii0ZialBpNSOKeCdN6coXqrd2AmSnnnI/vpE6K
         Zj3ixVIrZmogZ31en/e5ZkUeaApmMt5qyU7+qBEKFcTm9ubGII3tfhtCWsExG96HXQ39
         KIxw+vZ83trsREFoNImT/MzR4TN0qEhvvFvet1+TLeRy3zyUEJPgNRFk1VMjJE84cqvK
         3OMCsyRqL+SCQpg9I82MgyBB0ktub3LQsO8U0Nst00zUYe+qZo9jUK09/AFSFqFRaqIx
         5c5ZGuGsyvBKT73p+DklYoGwUVeZDTHHjd+Qj+ZbI+TWx8H2/R/9zjQ4J2Af8rfKfLZb
         VPyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796937128; x=1797541928;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=90nSzoCY3fQWupKhIsgnHrTC8XNxl2JBBCvrk70Eof0=;
        b=yg5vEllRqMGBcHKx8pG91pXkGqyJv7ZsuM+82lj+YwC8xK/9IdO0pWyRuwYYYklixN
         2IEeGf1L5LGbq+Txl+r7GKVpreH2zxAaUDDR3WYyGmps7isP6s+kZzVz0lPbPwfRI6M+
         BtJw5vqpPwRQXErOwZpuKr/VgFsnNMGtFM31tMMAmjczLBmPFsUmbr5AdwqbvDGWBs6u
         +n0F+3FTc7u33kAqJfGk8nI7XTlmS4tK0QuxuVZV3GRLr+sp+gLWrq2Iw3SKpG/9u8+8
         /OA7m2SdMO6H+ZcymBW4H1MwUL1uViLYVU1RPID84p3VMxEf8tJQcJhP88DFL+IwwP5y
         B/Tw==
X-Gm-Message-State: AB4q+uHRBG+v9d1hSXFHEOMZtncBWt2CNCuF4u0F49K7jf7XVaxGaXzv
	15CdSs7ed/4LsBEAjan3mSaLSl+w0AH8SoNp+rGeVngFvzbtZVZHmtzJyP3omii6
X-Gm-Gg: AZFdTZeWhdOkj5eMwejvAOnUzWka+kXsH4dKRbcxtaxZbpR2MYrKHcxlkX1GUrlyo6Y
	+5hZ2vTVymmIgaftTFsTbZjJc4c+FmHzxPvJnvHpND+eJt3uQlLMvaxoUpW8gSJ4BY6d/oMzKM/
	crHRHKHSZOpBkkmiGK0BhcP3iyTRJwVFBUEnfir68tfkqjfx3tDERltZsDzQ9L+IpDlz/HidL2P
	I4kWoh1pwSdUGp28yD+X8jssrx/UE0mn1TT9/cWBol1Gas4q/aYDlIZ3s9hJ2HJmrXdg0VLvLb4
	O7ctrVjMrwn8epjttC+JRTKTEIDAnNDEEuf4tcMe9QX6BPJhjvmr1KJhEfsM4bDlMWuUUc/oQ+K
	0bQbfUx86QFL43C7W1SBL9GAfoyWG/Ck7WNrn8il91pJ9cd7tKvAZgMmGjKwwtpqTh8ssNoWnrY
	sIWFOynP/wJKd80x9hOzwKWMlrQiGETWl58wIBEhJSjzztMm53jwyezdlTnVm6dwe7Bg2+wzHiR
	j6qqHjhV1pMZ3Tw0yNvWOWhWWeVvSpsPNnPuLzn4gwqyziB6QC2aDIfggkm2Xjru426F+zeLX6x
	ILzjz0PU08oYHZkUwWFHwflxRKr4cwNTtkTBTixf/NT7Itlz4vxkrN60JDg4Dlwnx42eLDHcESN
	Q2Zt1lslfm3AGSwQjy09JXhFaGzjuswW5J1VUEBjuMghLvs5zhccDsy8Q
X-Received: by 2002:a05:6122:3d0b:b0:5ee:8f79:6aad with SMTP id 71dfb90a1353d-5f067e6965amr274800e0c.2.1796937127864;
        Thu, 10 Dec 2026 13:12:07 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f068d5e27csm22509e0c.14.2026.12.10.13.12.07
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:12:07 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v3 12/39] shared/bap: Fix QoS direction when synchronizing to a BIG
Date: Thu, 10 Dec 2026 16:11:20 -0500
Message-ID: <20261210211148.3821870-13-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210211148.3821870-1-luiz.dentz@gmail.com>
References: <20261210211148.3821870-1-luiz.dentz@gmail.com>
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

