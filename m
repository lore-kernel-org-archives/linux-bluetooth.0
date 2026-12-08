Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=37.230.196.243
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743875;
	b=OWD+wDhpWfcC1y1bIWG9wYtrG7YQUI/oFRFVexWIAYimBk5L89Ke4c7J16Gdqmm3nBvg
	 ZphNZFOw8zPH+jHKsFR0se6rgOEyKIVhmp/yQUdsGNTjtPjJ4PucKnwjM5aS9Ip89Rt5t
	 IDe0ZhwS/hFf9VZCGGXGqCrC65YI7GXDsLFiQCzGOQdy+ysm+GMDycvdywfmp/Uwvo5lN
	 8AR9YtLWWhWD3eIDrTotJSrS4TfBzKJ6E3tRrvZ+JbQxC9J+9Smlq2uJAz4yxhNPMRZYE
	 7ZLFPgH335ZYQrxOVbxa6IGfR4rUfhtv72nFv/clO0gdsn9l14LEiroVaTpoxMW4atg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743875;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:From:To:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-KSMG-AntiPhishing:X-KSMG-AntiSpam-Auth:
	 X-KSMG-AntiSpam-Envelope-From:X-KSMG-AntiSpam-Info:
	 X-KSMG-AntiSpam-Interceptor-Info:X-KSMG-AntiSpam-Lua-Profiles:
	 X-KSMG-AntiSpam-Method:X-KSMG-AntiSpam-Rate:X-KSMG-AntiSpam-Status:
	 X-KSMG-AntiSpam-Version:X-KSMG-AntiVirus:X-KSMG-AntiVirus-Status:
	 X-KSMG-LinksScanning:X-KSMG-Message-Action:X-KSMG-Rule-ID;
	bh=20iezZqsIqEpbevVRws4ueEdIWFel4Gi35pnsS77tZI=;
	b=3dR3vFqsTVx8OJue3yI/NvHcEJQOn6rG4DHT2bYowO5bJczKfwZx7ndzrtDmpMrTT1xA
	 vFX5xzLXn89Kg8R/8iEqPY4kyn1RmPupDhZCPEcjdHpFZir8Aw+2hSQ8Q38xCbnHwT9T9
	 bHWyqfMFB6YJ69DDsgRvYRlVupJfTcJtiO81fymUkZfYQ3CBwRNt34x1XzKnnmmCRp6mQ
	 cMTD2giWMQvok+RvqbPptHUS7FYQ4g/6d9NfKFh8nc2Y8Ak6i6aflC7zlR2IGNKTS7Yzx
	 CNKY5UB2Pgi2xncY1Wq9M7/txs21mfjD2n2IBOgvH7poM+rnxIHYCtCYx9QebBjq0hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=astralinux.ru;
	spf=pass smtp.mailfrom=astralinux.ru;
	dkim=pass header.d=astralinux.ru header.i=@astralinux.ru header.a=rsa-sha256 header.s=mail header.b=M6GKfupJ;
	arc=none smtp.remote-ip=37.230.196.243
