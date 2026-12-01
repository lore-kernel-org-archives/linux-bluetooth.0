Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796167138;
	b=Js04Yse1D6KtBsR42rAGr/O6rZm2KttKtN5hy2MtWJTYZ53OZxxzcq7pXZzfd42OdC21
	 MmQy8P3inkv7lmMIV6cKzVJob4BYZqleBZ+90U2zugm/jQbrCRiWskR11bRHsVZZ77se8
	 gYFYWiKgbFnZlCoh+cZydVI8xrjDS/1c0TEQkiuz1gHcb3azTJ6Q/Of6UoMBIB21XH/4P
	 RmwzfTJFgxmX2PgSaQNvqzwxpvz0SG/9aUcW2hC4rLm5szIYwKQ4Wo37M06oOK+DkwHue
	 zmmG+TtdQQzLjx4xUiX901yb2goHX+uBmNAOc1YKWJ79ltFVsXJkxerBWlaB0mnUqng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796167138;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=oeKbYB2akmJ5xekg0pFLRCE7sJu47aDuzYQzpu95j3A=;
	b=Yp8fFN/UUd/rzIPiIlHfb57MVHbQeMlKnWDR8ummeDF3t+h1zMcB8FTImi2ptOPhXlYe
	 f2zjA3rlkxw1vvi2/K1rOFamKTEhOGs9u8GmLl8yHemlEj766MvucTO6z7JDn3+5lyy/+
	 /RvAovPm9ojEuycNCnfeuNzwo6ApCEyqH0ejap0KDWZd6WdZZCOAu7YpTMldqZDjArPGP
	 fOKj7A3tW2xEJk8ttiebktDXKaWfFEi2+qWch40tTvznORd2/4JYocLB50NRIN+4BEB+I
	 3BIZGrOgmK+LtyJSoSv0K3uj4n04hxkkrQVXjSk9hRZoTiFPOjlqJ+8WFUZ5EvqRfyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--durandal.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Z1FgXb/N";
	arc=none smtp.remote-ip=209.85.219.71
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71FDC606A31A
	for <linux-bluetooth@vger.kernel.org>; Tue,  1 Dec 2026 23:18:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71FDC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--durandal.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z1FgXb/N
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-9213659143bso165466756d6.0
        for <linux-bluetooth@vger.kernel.org>; Tue, 01 Dec 2026 15:18:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796167137; x=1796771937; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oeKbYB2akmJ5xekg0pFLRCE7sJu47aDuzYQzpu95j3A=;
        b=Z1FgXb/NIsKW5sFzwv64x1N5ZIHBMasotD0ME3bNIW4ey4k5a7igu7F6GUn6vcdPmX
         WVVbpI5e4srsw0Q/UqyzVWxxB8mF9hsNCrKB//qWyeJISWBD1/5vHQVvllqxCiRJfylq
         va4+vW+UGO20zMgGL7v0suj6uDrii/x+qz2TCXq0wri0FpE6r0mpxV1f4FOzN83gqupY
         79aegypLEYCBuHi+hS+CETvU5+UMvdMS4W/XW5f3WPYgU7RtyMYI7kpZLP/qLr4uMcqD
         lQZuNuVmGakwjRaz8p0Kbb42+K4AG2cDKHDiZTBewyd/3CK/Gkr3QsITmsEjuHwhZGyE
         DeAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796167137; x=1796771937;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oeKbYB2akmJ5xekg0pFLRCE7sJu47aDuzYQzpu95j3A=;
        b=G0MtUMhvsuSopVevIs0+LkLsKssVFSzZTkWcp8Ph6IiGyNAUGaNM2/gSPDYBslb9K5
         xvHUj/2F7uoDGe7IKaKYLxfaPasTyD0RlBB4IdwmQh2YSrg/nSR7HFFkuVMfDMaE0B0y
         8gxgAq8DhuienoFrWBr7inNO5RZVa9gJqhnKMwyVqrBUYfsf+PsmSYp8bG/UYRnKuqCT
         bi/QZvTLPj6MrJajn1cu4q9gEcLc27gLJ+a13h9TlmdqMK3TTyP9IOdJ8ad3MR3B7Z73
         KVn7Lt6Kf9xndqi1l4/AsJXq8yUEBw7srN3HagRFWHITKzIazEgaKeCyMiGU6IjDCSah
         DNSA==
X-Gm-Message-State: APuU4Z/dEqkkSpwvsYxAnW2BlbIDaIhICk+j5cWX5QOoT5dcSJ5HuQQb
	CckD2gdsnZTQYoqxwP8jA/IBaYa8sBL2iW4+dzel0d7pnAPUgMrwAAO61qXIEEY4avwDDpDDNpu
	mJ2340aJWqDppm3wn+2okEWy1USyBsMlpFD7tXv+79G8oQwaAeiORsfRJfsQw+otHF8wteB32wc
	hWaaETUgRkg47GLulGy7uZ8Z5F9thZWMpYc9/IsuoAAHlmxeZQgH74Xo/n3NU=
X-Received: from qvcu14.prod.google.com ([2002:a05:6214:1c0e:b0:921:532:e1c9])
 (user=durandal job=prod-delivery.src-stubby-dispatcher) by
 2002:ad4:5c4c:0:b0:921:c462:c399 with SMTP id 6a1803df08f44-921c462c535mr37017196d6.14.1796167136919;
 Tue, 01 Dec 2026 15:18:56 -0800 (PST)
Date: Tue,  1 Dec 2026 18:18:50 -0500
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261201231851.2801255-1-durandal@google.com>
Subject: [PATCH sbc] sbc: Fix SBC_ALIGNED attribute order in sbv_priv
From: James Getzendanner <durandal@google.com>
To: linux-bluetooth@vger.kernel.org
Cc: James Getzendanner <durandal@google.com>
Content-Type: text/plain; charset="UTF-8"

Found by clang with -Wignored-attributes

https://godbolt.org/z/7rGM6dKbY

Signed-off-by: James Getzendanner <durandal@google.com>
---
 sbc/sbc.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/sbc/sbc.c b/sbc/sbc.c
index 2fab366..c8aaff5 100644
--- a/sbc/sbc.c
+++ b/sbc/sbc.c
@@ -981,9 +981,9 @@ static void sbc_encoder_init(bool msbc, struct sbc_encoder_state *state,
 struct sbc_priv {
 	bool init;
 	bool msbc;
-	struct SBC_ALIGNED sbc_frame frame;
-	struct SBC_ALIGNED sbc_decoder_state dec_state;
-	struct SBC_ALIGNED sbc_encoder_state enc_state;
+	SBC_ALIGNED struct sbc_frame frame;
+	SBC_ALIGNED struct sbc_decoder_state dec_state;
+	SBC_ALIGNED struct sbc_encoder_state enc_state;
 	int (*unpack_frame)(const uint8_t *data, struct sbc_frame *frame,
 			size_t len);
 	ssize_t (*pack_frame)(uint8_t *data, struct sbc_frame *frame,
-- 
2.56.1.911.g883d8bcb20-goog

