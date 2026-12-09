Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849451;
	b=zMTeO2iqxJVqeItQCd3qRlg8N3HEuva3itU/u5vCr6NWZwVGmJXwSd8wqQyOGgvGJj/5
	 cVmFXiEYkGiLLk4D1Ef9/UwUYmK8rhpJ0qx+lbeg0PYzPYx36HyvWE7WR8d+1zLJt2QZn
	 ZUoSr3FviBpHuogd/expYqUkjeKCElMPi44rW6GIs8/JWt1CZ+EI929Yl68konyLE5uwu
	 8aVjNmovmdbzENCSM5f+C+CcYWQc8l5vPFnjZPNg2VAFVCoymgq3WZA0dU/byWqAdA0Ec
	 777Zuls0wshg3RcsPKhi1E+wIN5vwOjlczn3eQZ7g2iS490LgT4jZF75VZ5G1oGCU3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849451;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+mrbIUTCvd4omEdwTMUicgJgpaXDLdwKkxXBs1iMfnc=;
	b=FUTsErPZPP6HP2VvhcH9KI4+5qMPabpGFrd1C7tXUX6RQjbMkMPWTYsCfq/7IU767E3a
	 aGGH222WM0DpMzvd0dBHi3HgmyWfR+gsztd5aPNcZWcjALTGoHuQkyhzOfj5DkIDYwGM6
	 XEcDMsmxTJzzkKH9s2Hc9avx/a9LevGrP3Ssww/rZUGVNYSxXa/AB22uFTNknW8U0ICDq
	 6pwaMLQzoOMh9pZ/edBB6DynqLXCLz/UrkSItmvOpyja+cSX1RPOGpcKgSA7cbLgeiEwg
	 cF2XO8/BvKNIDLeGTvepw6ubSYLH/Ux+Pa50iZYPpaNf6wHz6/UsNyCETOemzd/oPAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s3SIyyWz;
	arc=none smtp.remote-ip=209.85.217.54
