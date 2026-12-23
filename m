Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=37.230.196.243
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798019072;
	b=u1pFtoMnnEcm/hV0048kp/FCY/wTtWu93tLyrJLybSOQqhZMrJ+3TtcXYB8dVognLkhl
	 quasm0rrm/mUurg9JDqftv/wDMiLXOo0Pcnf9OjwsSu0B3kma4M/ERkdeUMlQwSaF24Vh
	 rlzM56yXymD7XaeMjWB//OEWf++466IIGD/rXk3ox8PxrHFVi0LX+ukLlgYKvPaSlJF+W
	 A/RVx+GTThFfTWQvAKw+GPfOyhz6PwPo676FRekDcaz3Eyep/Fu/RTVBq/eI9eXR2Xo3D
	 7/bnjOsWhVP+chAisF5bU1Mgztw1k6/mR66Vw2MWGq/kzm0LAESGHtNzQihwNXMGN0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798019072;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-KSMG-AntiPhishing:X-KSMG-AntiSpam-Auth:
	 X-KSMG-AntiSpam-Envelope-From:X-KSMG-AntiSpam-Info:
	 X-KSMG-AntiSpam-Interceptor-Info:X-KSMG-AntiSpam-Lua-Profiles:
	 X-KSMG-AntiSpam-Method:X-KSMG-AntiSpam-Rate:X-KSMG-AntiSpam-Status:
	 X-KSMG-AntiSpam-Version:X-KSMG-AntiVirus:X-KSMG-AntiVirus-Status:
	 X-KSMG-LinksScanning:X-KSMG-Message-Action:X-KSMG-Rule-ID;
	bh=31g0mPvWjqCNhd0SGNqkT2pxH8IpnjQzJjcsU5/YhMk=;
	b=r5Y8K7RHjdgtgwmKSMFRnI6tzDKMAXwsfC2fJhfH2/ua9hj1BnxYk7tdt3+kOLCb2hng
	 G+OhKsEoc/AbMULxyXk+KtdxOjQR24mYFbX4LDq67mdVO6xkUgmxhPunMYAlfkNsyk5F2
	 0RzoreHADuROsMVf8O3TI8L03RCUwGdxD/ShkqG/omnKFvhUZnt9N9ztEvp1sfVqVCu18
	 5LWzyyqtr5bO8sSoTiOboYquvBBxK+TGUzpWr2UZ8RC2osWIjf2azvQjnzJyXgfCLCbGH
	 GX3zkUCQGr9qfnuLdQBPTJ9tg/L1Q3J2LDZlKYgom4kyiQeH8/yo/gqan0Avqjsojnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=astralinux.ru;
	spf=pass smtp.mailfrom=astralinux.ru;
	dkim=pass header.d=astralinux.ru header.i=@astralinux.ru header.a=rsa-sha256 header.s=mail header.b=CxmD6w6v;
	arc=none smtp.remote-ip=37.230.196.243
