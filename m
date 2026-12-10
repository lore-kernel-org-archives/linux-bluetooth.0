Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937121;
	b=TWwz8/YhaWIp+Z7GVKlDB0ZYGZsBe6FWsVgmrg5R9e5M0SkjqDumxgZ/fXyWi2WApTQu
	 42QowACJtpPdNx9vSOJNrDmRF6F8ptsXzn8Kzf5tJP2uy67+eM0/O6VPKT/cvjDpi38tQ
	 KrJBCfzHjENG7Rc4ZqxK55hVWqzGx3qlHCbIRmwDZ7EVc2lA7ezVJ5+yJHUxVN6rPl2WH
	 MmWw6P8dJD/S+xeKlPiQXchgBt1dX6QIC2S6OxwEDHHQQm+vGiRR40ckPf4Tml9SbMEHX
	 YKgzgk3OibKm86nLsSZ1ONy9fGyZNeAWdzMQuKHZwZ4ODqoLIdllIK+Wv2X8ecSCI6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+mrbIUTCvd4omEdwTMUicgJgpaXDLdwKkxXBs1iMfnc=;
	b=KdIyI6ZHGEGkoVWm5vcJf9sYBau87kcACJAigNo/wszmZRh1/J0Kg/9lvNNjeIjIGN+c
	 Ao+yCuUXI8VwLMw6PGDgVtIUgly9S9zVL0HwBEbbW4OcPPsBJeKmu1uVl14vBEMPEC20m
	 aC0RBoeONR0VUqMwcp2qi0Dz+wXw0hB1RlTeoSJt9Eq+RQ7QT1NRgXgxkYZUKm7TLww8N
	 tmM87KtPks7Za4A0X1yiOOIioexXLYoDQUDEWYn/R/fdRLwIw94Ok2Nes5htkDtvXJJcN
	 lkZQdyNhQAGIyLLExvZgbQQTJMYrdkkjZEIgtmyd+O+6l2vQtDCq2BV8GTEEwGQKlmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J5m2b1hg;
	arc=none smtp.remote-ip=209.85.221.169
Received: from mail-vk1-f169.google.com (mail-vk1-f169.google.com [209.85.221.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7C85606A331
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 21:12:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7C85606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J5m2b1hg
Received: by mail-vk1-f169.google.com with SMTP id 71dfb90a1353d-5f03f54a003so155329e0c.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 13:12:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796937120; x=1797541920; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+mrbIUTCvd4omEdwTMUicgJgpaXDLdwKkxXBs1iMfnc=;
        b=J5m2b1hgyTauZHQoKLh1YDIQ14S9YRb8Lx2NiZzax2agTSQvl4fmwGsjzAuaG/KQFa
         A+opg684+aytFQc+YbaxyGjxpt5GXgv6OflfPwuFQ5k2LHI5mKuPXt5VjG0nFoa1iCVJ
         ezEr50Jkh8W8BQyfMVgUCBCASrpZcIRDGHQWm5dd1Jp9HUUyrN+uQHbYurHhySrCxrID
         Kh5PB5v0m/kwn60QfZJwQPk7HPpSAqmnuGa7KHrU7lio/ZPaddQpjRPL9BfrpDaX6Tfm
         SwMIlMyXQiFXOWvrUqNN0KsX0j1B4zclUnfZfKEUiOg8+81g2kHdYszpGq7P3E3Aeq9d
         Sa3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796937120; x=1797541920;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=+mrbIUTCvd4omEdwTMUicgJgpaXDLdwKkxXBs1iMfnc=;
        b=bb7GqZpaa6PYy5VX9SoQ9yGz5odvkEoOmWiTsMn4Npw5u+gGOMbr0ccony8f9Ah3Vj
         1jidsYWjOxv9+8y/xOoJMzBDYm/U8EjKeBiyELwWAK7ce15397jO7jylprZ8HAuY75yh
         cc7FSvtK+JKzexudPCQa/OnrkwD0iD9tVDQV1piTRl8oqi1lEBzTYChvecs3PN2pxh70
         bbVZpUYPvRbuT7Ny3szch7YGxq45rTMaQo9JvCLvz0jRBcH/oyIMYtxGRTpq8cl6QmuX
         niOtxJKhAj/8KAmnY1BGiw71cfNfC9QGqsZEZkr6QfnQs7IMbxtQZwX1w2bNHWmwgrCn
         57rA==
X-Gm-Message-State: AB4q+uGGZuIi8gkKBm0fdKIE+0weYMb2VweGBRIjWfeqXJTjxjLVJ7Dw
	B3UPdxhsX6x0/g2knUQ9uAa6dk13KLhgwohA3LHL5qy76GjXb3UE/Uvep7QHwIEE
X-Gm-Gg: AZFdTZctnxkMYqrwWkALmaOzDDDOaToP36tciorscXWA3MwFFg4+BwD6iTL736KXaWg
	PMrjzxWCPVB77418SakN4873RGUhDbEGUPqT/gwCq8VHrtmpQwwyRaX8e7hCHoQ5t164/Ff3SfY
	XTmo+MZtOc7nGH3Hl9HvaSP8orq6ylZ8T0ZMoKRcXKWrn+jirWG+soZGZ/lA+NVbEvJnzG8skZ6
	GXG2FD/8u9AASpybzchGDJG9/9bYYQERJQ7Jo3z9ZECEiRXie+dS7ibzeAH5h58VMBy9baM+fMd
	VGGcoKKSdn99N4VoYru1JmAiTV8XC9xBTbidtHTYHd96EX0TY0CSkXBNbKm5vhesjcJBYs+haC7
	YSt4k3HRxBYLhLvTrK0vP0xF/u7HFzy00tsw6VC5B+TnRpIWZgblbZlUCgHJa322Ic+yRfzESXJ
	EhHxydBNAriKba7I3T7KRoJNhU6vLY+y611x3+AeJ3ENIA62xHhB6StCYzfR5onzjjU3Pu2qG6s
	lUBMkVWVHT9LyOgvnIaldL0DE6smbA4c3S378gjpzvxUZGfabp/B41lsb+XypE5jHv70VuBlyjp
	acDdqWKYMXy3VCnDdb5oVukd0cb2a/OrMeQswhgG8BtwPnWegBxjs0qmt0zYTCyp3mDLstf+FZB
	cZN28OPAR25Y6p+87PMWHhqdqDqLdeq7JUPJqa3DyoAfbpYjY5o3FkOM=
X-Received: by 2002:a05:6122:3381:b0:5f0:12b6:1d8e with SMTP id 71dfb90a1353d-5f0675d71abmr704983e0c.6.1796937119826;
        Thu, 10 Dec 2026 13:11:59 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f068d5e27csm22509e0c.14.2026.12.10.13.11.59
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:11:59 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v3 02/39] doc/functional-testing: Reference functional-gap
Date: Thu, 10 Dec 2026 16:11:10 -0500
Message-ID: <20261210211148.3821870-3-luiz.dentz@gmail.com>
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

