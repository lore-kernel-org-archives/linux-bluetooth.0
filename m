Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=37.230.196.243
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816051;
	b=dOoOmWXGK/jq7lL+HXl7b899XDUpDUNzaepA11htQqsLZOUF2pJWbco68ps3Qbv0USH1
	 /E/ZRU+C2mtN356QpmHhEf6uvx+gaNo/132K9bq4w491jHm1aU6L7lkoTaFWVnto5hYtm
	 1WCDkbmF5hvwCRDaydklWey4ly826Efa7FKkpafDhwCYEuOLbyVp/vuGSsfX+ZCypHheq
	 7A1x0clKJZpZ4HkmECWJC+hI+7Pg5q+rSz3WQyf8AC6KyXMdjkeNlNZQ72c4ZQqV7shPy
	 llM9WF+zDc5pj6acUifsn8rZJAlXT/gpGIJKnTIJoEg5UuCAo+t2DtZlKx04CXvKEew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816051;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:From:To:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-KSMG-AntiPhishing:X-KSMG-AntiSpam-Auth:
	 X-KSMG-AntiSpam-Envelope-From:X-KSMG-AntiSpam-Info:
	 X-KSMG-AntiSpam-Interceptor-Info:X-KSMG-AntiSpam-Lua-Profiles:
	 X-KSMG-AntiSpam-Method:X-KSMG-AntiSpam-Rate:X-KSMG-AntiSpam-Status:
	 X-KSMG-AntiSpam-Version:X-KSMG-AntiVirus:X-KSMG-AntiVirus-Status:
	 X-KSMG-LinksScanning:X-KSMG-Message-Action:X-KSMG-Rule-ID;
	bh=HwnHbyXgGygNhw0X+CYe1E3m1+4QTcZN+9fsjesJJ/U=;
	b=WG5prF4lCOso7PsT4lH+hgZXQcR0pDrRo8Pwe3wJHH+P33mKvxRFiRiE8Rm5I5qyepks
	 3UcLN3v48xoRNlZL9ptsEletYsHxjMS4uyEFOaDXzC3V4eAxqz7M0vsxDmnFQyZkB6tt8
	 f8/n70oVwCF9Def2Z2BQFVwzRXyeIeW4o1Qx9+ux9e5KUt4c/Im4lVZS4FsiJ3WMlQRrH
	 Iv4azK4oBLKlyGCIk9Vgw2WvkS0BjJ0Sz36C9RNpZ1tVA3P/F4X/n5axc60VEshqo2XD+
	 47n3SQmMkMmwDgoJqt2qfZl8DGor2CEYC72bB2MlWD8973Fa/PCZEphr5MEZ4Mlzi+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=astralinux.ru;
	spf=pass smtp.mailfrom=astralinux.ru;
	dkim=pass header.d=astralinux.ru header.i=@astralinux.ru header.a=rsa-sha256 header.s=mail header.b=aEI4iKDa;
	arc=none smtp.remote-ip=37.230.196.243
Received: from mail-gw01.astralinux.ru (mail-gw01.astralinux.ru [37.230.196.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4043B606A32D
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 11:34:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4043B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=astralinux.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=astralinux.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=astralinux.ru header.i=@astralinux.ru header.a=rsa-sha256 header.s=mail header.b=aEI4iKDa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=astralinux.ru;
	s=mail; t=1796816047;
	bh=G3kMQczo0r7UnujfAzOhSR/+z3zh/xXY/WAXDKm2WT0=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=aEI4iKDa/Vp36Ss2Hi3xSU6qIasvfjte3lVqGwTKncO8pSVxA1PB8MrOy3Z2rLr5Y
	 WQo2u9977SRbApaGj2ShZvfqKYW7PXznNmWwHelfXslvexuY/Kvt7L1Pj9+jRlbL3w
	 T2Ke2WtvtmzA+UvKiL1qK+KJJtEAJRalQFjrXX8wgYT4OECYdOLWF+RC+FOQqamAXO
	 ik85KDA1nM5u0GIwJXzceEHNlhWnb3dh87V/j/MuZSkt7A2ANLZhuRbzAwf2krOeWB
	 Vr6xntZ/LPjr3UnvcgMPniRu4iSVEkEldaIfK6WaORH7wAYUw+/d0xuCFGv/p6/NDu
	 0GW4WKygt6n+Q==
Received: from gca-sc-a-srv-ksmg01.astralinux.ru (localhost [127.0.0.1])
	by mail-gw01.astralinux.ru (Postfix) with ESMTP id 458E325457
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 14:34:07 +0300 (MSK)
Received: from mail.astralinux.ru (unknown [10.205.207.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail-gw01.astralinux.ru (Postfix) with ESMTPS
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 14:34:06 +0300 (MSK)
Received: from 401ffc8846f1.devsec.astralinux.ru (unknown [10.203.69.54])
	by mail.astralinux.ru (Postfix) with ESMTPA id 4jktyk4bVPzwLj
	for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 14:34:06 +0300 (MSK)
From: Andrey Kolesnik <akolesnik@astralinux.ru>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v3 2/2] unit/test-gobex-header: Add non-BMP name test
Date: Wed,  9 Dec 2026 11:34:00 +0000
Message-Id: <20261209113400.203382-2-akolesnik@astralinux.ru>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261209113400.203382-1-akolesnik@astralinux.ru>
References: <20261209113400.203382-1-akolesnik@astralinux.ru>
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
X-KSMG-AntiSpam-Info: LuaCore: 137 0.3.137 b38bf689564ab3736c649271a1585df5cebd87d6, {date_rfc_vio_soft_silent}, {Tracking_internal2}, {Tracking_from_domain_doesnt_match_to}, mail.astralinux.ru:7.1.1;astralinux.ru:7.1.1;127.0.0.199:7.1.2;d41d8cd98f00b204e9800998ecf8427e.com:7.1.1, FromAlignment: s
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

Add a test encoding a name header with a character outside the Basic
Multilingual Plane, which is encoded as a UTF-16 surrogate pair, and
check both the header length and the encoded data.
---
v2: Resend as separate emails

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

