Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=37.230.196.243
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796730679;
	b=XDXpps3gF489+3pY4813ci421CKd7mZU8GQ4Vj+sfaV2i0/oJJQXQfmbi8g96t0KNDOH
	 SpYrBuLkRLvIIBSdJLakALsciNTylzhhf83Mx/UXdKsidA6j2zg7nsVJmeGXpgn5KQqmE
	 b6ccWjKq5YQhZhhol2sicNlDA4ExqP9OarLqfDCRLD8sbkyIjpvLh+/mkOHR3Ae5GChMt
	 BcMKTdIOahat3g6oMOlUGKo9Q7217WYBKrTWtYebPCYIZ7Tu21eMcQL2/DilfTQ5oPpux
	 qdRJSjeziq2CSGtB0dO36PwU2ELbLRfPn29M4lazzRBrB5LNCWDLe9Qn47Abf5EFIuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796730679;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:From:To:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-KSMG-AntiPhishing:X-KSMG-AntiSpam-Auth:
	 X-KSMG-AntiSpam-Envelope-From:X-KSMG-AntiSpam-Info:
	 X-KSMG-AntiSpam-Interceptor-Info:X-KSMG-AntiSpam-Lua-Profiles:
	 X-KSMG-AntiSpam-Method:X-KSMG-AntiSpam-Rate:X-KSMG-AntiSpam-Status:
	 X-KSMG-AntiSpam-Version:X-KSMG-AntiVirus:X-KSMG-AntiVirus-Status:
	 X-KSMG-LinksScanning:X-KSMG-Message-Action:X-KSMG-Rule-ID;
	bh=t8DRgAUpIUXxiAZGm/X5kilJGE1Old6evA0YqhPdqws=;
	b=TEPROEtcc265njgs+X8+2mYh+HtuEpLpgqh48GPGryORGXoabUC5yl+MvrwQskP3OYMx
	 p8gvMCIPTuX0oeEOAo6tnNkMVc147JBJov2LCgts8hbTZOahAfcQqJUEMiFRG3H5wNMfH
	 FhTUJrxTnriV7hQUaMBCkF4EWxfafddVLd+I9pkZUF9N+ldiQn7hcfZRRdQBhFHvPYTz/
	 yCJ4ngIMbm+Loip8RQWP7thKRGctpsEaw75WrG1WMEabPTf27sA4iBIBwKV5T7yxszokD
	 q4WLBuEazVa8qN7c0FsdbbFKZneLjl2jUUTHmRWQ+iaiMz4NCe4Kz+o3ohOPjLev1tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=astralinux.ru;
	spf=pass smtp.mailfrom=astralinux.ru;
	dkim=pass header.d=astralinux.ru header.i=@astralinux.ru header.a=rsa-sha256 header.s=mail header.b=RsZJn+5+;
	arc=none smtp.remote-ip=37.230.196.243
Received: from mail-gw01.astralinux.ru (mail-gw01.astralinux.ru [37.230.196.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35DF6606A31D
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 11:51:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35DF6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=astralinux.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=astralinux.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=astralinux.ru header.i=@astralinux.ru header.a=rsa-sha256 header.s=mail header.b=RsZJn+5+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=astralinux.ru;
	s=mail; t=1796730675;
	bh=bbwxeGyb8MTzBcf6sy+l6R9R9jHpDK6eIJ1vUPfKufs=;
	h=From:To:Subject:Date:From;
	b=RsZJn+5+LbO2nG127vsvbXjvE8UFmY/uCxRVrVsa6WCrgh+E4QXyXc1NdtRkJTAHB
	 GbUgXsjwAc8tYEO+uW962u0V1KYU6Ww3QnNyd/H1wG4qj8ap9Swr/9ANc4G4tfD6zX
	 GLCClf0NoamNUYFaUo7cJatSxvv50BNuPJcPvXrg/Tz0Dn8dCbQmgo7iSmDiS43fMH
	 kcooyjbl8habUSW7Hi39SQsT2XEH3xClPHbqs8G7JlwBi6JEj9BvIl2jf/WaMgWWas
	 VjY6MeMD6mkbLlRyHb1xfs/5cXFM3mAo1vg5GXlPTNwQqGjFoJMqJSPP80wWbqJHgp
	 7KeoVUGRarbRg==
Received: from gca-sc-a-srv-ksmg01.astralinux.ru (localhost [127.0.0.1])
	by mail-gw01.astralinux.ru (Postfix) with ESMTP id 636B025C33
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 14:51:15 +0300 (MSK)
Received: from mail.astralinux.ru (unknown [10.205.207.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail-gw01.astralinux.ru (Postfix) with ESMTPS
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 14:51:15 +0300 (MSK)
Received: from 401ffc8846f1.devsec.astralinux.ru (unknown [10.203.69.54])
	by mail.astralinux.ru (Postfix) with ESMTPA id 4jkHNy6Tfjzjx0
	for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 14:51:14 +0300 (MSK)
From: Andrey Kolesnik <akolesnik@astralinux.ru>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ] gobex: Fix utf16 leak in g_obex_header_encode
Date: Tue,  8 Dec 2026 11:51:06 +0000
Message-Id: <20261208115106.203187-1-akolesnik@astralinux.ru>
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
X-KSMG-AntiSpam-Info: LuaCore: 137 0.3.137 b38bf689564ab3736c649271a1585df5cebd87d6, {date_rfc_vio_soft_silent}, {Tracking_internal2}, {Tracking_from_domain_doesnt_match_to}, mail.astralinux.ru:7.1.1;astralinux.ru:7.1.1;d41d8cd98f00b204e9800998ecf8427e.com:7.1.1;127.0.0.199:7.1.2, FromAlignment: s
X-KSMG-AntiSpam-Interceptor-Info: scan successful
X-KSMG-AntiSpam-Lua-Profiles: 208249 [Dec 08 2026]
X-KSMG-AntiSpam-Method: none
X-KSMG-AntiSpam-Rate: 0
X-KSMG-AntiSpam-Status: not_detected
X-KSMG-AntiSpam-Version: 6.1.1.29
X-KSMG-AntiVirus: Kaspersky Secure Mail Gateway, version 2.1.0.7854, bases: 2026/12/08 10:02:00 #29058664
X-KSMG-AntiVirus-Status: NotDetected, skipped
X-KSMG-LinksScanning: NotDetected
X-KSMG-Message-Action: skipped
X-KSMG-Rule-ID: 1

When encoding a unicode header, the UTF-16 buffer allocated by
utf8_to_utf16() was not freed if the converted string did not fit
into the output buffer, leaking it on that error path.
---
 gobex/gobex-header.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/gobex/gobex-header.c b/gobex/gobex-header.c
index f368f0e22..334d83ff4 100644
--- a/gobex/gobex-header.c
+++ b/gobex/gobex-header.c
@@ -121,8 +121,12 @@ gssize g_obex_header_encode(GObexHeader *header, void *buf, gsize buf_len)
 	switch (G_OBEX_HDR_ENC(header->id)) {
 	case G_OBEX_HDR_ENC_UNICODE:
 		utf16_len = utf8_to_utf16(&utf16, header->v.string);
-		if (utf16_len < 0 || (guint16) utf16_len > buf_len)
+		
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

