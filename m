Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=37.230.196.243
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849005;
	b=JBLoKlSZdTH4xU06napUqDF6w/VcCtdNP3JIQNBdJuwo93tbjH8H6YtmbXPB+6F6chQ/
	 zEGY+UPfVDN5XvTKFoOfIRubLTP+trhN0PvLlPoky6UuipKiNHZF8emOLkaYTtuzkDRsm
	 51CAhrp8j/+6L0d8x2+Of+zKcNRT84awzahZTMAyNKpIblB73mcemx8DHdlSxrNODZQLw
	 u7uTohN5xEoMU9qO333VVlV2RNuVE46Qxiwkpw3XtOvWKHFqbRTPtEPjsdJjO4CBWHg51
	 DMGAUgT4HV15PIkofugLm0LMKEDZlYneoTMQHnVL85X4oR9P/CjN1o92XVdaFTtWkXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849005;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:From:To:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-KSMG-AntiPhishing:X-KSMG-AntiSpam-Auth:
	 X-KSMG-AntiSpam-Envelope-From:X-KSMG-AntiSpam-Info:
	 X-KSMG-AntiSpam-Interceptor-Info:X-KSMG-AntiSpam-Lua-Profiles:
	 X-KSMG-AntiSpam-Method:X-KSMG-AntiSpam-Rate:X-KSMG-AntiSpam-Status:
	 X-KSMG-AntiSpam-Version:X-KSMG-AntiVirus:X-KSMG-AntiVirus-Status:
	 X-KSMG-LinksScanning:X-KSMG-Message-Action:X-KSMG-Rule-ID;
	bh=qumhh+90k52RjVIdrdixUZwpX7Rx1qR4YpMrRXVYgUo=;
	b=EJc5tsx43YU8hoRYcaq+QSEYehmP01n1KImjjX/rNgJnMQcxdqeM4lWCrUWghVTFzmIP
	 zySGI2T2Zk5E/FZ94sdv5H0mizBRl4me4jPoACqLA4GBhS973vat201dAQwGoSGDG6+BX
	 LDPagl3Mt/hj4sXDbFFH8Llx8hGmTW3Wl/B9vvMj9PAL38JHSz3/tDSZLiAzV9aM0B7h2
	 LlkKnyfe5xIChVx1ApvtkKttmqnIBG1u1xMN/QiMlYvrOlZogBjkSkaoZa8pXAZT0gl7F
	 lAkTixoX4P+uDUCLRw4W5sSABkxwxqVLifJgmKqVXFJIW+vQ0RtijqM1myvNXuMJvPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=astralinux.ru;
	spf=pass smtp.mailfrom=astralinux.ru;
	dkim=pass header.d=astralinux.ru header.i=@astralinux.ru header.a=rsa-sha256 header.s=mail header.b="Wv/ean9e";
	arc=none smtp.remote-ip=37.230.196.243