Received: from mail-vs1-f54.google.com (mail-vs1-f54.google.com [209.85.217.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FFFD606A31A
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 20:50:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FFFD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s3SIyyWz
Received: by mail-vs1-f54.google.com with SMTP id ada2fe7eead31-7777fa8f1ccso471992137.3
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 12:50:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796849449; x=1797454249; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+mrbIUTCvd4omEdwTMUicgJgpaXDLdwKkxXBs1iMfnc=;
        b=s3SIyyWzRlPepYox8MVr9G4YGad6E6wiuMhmpFh0jAyqS/M+Ax9qjRTNymxgMbta6r
         4JzMlARlWtWapRQ9zayFUT7j2KE3LEkMzm1d76JyLk0xnVriII4QNSotZONrsukI8gvS
         ZQXaR23PawjCTp9TH3uRj2ipnEN5c9UYQXTQ+oVJOkqDb3zQ0WHyloM8R3FZD5As2NbC
         u9P9kOPRejWulCum55ZX9Ih2M+7niXO2J0d5bA3wl+UXg2crNOw8H3qZSbR6cADITi+r
         RAbBWNtSXE5smK0/h0yFapIMfiW/9jNyqpIXyLF2zVTljg1EOLj6/YABHMspyLOtI7qQ
         7nvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849449; x=1797454249;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=+mrbIUTCvd4omEdwTMUicgJgpaXDLdwKkxXBs1iMfnc=;
        b=01UJCwIeffvmPc05DwoTIOGKoJlGzrNZKrDWv2ZXy4evlbMogugZqTVwiHoaom+rEg
         eiueSRvfAYzdB7EhkioBq85Hr3V9Xko2sFvcg59P1SLacEzd/azyWrBFeH5UkV5lHWZA
         U91HP2UTwQUKGCxpvJDABLL9yMJXzmYm4iz7YkjcoUbYYo3SvFrKGBycQSVr7mfB7RKa
         J7XoBx6jgyZoh+EAEIDtX8h4Gsasp+R8oMSYor1xHigifNkjbcg3U3ZEMXZEvNXI8ZLe
         Bf1RLTIGoDUP7x/NTxrmmxgkNWjkZmxJOhFtjIZ8qX1V/y1wKsHTZP/QdSDM0QUm4NL/
         J4Vw==
X-Gm-Message-State: AB4q+uFUas7tBARZrsbSf8zTFdA/vaAD6XypnRsmx9iLrebXqOsg5fn1
	p536e86NRYEfFjuU4H5GqHkux1h9BoW2DdutTp+CU8LwRdufzH8l+mDpRKfBLw==
X-Gm-Gg: AZFdTZcLFPmbKKvZYrnOHvn5r0E1t2f+dTeSsjUjaBHfQhDe2zkGO7X/L+oaiZ8YPLp
	UU3WJLZImw7rFEFmjGsy68FwSl1qF1PU3Wy0f8dCMbGee2spAQRaA2Io6wOpbo6UHzCWkheSc3F
	H1wqSPWYWdmcqtDVaWqIE1r7C6yXDezIbln2qoc7PPU/z/JNkMJtgdEvkFSqoxlpveCLHHXvGan
	4EobxvvX8lfPQdDHICoqZA3FSHWcJcJiTg7r0VdkrLACjQwV+ORBBPVG3AWibrpJbzxSPVsapaI
	GiTWHbJmWWlQTMGTmbGG5D+HAODI2eJYD1+DdCwSAcapmKTdgCDAQaaT7/8QVntd2ohgJzxLoIC
	447EZn2jaMS16+wkgI6bK/5Vje1MMVqffBPadzsyhsrSsSOHRJcLtGPHQh9SlcRfK0+DB7mBhss
	+TW4JWUK4FxXvB3Lm/Xvcqivf5DDSjb8kx1bJsOLSR8q9Tbh4PejYOE/KPfm2jpkBxSbrSdZhkI
	qwRV3xloo6VI9/lxwbYYanPlZLr0dS7p+5Z9t4BZpMqNL2kLH/YDf1688ma99c6vPJyrlkuX1Xx
	dlAg4ZAfwZkbjzYpI+JB7S682To2OQjZGw1OdI6rzuRrcBnvuqWkOSnQuk8CUKLHHl81w/mmMBE
	sxxlCf/eTyqv9Q0EsItc3An5vtSLcsrDpDm9fYK6uaij13k4QhmthSVHwVkqkPpTXYPcyN1Stk8
	aVig==
X-Received: by 2002:a05:6102:50a6:b0:7db:af8:66dd with SMTP id ada2fe7eead31-7db48ee08dcmr1673168137.18.1796849449298;
        Wed, 09 Dec 2026 12:50:49 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db484bc0ebsm1364615137.5.2026.12.09.12.50.48
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:50:48 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v1 02/17] doc/functional-testing: Reference functional-gap
Date: Wed,  9 Dec 2026 15:50:22 -0500
Message-ID: <20261209205037.3312681-3-luiz.dentz@gmail.com>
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

List functional-gap(7) along with the other profile documents.

Assisted-by: OpenCode:claude-opus-5.5
---
 doc/functional-testing.rst | 1 +
 1 file changed, 1 insertion(+)

diff --git a/doc/functional-testing.rst b/doc/functional-testing.rst
index 371258261fa5..5ac8e982dfd4 100644
--- a/doc/functional-testing.rst
+++ b/doc/functional-testing.rst
@@ -16,6 +16,7 @@ are documented separately:
 - **functional-avrcp(7)**: `test/functional/test_avrcp.py`
 - **functional-bap(7)**: `test/functional/test_bap.py`
 - **functional-bearer(7)**: `test/functional/test_bearer.py`
+- **functional-gap(7)**: `test/functional/test_gap.py`
 - **functional-hog(7)**: `test/functional/test_hog.py`
 - **functional-mpris-proxy(7)**: `test/functional/test_mpris_proxy.py`
 - **functional-obex(7)**: `test/functional/test_obex.py`
-- 
2.56.1

