Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=37.230.196.243
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816052;
	b=otVDQ2vBPJAxD5gJTEAOsNvbyr07dsXEyHoI7klEF6vgDJvapGeKxodNprqI/ObWEsVR
	 yw2QJisPEmWEUW/zRv5A7hJ01wReNZ95Wb8+A1xbL+/r1y9fWFbg7eKJYrcJ7oJbXqGvi
	 f+uMq2doG/G+9iEh5qwT+vcRVRcXTgM+NSIEdZEPiZUuR3YQa1/Dm1avA+9H8XNaTFb3v
	 GsACFcoHV/9TdNJ+ynX0aqlUwUN+gA7xnYFjZeA6cQXx49omLxtZHOdIj0VnZWGFPJT9F
	 zvWpMvccF3uAhHHjTl2jV1CZFCrU8YnmNxa05Q/zQZOo98HgLkqU390taZE/29Xw75A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816052;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:From:To:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-KSMG-AntiPhishing:X-KSMG-AntiSpam-Auth:
	 X-KSMG-AntiSpam-Envelope-From:X-KSMG-AntiSpam-Info:
	 X-KSMG-AntiSpam-Interceptor-Info:X-KSMG-AntiSpam-Lua-Profiles:
	 X-KSMG-AntiSpam-Method:X-KSMG-AntiSpam-Rate:X-KSMG-AntiSpam-Status:
	 X-KSMG-AntiSpam-Version:X-KSMG-AntiVirus:X-KSMG-AntiVirus-Status:
	 X-KSMG-LinksScanning:X-KSMG-Message-Action:X-KSMG-Rule-ID;
	bh=5mH+4Lufkdvhw7EYA6KRi2h8Flen0E7Ue8crzGanXCI=;
	b=DqZTcu5clFM9yUILOOYTOVsLzssRACBQU46cceb3nvxy+VMAnD5Pr7ZPEKiSwbGJqf/w
	 6FqpQy4FH+mV+eo0gJ6oiba4qwKXJJVBZvP/lP58w+o98XoqfOeuvEKBucGqBPyf9egXp
	 mmKCL6lpRmmEifz864a8isqdtwfrwZjn8xjpIio/7UI+sPkxBnK4EHNQBHV+SYjU3XYnq
	 90+zOpLwuJxhpSIFasALGK8liXcgWz4hUBhLpVnEJsDo23KHqxN+7GkgcdQ74Z5lbMFLW
	 F8Nzp5MtzXZqQVVSXy0pW5Y2rIVUPXaxavoTaHDwGt5MqWs+01X7IipEV8cLg8lVELQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=astralinux.ru;
	spf=pass smtp.mailfrom=astralinux.ru;
	dkim=pass header.d=astralinux.ru header.i=@astralinux.ru header.a=rsa-sha256 header.s=mail header.b=owKnQkiI;
	arc=none smtp.remote-ip=37.230.196.243
Received: from mail-gw01.astralinux.ru (mail-gw01.astralinux.ru [37.230.196.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40568606A32F
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 11:34:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40568606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=astralinux.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=astralinux.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=astralinux.ru header.i=@astralinux.ru header.a=rsa-sha256 header.s=mail header.b=owKnQkiI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=astralinux.ru;
	s=mail; t=1796816048;
	bh=lb657SD3hWSLAdqyFEPPJByEXkbKTilQmidD+3oXKV8=;
	h=From:To:Subject:Date:From;
	b=owKnQkiIV2Eau5WhpPbnJrT3HUbPcz+hs0wkbUWlOzp54TH9pBeXDH4L3CpsQ5OYZ
	 mugiGkJ+eD2mIZE7s+LNTWbvcEkg8swQfcLPpMQTNZlvZv31AEjoQQO3MgutilgWe2
	 Lgkx713X9LmRh+Vx5rDTfzZsxmzSbVFIS6go6Hz9NYVVNZs6uW+6iHsuevqV728d5l
	 1nxMH6t+HrlnbIJc7shSaQfMS0nR1Xo5bmqo2wn7qPfnIFl00OGt16eZ3I/1HDi718
	 PFPc2EYastIX+ZPjFc2d/fVrf6Rq8rWewKrZbHym4beVjQolbM17eGRvcia/JxQzyv
	 hb4FDZJVr/+sQ==
Received: from gca-sc-a-srv-ksmg01.astralinux.ru (localhost [127.0.0.1])
	by mail-gw01.astralinux.ru (Postfix) with ESMTP id 1D2BF26434
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 14:34:08 +0300 (MSK)
Received: from mail.astralinux.ru (unknown [10.205.207.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail-gw01.astralinux.ru (Postfix) with ESMTPS
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 14:34:06 +0300 (MSK)
Received: from 401ffc8846f1.devsec.astralinux.ru (unknown [10.203.69.54])
	by mail.astralinux.ru (Postfix) with ESMTPA id 4jktyk3zWrzwLh
	for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 14:34:06 +0300 (MSK)
From: Andrey Kolesnik <akolesnik@astralinux.ru>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v3 1/2] gobex: Fix unicode header length for non-BMP chars
Date: Wed,  9 Dec 2026 11:33:59 +0000
Message-Id: <20261209113400.203382-1-akolesnik@astralinux.ru>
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
X-KSMG-AntiSpam-Info: LuaCore: 137 0.3.137 b38bf689564ab3736c649271a1585df5cebd87d6, {date_rfc_vio_soft_silent}, {Tracking_internal2}, {Tracking_from_domain_doesnt_match_to}, mail.astralinux.ru:7.1.1;127.0.0.199:7.1.2;astralinux.ru:7.1.1;d41d8cd98f00b204e9800998ecf8427e.com:7.1.1, FromAlignment: s
X-KSMG-AntiSpam-Interceptor-Info: scan successful
X-KSMG-AntiSpam-Lua-Profiles: 208292 [Dec 09 2026]
X-KSMG-AntiSpam-Method: none
X-KSMG-AntiSpam-Rate: 0
X-KSMG-AntiSpam-Status: not_detected
X-KSMG-AntiSpam-Version: 6.1.1.29
X-KSMG-AntiVirus: Kaspersky Secure Mail Gateway, version 2.1.0.7854, bases: 2026/12/09 08:20:00 #29064603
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

  gobex/gobex-header.c:129:g_obex_header_encode: assertion failed
  (utf16_len + 3 == header->hlen): (27 == 25)

Compute the length with utf8_to_utf16(), the same helper which is used
when encoding the header, so both values always match.
---
v2: Resend as separate emails, fix commit message line length

 gobex/gobex-header.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/gobex/gobex-header.c b/gobex/gobex-header.c
index d999598eb..89466632d 100644
--- a/gobex/gobex-header.c
+++ b/gobex/gobex-header.c
@@ -407,6 +407,8 @@ gboolean g_obex_header_get_uint32(GObexHeader *header, guint32 *val)
 GObexHeader *g_obex_header_new_unicode(guint8 id, const char *str)
 {
 	GObexHeader *header;
+	gunichar2 *utf16;
+	glong utf16_len;
 	gsize len;
 
 	g_obex_debug(G_OBEX_DEBUG_HEADER, "header 0x%02x", G_OBEX_HDR_ENC(id));
@@ -420,8 +422,15 @@ GObexHeader *g_obex_header_new_unicode(guint8 id, const char *str)
 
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

