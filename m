Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436470;
	b=si6KZTcQ1ou9b6T0JIR+GWQdHHh8qUJ6LoNh2+aPyRxPpamPYEXbphJSiTu0x1AqNnin
	 bvEyM5z05e4Ejl1NWiY1HW7G/XzGW2VtCeG00xLd202lEUp8ZRUN7cblHmNFjgQ1kQoM7
	 cAWmWu7MXXYsRpMvUnGY7H/TmwYv9vmMy14P4R14bXvRxlVUmu0FuKizO8klpHZewNOAJ
	 jye0IVHbqqnTMo8mGAA4eJeBxJbqVZZlxCUjuTUlknR4D0kQWcqUYEydHNH+zamIyltoL
	 POBjWtkpnrepKbHkZ1VM9OTchvmIDO2/ri1DUwk+Ci2hqPFcN2EkcPqS8nRAesFoeng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436470;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FSEgh613n8Kum3ig1YRxa9VBqE3+oCF0pyJk5f2AMTM=;
	b=Jggj+WCcQi91AYu+YcJFJCmTYAWJyWN00dhzcXBC1IGg4kQOg9z/lN7gsZeJxSt9a1T3
	 2KCZx+tInexx7ZcmfcBzRpraWEjk/FC/RmwTMH0jWUZmmSRixtOwxEsluA01c22lOFr/2
	 1lm+PizXOWlBxtv6TioUkAuasjAfPCrq9xJLIa1chLt3nX/xA4uuQhsHSAzdBICBFWfBA
	 k9TsrRgWL5QOjbGfkare4nLGAq/Y2fkY7KzdUbCO0BcLsG1Jav8WbWUn3MtfSaOHAaFEM
	 O3V5KGak1KwRumLSHqwac9+Mhl22PH0u9qdSJGhBxYNeg+tiBVY4hkrdCORJz05jDbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gApfTJ7C;
	arc=none smtp.remote-ip=209.85.222.50
