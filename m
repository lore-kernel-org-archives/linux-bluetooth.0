Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673271;
	b=CvkzDkLmTrhypmHBd79EfPBseiU7sArbfe94GbY7jb55lcd5WN2WpP8xP6YHyFtSmcrz
	 m+YZBARi5L6JfRxVQIrqucMI2ZYT6OW30gQ1g1GUa24JI0zSWeNYzhE2uk7Hh3JgfgDUz
	 9zjGHwsb17p/poTc+MHpxCqDH8npMC4Jg3W+sNn5+gXfXjIM/l2uCGV9wU7u55Y1u5+9O
	 E9RjNafxIKbv3UbSPZSttOskTcWNVyrdUknRuCyAi2ZN7XSdim6Ovh+PCwIXsavaQJPqv
	 b0slFdU9jlT66uNvj9Swni6OFGbRjOMhV7JhKSNoSiziucEN7QTwAyVTAW8qwwcTB2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673271;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jNaUwnjfZP3aw5uGWZB/bK1vxktu/wo++A0tiaV899Q=;
	b=r4U3RBfBv/bxXL6geWGK6FbCvv0mN/mBO3JVWO0Uyoep2Wnpw/8UNqT/Z+/TueXAsUc6
	 muM7ixhAAmSEfXFK0vym7zGbf+R5S1yIFfN5nwwjr1OZAM8BpyDpa2O+vZuOqB0QgPSvi
	 fcmyCsA+MvmGVD6lyb6+8xYP2vuDnibhjp6wSKJ33rTxoTKhX2bNCTL2AdfM8nmm/9UaD
	 yIse2mGkBImSmVGD6/FTuYsmhZqp2t6ob1UMMr0V7IbcZd1zohVHnpjzWFzIQq37arS9R
	 2iEHmuKpYcRnRuQqaZhRqNpfwIKTg0j7b7TNFSr6k4a178kFnV2W2e2urjq6Ug1jJVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JnVflBk4;
	arc=none smtp.remote-ip=209.85.222.52