Received: from mail-gw01.astralinux.ru (mail-gw01.astralinux.ru [37.230.196.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2249606A323
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 20:43:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2249606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=astralinux.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=astralinux.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=astralinux.ru header.i=@astralinux.ru header.a=rsa-sha256 header.s=mail header.b=Wv/ean9e
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=astralinux.ru;
	s=mail; t=1796849000;
	bh=GJcS4Ej8kwKggesF0rMrHW7d/P5n9W0YuF1964CGS50=;
	h=From:To:Subject:Date:From;
	b=Wv/ean9ei2RDKYwbBo3Hj7jTleTzZuvnHjbqsIaNod5NFEUBjGrRzNfajT7eoYnmt
	 QLs2iBhskm01n8UOLGup1IB7veCtNSI2WOpXogGhfIVqFZzVhJaubSc/GehEf3fWLo
	 W6aCyjl+CKp2qdy8c02Bz50euJry4PGHypIKgega17omRaIhUe7fJC7bv+JJZBl6oD
	 dSffPobhsdbRzxDzoNJiOycUbLuEgcCJJACp9FkpjWwMnYo+bQ5pvCuA4o8qunWZbU
	 QUOxkUIfO2UHuxroiucQyU+L+3nzX5BenwjqSPEswJSPCeB5pM5+7YrFIFmj5cAkl5
	 xQaxryHc7sAjw==
Received: from gca-sc-a-srv-ksmg01.astralinux.ru (localhost [127.0.0.1])
	by mail-gw01.astralinux.ru (Postfix) with ESMTP id C8A8524CD6
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 23:43:20 +0300 (MSK)
Received: from mail.astralinux.ru (unknown [10.205.207.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail-gw01.astralinux.ru (Postfix) with ESMTPS
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 23:43:20 +0300 (MSK)
Received: from 401ffc8846f1.devsec.astralinux.ru (unknown [10.203.69.54])
	by mail.astralinux.ru (Postfix) with ESMTPA id 4jl78S2VBcz12WG
	for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 23:43:20 +0300 (MSK)
From: Andrey Kolesnik <akolesnik@astralinux.ru>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ RESEND v2] gobex: Fix utf16 leak in g_obex_header_encode
Date: Wed,  9 Dec 2026 20:43:16 +0000
Message-Id: <20261209204316.206497-1-akolesnik@astralinux.ru>
X-Mailer: git-send-email 2.39.5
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
X-KSMG-AntiPhishing: NotDetected
X-KSMG-AntiSpam-Auth: dkim=none
X-KSMG-AntiSpam-Envelope-From: akolesnik@astralinux.ru
X-KSMG-AntiSpam-Info: LuaCore: 137 0.3.137 b38bf689564ab3736c649271a1585df5cebd87d6, {diag_burst_silent}, {date_rfc_vio_soft_silent}, {Tracking_internal2}, {Tracking_from_domain_doesnt_match_to}, astralinux.ru:7.1.1;mail.astralinux.ru:7.1.1;127.0.0.199:7.1.2;d41d8cd98f00b204e9800998ecf8427e.com:7.1.1, FromAlignment: s
X-KSMG-AntiSpam-Interceptor-Info: scan successful
X-KSMG-AntiSpam-Lua-Profiles: 208306 [Dec 09 2026]
X-KSMG-AntiSpam-Method: none
X-KSMG-AntiSpam-Rate: 0
X-KSMG-AntiSpam-Status: not_detected
X-KSMG-AntiSpam-Version: 6.1.1.29
X-KSMG-AntiVirus: Kaspersky Secure Mail Gateway, version 2.1.0.7854, bases: 2026/12/09 18:57:00 #29067196
X-KSMG-AntiVirus-Status: NotDetected, skipped
X-KSMG-LinksScanning: NotDetected
X-KSMG-Message-Action: skipped
X-KSMG-Rule-ID: 1

When encoding a unicode header, the UTF-16 buffer allocated by
utf8_to_utf16() was not freed if the converted string did not fit
into the output buffer, leaking it on that error path.
---
v2: Remove trailing whitespace

 gobex/gobex-header.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/gobex/gobex-header.c b/gobex/gobex-header.c
index f368f0e22..d999598eb 100644
--- a/gobex/gobex-header.c
+++ b/gobex/gobex-header.c
@@ -121,8 +121,11 @@ gssize g_obex_header_encode(GObexHeader *header, void *buf, gsize buf_len)
 	switch (G_OBEX_HDR_ENC(header->id)) {
 	case G_OBEX_HDR_ENC_UNICODE:
 		utf16_len = utf8_to_utf16(&utf16, header->v.string);
-		if (utf16_len < 0 || (guint16) utf16_len > buf_len)
+		if (utf16_len < 0 || (guint16) utf16_len > buf_len) {
+			g_free(utf16);
 			return -1;
+		}
+
 		g_assert_cmpuint(utf16_len + 3, ==, header->hlen);
 		u16 = g_htons(utf16_len + 3);
 		ptr = put_bytes(ptr, &u16, sizeof(u16));
-- 
2.47.3