Received: from mail-gw01.astralinux.ru (mail-gw01.astralinux.ru [37.230.196.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CDB4606A333
	for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 09:44:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CDB4606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=astralinux.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=astralinux.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=astralinux.ru header.i=@astralinux.ru header.a=rsa-sha256 header.s=mail header.b=CxmD6w6v
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=astralinux.ru;
	s=mail; t=1798019062;
	bh=rGDG3fd8nHYjvzi8V4EVQbKlb2L/mLS/UEevXYHkhT4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=CxmD6w6vBSWcu4o3OGxIPjexqipPI08vw70PeIr+tz1UUM/nWkItrPzJEy8XPR8PG
	 DEmZDT2XuSdb6gZYPkflQ1TLu/D+Ancn7irHMvL9BAvcvoDrGu4JaP5YHkG+MU5Cfc
	 e/itLWQY0hiyw088Ip3kWu27kN0yRnU5bJ0FpPM9bWoErL7C/DmbT+Pt5Ph0mKMp6p
	 K9LDKMv6IMp8IpKNQwzvaYTenY8iazj/zawc6+EcwV37UL01CGMS9YElXwLSfy7/FF
	 OVkf0csdqx2GCCmhdOt6lcwBbJptHRz5xLfFTCfY9Ae8pC0u2I80JXw3pX349PMUm5
	 jgc/vTP872q9g==
Received: from gca-sc-a-srv-ksmg01.astralinux.ru (localhost [127.0.0.1])
	by mail-gw01.astralinux.ru (Postfix) with ESMTP id E28122673E
	for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 12:44:22 +0300 (MSK)
Received: from mail.astralinux.ru (unknown [10.205.207.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail-gw01.astralinux.ru (Postfix) with ESMTPS
	for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 12:44:22 +0300 (MSK)
Received: from 401ffc8846f1.devsec.astralinux.ru (unknown [10.203.69.54])
	by mail.astralinux.ru (Postfix) with ESMTPA id 4jvRsf20hDzK6b;
	Wed, 23 Dec 2026 12:44:22 +0300 (MSK)
From: Andrey Kolesnik <akolesnik@astralinux.ru>
To: linux-bluetooth@vger.kernel.org
Cc: Andrey Kolesnik <akolesnik@astralinux.ru>
Subject: [PATCH BlueZ 1/2] monitor: Clamp max_len in print_packet
Date: Wed, 23 Dec 2026 09:44:09 +0000
Message-Id: <20261223094410.321251-2-akolesnik@astralinux.ru>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261223094410.321251-1-akolesnik@astralinux.ru>
References: <20261223094410.321251-1-akolesnik@astralinux.ru>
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
X-KSMG-AntiSpam-Info: LuaCore: 139 0.3.139 774ac3deb691ec43dc651ed21a61d7679e3f8555, {Tracking_internal2}, {Tracking_from_domain_doesnt_match_to}, astralinux.ru:7.1.1;d41d8cd98f00b204e9800998ecf8427e.com:7.1.1;127.0.0.199:7.1.2;mail.astralinux.ru:7.1.1, {Tracking_test_seen_ips_negative}, {Tracking_test_seen_urls_domains_negative}, FromAlignment: s
X-KSMG-AntiSpam-Interceptor-Info: scan successful
X-KSMG-AntiSpam-Lua-Profiles: 208712 [Dec 23 2026]
X-KSMG-AntiSpam-Method: none
X-KSMG-AntiSpam-Rate: 0
X-KSMG-AntiSpam-Status: not_detected
X-KSMG-AntiSpam-Version: 6.1.1.29
X-KSMG-AntiVirus: Kaspersky Secure Mail Gateway, version 2.1.0.7854, bases: 2026/12/23 08:26:00 #29036837
X-KSMG-AntiVirus-Status: NotDetected, skipped
X-KSMG-LinksScanning: NotDetected
X-KSMG-Message-Action: skipped
X-KSMG-Rule-ID: 1

max_len for the packet text is derived from the terminal width and was
never bounded by the space left in line[]. When the prefix alone exceeds
the column budget max_len goes negative, and max_len + 1 then underflows
the size_t argument of snprintf(), writing past line[]. A wide terminal
(col larger than sizeof(line)) overflows it as well. The negative value
was also used to index line[] when appending the ellipsis, writing
before the intended position.

Clamp max_len to the space remaining in line[] and keep it non-negative,
and only write the ellipsis when there is room for it.

Signed-off-by: Andrey Kolesnik <akolesnik@astralinux.ru>
---
 monitor/packet.c | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/monitor/packet.c b/monitor/packet.c
index 0d3b23cc3..27f595aa5 100644
--- a/monitor/packet.c
+++ b/monitor/packet.c
@@ -593,6 +593,7 @@ static void print_packet(struct timeval *tv, struct ucred *cred, char ident,
 
 	if (text) {
 		int extra_len = extra ? strlen(extra) : 0;
+		int avail = (int)sizeof(line) - pos - 1;
 		int max_len = col - len - extra_len - ts_len - 3;
 
 		/* Check if there is enough space for the text and the label, if
@@ -603,13 +604,20 @@ static void print_packet(struct timeval *tv, struct ucred *cred, char ident,
 			max_len = col - len - ts_len - 3;
 		}
 
+		if (max_len > avail)
+			max_len = avail;
+		if (max_len < 0)
+			max_len = 0;
+
 		n = snprintf(line + pos, max_len + 1, "%s%s",
 						label ? ": " : "", text);
 		if (n > max_len) {
-			line[pos + max_len - 1] = '.';
-			line[pos + max_len - 2] = '.';
-			if (line[pos + max_len - 3] == ' ')
-				line[pos + max_len - 3] = '.';
+			if (max_len >= 3) {
+				line[pos + max_len - 1] = '.';
+				line[pos + max_len - 2] = '.';
+				if (line[pos + max_len - 3] == ' ')
+					line[pos + max_len - 3] = '.';
+			}
 
 			n = max_len;
 		}
-- 
2.47.3