Received: from mail-ua1-f52.google.com (mail-ua1-f52.google.com [209.85.222.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68CAB606A31C
	for <linux-bluetooth@vger.kernel.org>; Mon,  7 Dec 2026 19:54:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68CAB606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JnVflBk4
Received: by mail-ua1-f52.google.com with SMTP id a1e0cc1a2514c-99e81f5ec91so1888763241.2
        for <linux-bluetooth@vger.kernel.org>; Mon, 07 Dec 2026 11:54:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796673270; x=1797278070; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jNaUwnjfZP3aw5uGWZB/bK1vxktu/wo++A0tiaV899Q=;
        b=JnVflBk4UAIa0ifKjX1v3+44P+AtqAPFlqcVfAooGSH/gONInvoi1IHLGGbITLFOdR
         cOXtAg026VCoVvhuUXK3JMUpFv4nTxSaoz+WXkkEOlFkoP4zNYuQVsJF5rsr8lKOOMVo
         bKn/N9FMBh6cm9tGHUUek/wnWxrNDSWvTi4YgPNtCEzh8zlz0H7vAyUT1cyE0kb/9xAz
         zPs/IPQQpz02q+XQSczelPj7gq2kISSQhv7SOrfsNIk910+dkyzKoLn06Y2TooVgoBhC
         +lEegSFZzVpZNCZyw80oZfj8ZbHIqXAtFGAA5bihV3sAyyEY/9BXvFq3/UmaBOObZSN8
         9Ceg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796673270; x=1797278070;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=jNaUwnjfZP3aw5uGWZB/bK1vxktu/wo++A0tiaV899Q=;
        b=Grods7/hKN+kid48/A8O6VYiuV3i0cfjponEenoiJcCulMNsUZP86aFXhv1QjphBsV
         yuyDrd1O7fgZ1K/beXhgjq90SI8//YOkI+HhG6JtsMjMIzCPFJY5LVH3hDg+Y0It9YQS
         pV+p2pB63hSRdpXtHJQiu+VyVyz5A4/pbDOPT5yWXKq+/VyQl+Vf1DEbQy4GBQu94zR8
         bC061kA7EFRI3ARQid0Yf6pis83t9kKBCgRpXIUoeqc66Dc9s2+foie07wKAp08dvOOG
         yaMSE9zLKOGSX/OWPzCO/i+mcyBT+2xw164Npbt4sZTlH3YFB7Uy742o73OrBrNopnUu
         Wpog==
X-Gm-Message-State: AB4q+uFvjEKFJlnPBrvVjS95Bi/0aE1o1aVGY1u91hjALSN695YWKacM
	NUK7zid4UwOTdqbwPX/utoiKCtOFW316CKWxWN4fCQA9e8srzfKJkkWAvgDC1hfhdDw=
X-Gm-Gg: AZFdTZcyPdzyaV4MZmGfpBPo/6yLQ4qnMwZqiZ7fTPrvhIv5/rKEKu3CD1QIQM0Q/XN
	FHxVvmuUByb9G2BVpYauiik2+nZ+Imq0LXHkrcZ0FqPvNB4rTRFiJxbK4TSI9iymqhcsAvvjKjg
	NYalgRyrfKPUB0pJD5i4Z0gLkcF1QLTIdj2IpTM+ouuxdEF34me4iiDH5XVlT48g151imZhmnZ0
	LXYLsUJeHzXAU1ymin8DoTXSRUZtPJ6aub9vFTpPiKoQVllgw2fm5GBcHSW5H+iGPefyhZqtVCl
	GCN0tkR9vvstoFNWvIduBQ8fhW/0jmZNwerl3NaMP91BLdFhP+VCwGvjMWicUPiTJMOEtHCwR3U
	XjBpv4HQB1G0nsC/L0XUnpC34eEBDacHt+8zYLaL2u8i9h+EMz1kLOst5jWcRYWJCEFvlH6Uh1D
	KcHLlmHh787IwCEO4sufD39tlm9DhfUkPzWQCiaLon8l/zpbvfZGA+yzb8yoatEFSQoLoVClcM/
	IfbL5nsGI5QD+3R9q0CzE1eSrxu4n2VGJys7LYGuGrtEnVnMNC3dMbRJ4GEl1o74TVsZyM5Fgvl
	d1Y3LRGtmRt6Ae6SiBFJJVnwJu/TgMamXsiRGkOIuqNYHxuhCBfFQGIryfVqYrO81fqmyShJVAe
	y0xjnDEnjWBYXC/u4WCdnp5pss60UDEVobsyXrIZUAavNTwZ0GIojXWSn4E47WZhNfpK8cZQc8a
	b8
X-Received: by 2002:a05:6122:4302:b0:5c9:ae70:e784 with SMTP id 71dfb90a1353d-5f01cdf3703mr10307694e0c.3.1796673270332;
        Mon, 07 Dec 2026 11:54:30 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f03fbbaf79sm1352057e0c.7.2026.12.07.11.54.29
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:54:30 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v1 5/5] unit: Rename test-asha-interval to test-asha
Date: Mon,  7 Dec 2026 14:54:17 -0500
Message-ID: <20261207195417.2245741-5-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207195417.2245741-1-luiz.dentz@gmail.com>
References: <20261207195417.2245741-1-luiz.dentz@gmail.com>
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

Assisted-by: OpenCode:claude-opus-5.5
---
 .gitignore                                 | 2 +-
 Makefile.am                                | 6 +++---
 unit/{test-asha-interval.c => test-asha.c} | 0
 3 files changed, 4 insertions(+), 4 deletions(-)
 rename unit/{test-asha-interval.c => test-asha.c} (100%)

diff --git a/.gitignore b/.gitignore
index cc2f1363ae10..c97fb1f23946 100644
--- a/.gitignore
+++ b/.gitignore
@@ -99,7 +99,7 @@ unit/test-tester
 unit/test-mainloop
 unit/test-ringbuf
 unit/test-queue
-unit/test-asha-interval
+unit/test-asha
 unit/test-util
 unit/test-eir
 unit/test-uuid
diff --git a/Makefile.am b/Makefile.am
index 7eea663a5343..0a6472d7c75b 100644
--- a/Makefile.am
+++ b/Makefile.am
@@ -712,10 +712,10 @@ unit_tests += unit/test-hfp
 unit_test_hfp_SOURCES = unit/test-hfp.c
 unit_test_hfp_LDADD = src/libshared-glib.la $(GLIB_LIBS)
 
-unit_tests += unit/test-asha-interval
+unit_tests += unit/test-asha
 
-unit_test_asha_interval_SOURCES = unit/test-asha-interval.c
-unit_test_asha_interval_LDADD = src/libshared-glib.la \
+unit_test_asha_SOURCES = unit/test-asha.c
+unit_test_asha_LDADD = src/libshared-glib.la \
 	lib/libbluetooth-internal.la $(GLIB_LIBS)
 
 unit_tests += unit/test-gdbus-client
diff --git a/unit/test-asha-interval.c b/unit/test-asha.c
similarity index 100%
rename from unit/test-asha-interval.c
rename to unit/test-asha.c
-- 
2.56.1