Received: from mail-ua1-f50.google.com (mail-ua1-f50.google.com [209.85.222.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B80B3606A331
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 15:54:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B80B3606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gApfTJ7C
Received: by mail-ua1-f50.google.com with SMTP id a1e0cc1a2514c-99e156fe905so124683241.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 07:54:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436469; x=1798041269; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FSEgh613n8Kum3ig1YRxa9VBqE3+oCF0pyJk5f2AMTM=;
        b=gApfTJ7CaPI07F+BjKNaP8nPYma0LiNNg3R0+7kiTBBTO0EFdQBErltQg/Ps5EB+ak
         Aezxcl5guMSEUFGBaxDSr4/LDW8JQSGY0jjwQud9D9JCpmDJc11FW2ilgCm9mqXwkHhk
         sbFl10XMhjyQQfIBIWUrPf/2iGOd0KgQdmXo1H2WZcmNpe1OMsu90LLOS3iFF8QBUy9s
         eFq1cXmAFcLQBwy3SIkTBsP0jualJD0YtlORRzZUlD+8U/rCpieFOG96jo3K71ZQjRGM
         Vp05Ri0TvtawtPOuBaCw4GNzzyBC+S/gwKr9Q/xtuRpU6ekMiPQ2BTC7jOwmIS0om9Fw
         DdDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436469; x=1798041269;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=FSEgh613n8Kum3ig1YRxa9VBqE3+oCF0pyJk5f2AMTM=;
        b=IQVficNiIPLAZc43v9XgvslG995B5uMFQNvAcVj8XVOpUFNCg2MngiZIISP+vmE+/k
         b1IBJaKBnJuuzZFvkXkFoYsA8FQ2HDV5Qh3bC6i6EtIX33qeH+mJXz6Vd+NLubUPcMC2
         2n++AcAYiEFR/D6xENo5oBkd7J9zzxSSDtD0SWGKZL5ppJPJ4ZUJunK53SYOtHzOgo8w
         nnxM6rycLpLGIn9rpI+zNxS7btaHIC57n0CPsyjvbnJgl1HGvGB7KEiFkNp8nobl9EKv
         iSlqPPBnBXXcF05aCPHdoNJ2b9CFbIqo7Ow+lnLXwWZ71t+rFnurGY/ccD9ndOTmYD4u
         mRFA==
X-Gm-Message-State: AB4q+uEmF40WJKrxvce+Mr5tJjmJ+cl2YalM2NjLutKDWIqteE0HfId2
	ylh/IV8oeu27V5TFR/RNx+hqKor6uG+F51tG1sqcF6zk7mg5vKxbOn3V/kLBedGZ
X-Gm-Gg: AZFdTZcEw+u7GHGoaSY+l1TqiTNjdfBtHBeZUWA65LnHfhF1C7vqSpFo42OMMhXAkbb
	opfskojOjTATn9ltGMRmxZDOI0UQwrkmynPFG/6chto0QAOWJ/9OimkOxQnoqruohzdnnFZkYPP
	Omj8pm3IHZ2BSAQyxd2CL/6Q+mgKxL3nsp4BJw6gRTRjPAkgrJRE1CThb1/4ME/sJ2//QrmZ72r
	/XGiWJxfd2a9TxD2KFcVX+2tOu9TvHCR481nwPEq3M2tzIWypIprTDtgte0bpM2NiYKNuGftlAQ
	Q0Fb6Fp3MjZC/dbbErTZno9lS8DluWAe6gnB39Zpv1S+DZog8d7hyWL9qRDtqwDzp8ook1WmcKE
	R88ZKJzizW0Xqp/YymMBS1spRg3v/P7is6WOl0VwOV8NGixnW+L3PKa37DIo0FCNqHvy7ECNTn9
	oAUyAH9mgrDtzB+19V7/UGx04hT5SHHE0R7ZZBp+u5Qw8zFBuPEhEAAKJ10H3PYdOIUYL8Vc1d5
	N2UF5No3TyOcdMShFttKpWsPT11tWn0RkjDMlAGTiph+xLeA11Qxu9bE0NlQ0+4HnBPoHaOcvXk
	zHsyUE9S7utHn7rHUiklYB5Y2gK1q/0ByFK4EV01bTothnmb9aoFOkCuI/yLzIOyDqrQlr50jE9
	uL0w8jwVuuC65UTh7KeprFq3FA8y+ilroTdIEILlIibvfkEFPdQPsNZAwiPvfxAdgGiWAfDcXah
	jo
X-Received: by 2002:a05:6102:f93:b0:7d2:ed1c:da62 with SMTP id ada2fe7eead31-7dd5fbabb9dmr275779137.28.1797436468716;
        Wed, 16 Dec 2026 07:54:28 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dbc0790f56sm1768399137.5.2026.12.16.07.54.28
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:54:28 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 06/15] test: functional: Acquire each unicast CIS only once
Date: Wed, 16 Dec 2026 10:54:04 -0500
Message-ID: <20261216155413.91596-7-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216155413.91596-1-luiz.dentz@gmail.com>
References: <20261216155413.91596-1-luiz.dentz@gmail.com>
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

Requesting both paths of a bidirectional CIS can race with the
Links update in bluetoothctl. If both requests reach bluetoothd,
the second fails with org.bluez.Error.NotAuthorized.

Acquire only the sink on each CIS and still require every linked
source to become active.

Fixes: cb16c5692958 ("test: functional: add SMONO and broadcast AC 13/14 tests")
Assisted-by: OpenCode:gpt-6.3-astra
---
 test/functional/test_bap.py | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/test/functional/test_bap.py b/test/functional/test_bap.py
index f3bf1e7f3a17..a886c25b7ee9 100644
--- a/test/functional/test_bap.py
+++ b/test/functional/test_bap.py
@@ -1833,7 +1833,8 @@ def acquire_all(initiator, transports, cis):
     acquires the other one as well: a single acquisition is reported for
     each CIS.
     """
-    initiator.send(f"transport.acquire {' '.join(transports)}\n")
+    # Callers list one sink per CIS before any linked sources.
+    initiator.send(f"transport.acquire {' '.join(transports[:cis])}\n")
 
     acquired = r"Acquire successful: fd \d+ MTU \d+:\d+"
     expect_all(
-- 
2.56.1

