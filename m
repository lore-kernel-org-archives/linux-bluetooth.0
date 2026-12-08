Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=37.230.196.243
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743145;
	b=hfK0p9ZthUsM9Aa09BtYLb6QqRQ0DXnw5mPDMilJxnbopBU+qJLyNbSUb6LINqNDUK02
	 d+XF4xEydDyhowpApWlDxOlmrPPP5KwQRWa8XYvw32rfsH9fsGCSJ+dStZGz2r/1wIZcB
	 M6QOuJMAUxxYvmJpTkEP1leoXp7eWUSSYXNh2Si1J19W6rnriyfQPn4y+RZDrwR+OQq6t
	 5+HBQEyF+wNRcF30jICHNZw8EFelUt7P3FH4U+5dbMOY3KCkv9L1oFS8xOkPFmu8es2I1
	 KzxJB42x3lgxkDbfZ5ECKOhCsk9KdyEq5ES+BMTQx7Gdb1kcUqXbWx5CkuoGnVownuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743145;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:From:To:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-KSMG-AntiPhishing:X-KSMG-AntiSpam-Auth:
	 X-KSMG-AntiSpam-Envelope-From:X-KSMG-AntiSpam-Info:
	 X-KSMG-AntiSpam-Interceptor-Info:X-KSMG-AntiSpam-Lua-Profiles:
	 X-KSMG-AntiSpam-Method:X-KSMG-AntiSpam-Rate:X-KSMG-AntiSpam-Status:
	 X-KSMG-AntiSpam-Version:X-KSMG-AntiVirus:X-KSMG-AntiVirus-Status:
	 X-KSMG-LinksScanning:X-KSMG-Message-Action:X-KSMG-Rule-ID;
	bh=knVX5dX5m5N+imP8lrd4xqm4DcAVWjY/Xzb095Gqu+0=;
	b=sW654w/DL0pukMWEbD4+67VTVp94SrqEJibt4El4pO8VrQsyneHHnCMrMb/xrfbjxAWy
	 e4vIhEBtJbQ3BKqj29A8PRvYk1nqSkrW98AGA5YK8RCR1OivDqdK8PhNo+R60S8koY59I
	 Cn8nPDoUH8YaROYDArXZavjpzB3/T7MRRMh6tfw7pFzHPAz5DVxpJm9bt1GIbSHb1tnTt
	 81/zBdNuw8YhkGukf4SYEe+n36D/lxo2xWX/6ZbogzX1TMfXPYjvpS08HYBNtJKqhzFiq
	 CrQxv2I8dX77gm83BReMNEeaMCl2JwwrY6RN1waTRk2iLVkPEgH49Rx2m8cvxMoV8BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=astralinux.ru;
	spf=pass smtp.mailfrom=astralinux.ru;
	dkim=pass header.d=astralinux.ru header.i=@astralinux.ru header.a=rsa-sha256 header.s=mail header.b=AYzg6di2;
	arc=none smtp.remote-ip=37.230.196.243
