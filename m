Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=37.230.196.243
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796813955;
	b=gHlezPYjUGUCrKqC+1NbcV/21WvVwgsk0TK8oJnjBGMEKwlBo53vKCayRqkDrWfN2Spr
	 ouTyzdSdSx3SxEme4SR7druDRMjEgA2zmZFsmb9hD8hzDRCEnl9+TRTMheBQCrJ7JiA/l
	 Ra5JmXrX7otUYyjQ4TV20gjsn0SjrElzIXQ5F2qoumh0+GXJT480FdsGxRt/EKEVXk/SA
	 d/z8xlbKkm1FbJK53cvBq666MvlwZd/jf09OdSc1aDMDrRfVdUE0DHbRHEOCzJxTG0vmA
	 xn/HKdkQAFSskHHaODvhpC5kwmFjd+Gi4dFbpp1fixcXQdJG49i1VvVis2zNPEk4XFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813955;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:From:To:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-KSMG-AntiPhishing:X-KSMG-AntiSpam-Auth:
	 X-KSMG-AntiSpam-Envelope-From:X-KSMG-AntiSpam-Info:
	 X-KSMG-AntiSpam-Interceptor-Info:X-KSMG-AntiSpam-Lua-Profiles:
	 X-KSMG-AntiSpam-Method:X-KSMG-AntiSpam-Rate:X-KSMG-AntiSpam-Status:
	 X-KSMG-AntiSpam-Version:X-KSMG-AntiVirus:X-KSMG-AntiVirus-Status:
	 X-KSMG-LinksScanning:X-KSMG-Message-Action:X-KSMG-Rule-ID;
	bh=qumhh+90k52RjVIdrdixUZwpX7Rx1qR4YpMrRXVYgUo=;
	b=ZE8XYFp96z9SC0b4dT6d9vjmJ+pO3c8Nk2E4V0X6D+kz8LYWxsiZdTJ8ox05YroTVZ/+
	 EOUfPMWKaYyb5tnWlaSZA30qD6jxI1ljP/OGmex1IrAGJ8cBv+UXT/Q/ucK455OXtZ6y6
	 ZkyCIOacIrc6zPpM8RE8MjzFnpGUZNhzPMnsd5lt6Kv4w8HAyURzS0QQK2I0DaZrTBZni
	 wXNPQmblnALUMCrtV6OiBCGpCmyJeDjmtNmW0XXanj/rJKH3CF40FJLirJW/1C2kURutx
	 bebNXaeMFq9rAX6jHwZC+eHtzZ3ctZj7I9eSvLBPx6PH87uN1grVilScPeDcODZRLbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=astralinux.ru;
	spf=pass smtp.mailfrom=astralinux.ru;
	dkim=pass header.d=astralinux.ru header.i=@astralinux.ru header.a=rsa-sha256 header.s=mail header.b=U84exFEl;
	arc=none smtp.remote-ip=37.230.196.243
Received: from mail-gw01.astralinux.ru (mail-gw01.astralinux.ru [37.230.196.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EF5B606A32F
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 10:59:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EF5B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=astralinux.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=astralinux.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=astralinux.ru header.i=@astralinux.ru header.a=rsa-sha256 header.s=mail header.b=U84exFEl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=astralinux.ru;
	s=mail; t=1796813945;
	bh=GJcS4Ej8kwKggesF0rMrHW7d/P5n9W0YuF1964CGS50=;
	h=From:To:Subject:Date:From;
	b=U84exFElWU+n39G91nBTwYJYbTrXGaPJUP+ODGOJyakLEJZy9kPtHyvHa1SEiVWgA
	 S616sg+88+wdzON6LAt3EOr4MBUwBDgfX60gpl7Re1DRWkXR65bELkj+GeJmJQ6DSS
	 xXdAG/7ft6dl/dXkmEOtcaQ+9PIDuq/YZFiy4S4HhPzlW2hzTqljXh65p1wjaRMUs0
	 MGSTqSUCCSGayCV7nr4cwk473/FO7guV37/EoGFgnxtjCeZ8aw3DmCTkpWHQ8Vbuq+
	 78ZXl+An9RhjAZQx0qmtBbqCfJ7xUpk6r/cpshKFP9SblOfVZhZgnKgApaVlNGtMgN
	 +D/t0zA94yjOQ==
Received: from gca-sc-a-srv-ksmg01.astralinux.ru (localhost [127.0.0.1])
	by mail-gw01.astralinux.ru (Postfix) with ESMTP id 9DA46263AB
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 13:59:05 +0300 (MSK)
Received: from mail.astralinux.ru (unknown [10.205.207.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail-gw01.astralinux.ru (Postfix) with ESMTPS
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 13:59:05 +0300 (MSK)
Received: from 401ffc8846f1.devsec.astralinux.ru (unknown [10.203.69.54])
	by mail.astralinux.ru (Postfix) with ESMTPA id 4jktBK1L0hzwNN
	for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 13:59:05 +0300 (MSK)
From: Andrey Kolesnik <akolesnik@astralinux.ru>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2] gobex: Fix utf16 leak in g_obex_header_encode
Date: Wed,  9 Dec 2026 10:58:58 +0000
Message-Id: <20261209105900.203365-1-akolesnik@astralinux.ru>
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
X-KSMG-AntiSpam-Info: LuaCore: 137 0.3.137 b38bf689564ab3736c649271a1585df5cebd87d6, {diag_burst_silent}, {date_rfc_vio_soft_silent}, {Tracking_internal2}, {Tracking_from_domain_doesnt_match_to}, 127.0.0.199:7.1.2;mail.astralinux.ru:7.1.1;astralinux.ru:7.1.1;d41d8cd98f00b204e9800998ecf8427e.com:7.1.1, FromAlignment: s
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

