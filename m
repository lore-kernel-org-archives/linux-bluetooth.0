Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=37.230.196.243
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796813956;
	b=kLos6NfjSKQEsD8Yi+X9xE693FKJ8sCUcy/lQ7/E7Vij19a6UU1Dpz35N2+F45CW6Hl0
	 Ng/fLknmm6wJtWL1ZiZYgyFE9Ktmqf5KAYJ+xXcTRwCb0yL1UzwcGpC/vGlDBXtY8RW7l
	 edKRqFeoQTrRIJASgOLaUIQ079vpTwDj5M1C8jxLnx7rsuhOYt7BI8YX6OehxmTV8Pg1G
	 IgEvW8dqyYwhwdbCWfN603+wW18v6gvJKLL9+JiPBtoCiVFJs/N/ZLo/odmBJTVwb85iD
	 YATuDlUxDwSWzb+Ruf0xyHMyU+OHGczfVeGLnEsz/VvjmqUw92v4fLZUteZR9YQr2/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813956;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:From:To:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-KSMG-AntiPhishing:X-KSMG-AntiSpam-Auth:
	 X-KSMG-AntiSpam-Envelope-From:X-KSMG-AntiSpam-Info:
	 X-KSMG-AntiSpam-Interceptor-Info:X-KSMG-AntiSpam-Lua-Profiles:
	 X-KSMG-AntiSpam-Method:X-KSMG-AntiSpam-Rate:X-KSMG-AntiSpam-Status:
	 X-KSMG-AntiSpam-Version:X-KSMG-AntiVirus:X-KSMG-AntiVirus-Status:
	 X-KSMG-LinksScanning:X-KSMG-Message-Action:X-KSMG-Rule-ID;
	bh=HwnHbyXgGygNhw0X+CYe1E3m1+4QTcZN+9fsjesJJ/U=;
	b=VXlk6vjzPvOEoiVTDFA4tejuzrUftl43Lzi3Hn8yKU60akkt68V4j28coP8VrDqqApGK
	 2J0WAAx+km5rdSi/3obkrNHDNHYnWle6njnfslhPD/QSBqeJeHhQ9lqLU0eiFl4yTX40+
	 rWkZ9FnUvwM/tT7lh3FDFjWcbwjpAdvFNdSRylRxx6odAmQ4dzUmcv2pN9VXxGsBykXMQ
	 On+fS4uk+EhK7zmBxrUSyblkiLhy524GzQUIb2Lvs8wDkcK68UOfj+QXyUNUsJPGuijFn
	 iqvMoK+3CulMdv8YPl0eMU7WY+Gl2lnvVT8YYxVwBhTZi+rG/XlWWoTkYlnjTCuQJoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=astralinux.ru;
	spf=pass smtp.mailfrom=astralinux.ru;
	dkim=pass header.d=astralinux.ru header.i=@astralinux.ru header.a=rsa-sha256 header.s=mail header.b=F17O60Fi;
	arc=none smtp.remote-ip=37.230.196.243
Received: from mail-gw01.astralinux.ru (mail-gw01.astralinux.ru [37.230.196.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EF37606A32D
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 10:59:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EF37606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=astralinux.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=astralinux.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=astralinux.ru header.i=@astralinux.ru header.a=rsa-sha256 header.s=mail header.b=F17O60Fi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=astralinux.ru;
	s=mail; t=1796813945;
	bh=G3kMQczo0r7UnujfAzOhSR/+z3zh/xXY/WAXDKm2WT0=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=F17O60FiFd4vZGCmSBcd8uCE9H47CgZsngr5+ram4HUs+8M0SKAnMRgL4b/TKlwlP
	 iQLoD0xKST6eDlWI27v2h0QubtDhTL6PrBGrTNSZYpXEnhJ6/deoNTBThuPx0CXXOP
	 Yx8kWMkFgfmyFa17zEwCam7Evw/fl7imm0Q6NUMH2tn502nOPoYpyBZ1RzjEVYWMTp
	 E1djCsbThXd0uNFBArh+7wpdcYL4YI8PoJAvAnh6qxLCa1wQogAqUSLXZzj7PKjHxY
	 2KVCUSh48PWvbgdsnA7S5ZQoFpo4686bN/9IyTNjMwjPPjXhFDHlmt/WOZo2mGldaL
	 1be7QlaVcPEug==
Received: from gca-sc-a-srv-ksmg01.astralinux.ru (localhost [127.0.0.1])
	by mail-gw01.astralinux.ru (Postfix) with ESMTP id F1BBD26431
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 13:59:05 +0300 (MSK)
Received: from mail.astralinux.ru (unknown [10.205.207.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail-gw01.astralinux.ru (Postfix) with ESMTPS
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 13:59:05 +0300 (MSK)
Received: from 401ffc8846f1.devsec.astralinux.ru (unknown [10.203.69.54])
	by mail.astralinux.ru (Postfix) with ESMTPA id 4jktBK2yYVzwNQ
	for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 13:59:05 +0300 (MSK)
From: Andrey Kolesnik <akolesnik@astralinux.ru>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 2/2] unit/test-gobex-header: Add non-BMP name test
Date: Wed,  9 Dec 2026 10:59:00 +0000
Message-Id: <20261209105900.203365-3-akolesnik@astralinux.ru>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261209105900.203365-1-akolesnik@astralinux.ru>
References: <20261209105900.203365-1-akolesnik@astralinux.ru>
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
X-KSMG-AntiSpam-Info: LuaCore: 137 0.3.137 b38bf689564ab3736c649271a1585df5cebd87d6, {date_rfc_vio_soft_silent}, {Tracking_internal2}, {Tracking_from_domain_doesnt_match_to}, 127.0.0.199:7.1.2;mail.astralinux.ru:7.1.1;astralinux.ru:7.1.1;d41d8cd98f00b204e9800998ecf8427e.com:7.1.1, FromAlignment: s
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