Received: from mail-gw01.astralinux.ru (mail-gw01.astralinux.ru [37.230.196.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECC24606A32D
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 15:19:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECC24606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=astralinux.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=astralinux.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=astralinux.ru header.i=@astralinux.ru header.a=rsa-sha256 header.s=mail header.b=AYzg6di2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=astralinux.ru;
	s=mail; t=1796743139;
	bh=dWjuVxT+FLESVzMdScweaH7M5pmV7l7YDUyUfP/3PwU=;
	h=From:To:Subject:Date:From;
	b=AYzg6di2aGRWmPMmVPcFhAwHH4iJOYsy1R7yo/qbDj/P/dHyKnKNiLRGY/eG5Kt0/
	 SNRiXEGV8plbXVL+FnpqGYqdXoTL0Bqjjxnlni/7EDL8jXgu9ZAQzuTPJZBnz9F/GS
	 d3UHN2Cjp8hPy/jwPoVUE6uWcUi8K/Pde/7E3EMoci5JOG610L2DNdhHGykGxoEPRa
	 6d81vQvmvtfV6sGB+tRdkp9/AWCHy53wC/l5JDa8eAU0QTV37sYeGDcvKBxdAsarEz
	 gvA6fCmss8gGf2p1AaUcp0yz+tynjOCiAWByvOTnsPj+HtOkTs1sZrA+cOBDlIHtMW
	 4TIMM5VGv8eyw==
Received: from gca-sc-a-srv-ksmg01.astralinux.ru (localhost [127.0.0.1])
	by mail-gw01.astralinux.ru (Postfix) with ESMTP id 5D2D5264CB
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 18:18:59 +0300 (MSK)
Received: from mail.astralinux.ru (unknown [10.205.207.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail-gw01.astralinux.ru (Postfix) with ESMTPS
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 18:18:58 +0300 (MSK)
Received: from 401ffc8846f1.devsec.astralinux.ru (unknown [10.203.69.54])
	by mail.astralinux.ru (Postfix) with ESMTPA id 4jkN0f444jzpRC
	for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 18:18:58 +0300 (MSK)
From: Andrey Kolesnik <akolesnik@astralinux.ru>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ 1/2] gobex: Fix unicode header length for non-BMP chars
Date: Tue,  8 Dec 2026 15:18:51 +0000
Message-Id: <20261208151851.203225-1-akolesnik@astralinux.ru>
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
X-KSMG-AntiSpam-Info: LuaCore: 137 0.3.137 b38bf689564ab3736c649271a1585df5cebd87d6, {date_rfc_vio_soft_silent}, {Tracking_internal2}, {Tracking_from_domain_doesnt_match_to}, d41d8cd98f00b204e9800998ecf8427e.com:7.1.1;mail.astralinux.ru:7.1.1;127.0.0.199:7.1.2;astralinux.ru:7.1.1, FromAlignment: s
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


From 0afcc647d88fa0f1fa6e2e447bf06f1c30188faf Mon Sep 17 00:00:00 2001
From: Andrey Kolesnik <akolesnik@astralinux.ru>
Date: Tue, 8 Dec 2026 06:24:29 -0700
Subject: [PATCH BlueZ 2/2] unit/test-gobex-header: Add non-BMP name test

Add a test encoding a name header with a character outside the Basic
Multilingual Plane, which is encoded as a UTF-16 surrogate pair, and
check both the header length and the encoded data.
---
 unit/test-gobex-header.c | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/unit/test-gobex-header.c b/unit/test-gobex-header.c
index 941e18d47..4026d0a2b 100644
--- a/unit/test-gobex-header.c
+++ b/unit/test-gobex-header.c
@@ -27,6 +27,9 @@ static uint8_t hdr_name_ascii[] = { G_OBEX_HDR_NAME, 0x00, 0x0b,
 static uint8_t hdr_name_umlaut[] = { G_OBEX_HDR_NAME, 0x00, 0x0b,
 				0x00, 0xe5, 0x00, 0xe4, 0x00, 0xf6,
 				0x00, 0x00 };
+static uint8_t hdr_name_non_bmp[] = { G_OBEX_HDR_NAME, 0x00, 0x09,
+				0xd8, 0x3d, 0xde, 0x00,
+				0x00, 0x00 };
 static uint8_t hdr_body[] = { G_OBEX_HDR_BODY, 0x00, 0x07, 1, 2, 3, 4 };
 static uint8_t hdr_actionid[] = { G_OBEX_HDR_ACTION, 0xab };
 
@@ -94,6 +97,26 @@ static void test_header_name_umlaut(void)
 	g_obex_header_free(header);
 }
 
+static void test_header_name_non_bmp(void)
+{
+	GObexHeader *header;
+	uint8_t buf[1024];
+	size_t len;
+
+	/* U+1F600 is encoded as a UTF-16 surrogate pair */
+	header = g_obex_header_new_unicode(G_OBEX_HDR_NAME, "\xf0\x9f\x98\x80");
+
+	g_assert(header != NULL);
+	g_assert_cmpuint(g_obex_header_get_length(header), ==,
+						sizeof(hdr_name_non_bmp));
+
+	len = g_obex_header_encode(header, buf, sizeof(buf));
+
+	assert_memequal(hdr_name_non_bmp, sizeof(hdr_name_non_bmp), buf, len);
+
+	g_obex_header_free(header);
+}
+
 static void test_header_bytes(void)
 {
 	GObexHeader *header;
@@ -552,6 +575,8 @@ int main(int argc, char *argv[])
 						test_header_name_ascii);
 	g_test_add_func("/gobex/test_header_name_umlaut",
 						test_header_name_umlaut);
+	g_test_add_func("/gobex/test_header_name_non_bmp",
+						test_header_name_non_bmp);
 	g_test_add_func("/gobex/test_header_bytes", test_header_bytes);
 	g_test_add_func("/gobex/test_header_uint8", test_header_uint8);
 	g_test_add_func("/gobex/test_header_uint32", test_header_uint32);
-- 
2.47.3