Received: from mail-gw01.astralinux.ru (mail-gw01.astralinux.ru [37.230.196.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20806606A330
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 15:31:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20806606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=astralinux.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=astralinux.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=astralinux.ru header.i=@astralinux.ru header.a=rsa-sha256 header.s=mail header.b=M6GKfupJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=astralinux.ru;
	s=mail; t=1796743871;
	bh=i02LT14L4O2Czv0W144xEU+pEvV5w2+NXoDLToO7R1s=;
	h=From:To:Subject:Date:From;
	b=M6GKfupJ/XqafTJH/rvEaswDytXSmF2Fz7qdXCRePyjfH7RgU01fTCyIywaF9Can/
	 rJy/+dRBXRrt7s5vbfO0qX+0/M721SCNONGSd9pRUz2hZz8jrs0gsyT1abevFpqS8H
	 ocAwsWUBA3V3OzorLVg/ZbIwHI7UfkBv9NSyV6IDij4qYmQ/nOS2nAv3wxIDNGzGqc
	 /NZNu4+zdRWsn8hHo8gwgi77vCoXef01XfdQdRHyHT+JOpEtNuvJc94w7u04ST+d3e
	 R25rMd78tmz6y1EuuiCrXDE1D7cMVhw+C4Lotj76NEaBcLf3CfpEZ01OeBCRhUFDCl
	 sdqgW1MBjRJXA==
Received: from gca-sc-a-srv-ksmg01.astralinux.ru (localhost [127.0.0.1])
	by mail-gw01.astralinux.ru (Postfix) with ESMTP id 9C18825BBB
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 18:31:11 +0300 (MSK)
Received: from mail.astralinux.ru (unknown [10.205.207.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail-gw01.astralinux.ru (Postfix) with ESMTPS
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 18:31:11 +0300 (MSK)
Received: from 401ffc8846f1.devsec.astralinux.ru (unknown [10.203.69.54])
	by mail.astralinux.ru (Postfix) with ESMTPA id 4jkNGl0bwhzmYl
	for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 18:31:11 +0300 (MSK)
From: Andrey Kolesnik <akolesnik@astralinux.ru>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ 1/2] gobex: Fix unicode header length for non-BMP chars
Date: Tue,  8 Dec 2026 15:31:01 +0000
Message-Id: <20261208153101.203238-1-akolesnik@astralinux.ru>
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
X-KSMG-AntiSpam-Info: LuaCore: 137 0.3.137 b38bf689564ab3736c649271a1585df5cebd87d6, {date_rfc_vio_soft_silent}, {Tracking_internal2}, {Tracking_from_domain_doesnt_match_to}, d41d8cd98f00b204e9800998ecf8427e.com:7.1.1;astralinux.ru:7.1.1;127.0.0.199:7.1.2;mail.astralinux.ru:7.1.1, FromAlignment: s
X-KSMG-AntiSpam-Interceptor-Info: scan successful
X-KSMG-AntiSpam-Lua-Profiles: 208265 [Dec 08 2026]
X-KSMG-AntiSpam-Method: none
X-KSMG-AntiSpam-Rate: 0
X-KSMG-AntiSpam-Status: not_detected
X-KSMG-AntiSpam-Version: 6.1.1.29
X-KSMG-AntiVirus: Kaspersky Secure Mail Gateway, version 2.1.0.7854, bases: 2026/12/08 14:00:00 #29059452
X-KSMG-AntiVirus-Status: NotDetected, skipped
X-KSMG-LinksScanning: NotDetected
X-KSMG-Message-Action: skipped
X-KSMG-Rule-ID: 1

g_obex_header_new_unicode() calculated the encoded header length
assuming that every character takes two bytes in UTF-16. Characters
outside the Basic Multilingual Plane, e.g. emoji, are encoded as
surrogate pairs and take four bytes, so the stored length was too small.

g_obex_header_encode() then compares it with the real encoded length
and the assertion aborts the process, e.g. when sending a file whose
name contains an emoji:

ERROR:gobex/gobex-header.c:130:g_obex_header_encode: assertion failed (utf16_len + 3 == header->hlen): (27 == 25)

Compute the length with utf8_to_utf16(), the same helper which is used
when encoding the header, so both values always match.
---
 gobex/gobex-header.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/gobex/gobex-header.c b/gobex/gobex-header.c
index 334d83ff4..012e03efd 100644
--- a/gobex/gobex-header.c
+++ b/gobex/gobex-header.c
@@ -408,6 +408,8 @@ gboolean g_obex_header_get_uint32(GObexHeader *header, guint32 *val)
 GObexHeader *g_obex_header_new_unicode(guint8 id, const char *str)
 {
 	GObexHeader *header;
+	gunichar2 *utf16;
+	glong utf16_len;
 	gsize len;
 
 	g_obex_debug(G_OBEX_DEBUG_HEADER, "header 0x%02x", G_OBEX_HDR_ENC(id));
@@ -421,8 +423,15 @@ GObexHeader *g_obex_header_new_unicode(guint8 id, const char *str)
 
 	len = g_utf8_strlen(str, -1);
 
+	/* Characters outside the BMP take two UTF-16 code units, so the
+	 * encoded length has to be computed the same way as on encoding.
+	 * Invalid UTF-8 is rejected later by g_obex_header_encode().
+	 */
+	utf16_len = utf8_to_utf16(&utf16, str);
+	g_free(utf16);
+
 	header->vlen = len;
-	header->hlen = len == 0 ? 3 : 3 + ((len + 1) * 2);
+	header->hlen = 3 + MAX(utf16_len, 0);
 	header->v.string = g_strdup(str);
 
 	g_obex_debug(G_OBEX_DEBUG_HEADER, "%s", header->v.string);
-- 
2.47.3

