Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=37.230.196.243
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798100507;
	b=GkyWWwhSsWYOxsnBSwODXb6KtqWIGPW8ZjEzROgULhBm4Kb4iAcFLkxarx96zNMTkMR6
	 /Bfc3SlecSm5vOSeMMfPSmkSCNCXfAYPLRTdnNCVdNbZx4oGRyRnKReosEegSAilKwrR7
	 CEL+V7pez+T41Zn+T5tJO362oH/fstBeD8daUzBHI7l7BW8j3V+eZ/XsndppoNFK5H9qR
	 Wl7FWNUSzt2RrQdHcWK6t329jy9BPqO2urCY6Shp0mi0rO1WAHE+0Ad4tYKtgsmga1Rqq
	 a/v0gTmF2Nkr/+wyXfVbWUw9iVzAVmkBOKPtxZ48h9EX10ZX5ajpVbOYhvxvwUL0n1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798100507;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-KSMG-AntiPhishing:X-KSMG-AntiSpam-Auth:
	 X-KSMG-AntiSpam-Envelope-From:X-KSMG-AntiSpam-Info:
	 X-KSMG-AntiSpam-Interceptor-Info:X-KSMG-AntiSpam-Lua-Profiles:
	 X-KSMG-AntiSpam-Method:X-KSMG-AntiSpam-Rate:X-KSMG-AntiSpam-Status:
	 X-KSMG-AntiSpam-Version:X-KSMG-AntiVirus:X-KSMG-AntiVirus-Status:
	 X-KSMG-LinksScanning:X-KSMG-Message-Action:X-KSMG-Rule-ID;
	bh=sBQFH6k6Sd3KdCtKa7E0lBA2+joW/sy3effQBPGTqKQ=;
	b=TlanIEvpVJPGVVEq/bE4rhqL+jWZGjjMO2xkCQABjQXlEGJwXKrZwGMCHPnseD5/jl6V
	 xpGx+QYgLRMdUV1qdjNnUJftIGrCyvv+3f8fWkZ/57Hou9tIScByRWDAezINnoEQf6b1o
	 OUxXuu0phROjTjHd1C8nu0ASi4HVzyEZVtgAOaDhL3HTIdiiv2mDHZhc89CQ+2FoyC79Z
	 rxk23o8LBia2a4K2w+3EUXUQEeat9pKWcxk5aVYVjroR7i+u7tHPWrD7cjqNM6tvW9u07
	 ZaD9BLEPKPdf8yDuK2PNN7nAQr+eR81rs8Xh5/MqlLp5x6rLBmbvrhMApshNaXJSgRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=astralinux.ru;
	spf=pass smtp.mailfrom=astralinux.ru;
	dkim=pass header.d=astralinux.ru header.i=@astralinux.ru header.a=rsa-sha256 header.s=mail header.b=TnoGbbnr;
	arc=none smtp.remote-ip=37.230.196.243
Received: from mail-gw01.astralinux.ru (mail-gw01.astralinux.ru [37.230.196.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D8B7606A31A
	for <linux-bluetooth@vger.kernel.org>; Thu, 24 Dec 2026 08:21:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D8B7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=astralinux.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=astralinux.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=astralinux.ru header.i=@astralinux.ru header.a=rsa-sha256 header.s=mail header.b=TnoGbbnr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=astralinux.ru;
	s=mail; t=1798099987;
	bh=6LTlCZEToVDnmLm6Q9k6YlgcBhW3iRgbwdpY6z6ZtCM=;
	h=From:To:Cc:Subject:Date:From;
	b=TnoGbbnrHuaWJdT50VPD00CoqH0rlCFhb9lRKUTq+n1iIYqcFu3carq6Yd1t3KhQD
	 9vzAMjVck0TrICVhgNg89dcjEPD/X+YZ/5xxDUx10krJ6xIAifMnZTPYFOZVHPXVvm
	 gEhOCwCCCKV1lDuO9L1dL9Pgps2E/4HHBpQraB9fssndBiLKVp0nLONO2hD61plzAv
	 BfHyRRsyShFURomrnnSX7NJrNCr1WJZ+lSovmjWNu41XDeWvBpFRdghex4GD3g7SLa
	 lGYjfQMq8GSq8nshv9E8BzVKijXwp7k0De3A5IqcEd+S5oHi9l0qVfsFhekR958SpZ
	 FahFzGg5DwSUg==
Received: from gca-sc-a-srv-ksmg01.astralinux.ru (localhost [127.0.0.1])
	by mail-gw01.astralinux.ru (Postfix) with ESMTP id CFC4427BF7
	for <linux-bluetooth@vger.kernel.org>; Thu, 24 Dec 2026 11:13:07 +0300 (MSK)
Received: from mail.astralinux.ru (unknown [10.205.207.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail-gw01.astralinux.ru (Postfix) with ESMTPS
	for <linux-bluetooth@vger.kernel.org>; Thu, 24 Dec 2026 11:13:02 +0300 (MSK)
Received: from 401ffc8846f1.devsec.astralinux.ru (unknown [10.203.69.54])
	by mail.astralinux.ru (Postfix) with ESMTPA id 4jw1np0zcJzSxj;
	Thu, 24 Dec 2026 11:13:02 +0300 (MSK)
From: Andrey Kolesnik <akolesnik@astralinux.ru>
To: linux-bluetooth@vger.kernel.org
Cc: Andrey Kolesnik <akolesnik@astralinux.ru>
Subject: [PATCH BlueZ] monitor: Bound untrusted USER_LOGGING fields in print path
Date: Thu, 24 Dec 2026 08:12:56 +0000
Message-Id: <20261224081256.345617-1-akolesnik@astralinux.ru>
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
X-KSMG-AntiSpam-Info: LuaCore: 139 0.3.139 774ac3deb691ec43dc651ed21a61d7679e3f8555, {Tracking_internal2}, {Tracking_from_domain_doesnt_match_to}, astralinux.ru:7.1.1;mail.astralinux.ru:7.1.1;d41d8cd98f00b204e9800998ecf8427e.com:7.1.1;127.0.0.199:7.1.2, {Tracking_test_seen_ips_negative}, {Tracking_test_seen_urls_domains_negative}, FromAlignment: s
X-KSMG-AntiSpam-Interceptor-Info: scan successful
X-KSMG-AntiSpam-Lua-Profiles: 208750 [Dec 24 2026]
X-KSMG-AntiSpam-Method: none
X-KSMG-AntiSpam-Rate: 0
X-KSMG-AntiSpam-Status: not_detected
X-KSMG-AntiSpam-Version: 6.1.1.29
X-KSMG-AntiVirus: Kaspersky Secure Mail Gateway, version 2.1.0.7854, bases: 2026/12/24 04:31:00 #29043836
X-KSMG-AntiVirus-Status: NotDetected, skipped
X-KSMG-LinksScanning: NotDetected
X-KSMG-Message-Action: skipped
X-KSMG-Rule-ID: 1

The BTSNOOP_OPCODE_USER_LOGGING handler trusts the ident_len field of
the frame without validating it against the data actually received:

	ul = data;
	ident = ul->ident_len ? data + sizeof(*ul) : NULL;
	packet_user_logging(..., ident,
				data + sizeof(*ul) + ul->ident_len,
				size - (sizeof(*ul) + ul->ident_len));

ul is dereferenced before confirming size covers the header, and
ident_len is never bounded by the remaining length. A short or crafted
frame therefore makes ident point past the payload and makes the message
length (size - (sizeof(*ul) + ident_len)) underflow. ident is then used
as a plain C string even though nothing guarantees it is NUL-terminated,
and the message is printed with "%s" the same way, reading past the end
of the frame.

Reject frames that do not carry the full header or whose ident_len
exceeds the payload, copy ident with strndup() so it is bounded and
NUL-terminated, and likewise copy the message before printing it, as
packet_system_note() already does. The binary l2cap path keeps using the
raw data so decoding is unaffected.

Signed-off-by: Andrey Kolesnik <akolesnik@astralinux.ru>
---
 monitor/packet.c | 22 +++++++++++++++++++---
 1 file changed, 19 insertions(+), 3 deletions(-)

diff --git a/monitor/packet.c b/monitor/packet.c
index badf6b6f1..98727b8f3 100644
--- a/monitor/packet.c
+++ b/monitor/packet.c
@@ -4808,7 +4808,7 @@ void packet_monitor(struct timeval *tv, struct ucred *cred,
 	const struct btsnoop_opcode_user_logging *ul;
 	char str[18], extra_str[24];
 	uint16_t manufacturer;
-	const char *ident;
+	char *ident;
 
 	if (index != HCI_DEV_NONE) {
 		index_current = index;
@@ -4916,12 +4916,22 @@ void packet_monitor(struct timeval *tv, struct ucred *cred,
 		packet_system_note(tv, cred, index, data, size);
 		break;
 	case BTSNOOP_OPCODE_USER_LOGGING:
+		if (size < sizeof(*ul))
+			break;
+
 		ul = data;
-		ident = ul->ident_len ? data + sizeof(*ul) : NULL;
+		if (ul->ident_len > size - sizeof(*ul))
+			break;
+
+		if (ul->ident_len)
+			ident = strndup(data + sizeof(*ul), ul->ident_len);
+		else
+			ident = NULL;
 
 		packet_user_logging(tv, cred, index, ul->priority, ident,
 					data + sizeof(*ul) + ul->ident_len,
 					size - (sizeof(*ul) + ul->ident_len));
+		free(ident);
 		break;
 	case BTSNOOP_OPCODE_CTRL_OPEN:
 		control_disable_decoding();
@@ -15622,6 +15632,7 @@ void packet_user_logging(struct timeval *tv, struct ucred *cred,
 {
 	const char *label;
 	const char *color;
+	char *str;
 
 	if (priority > priority_level)
 		return;
@@ -15660,7 +15671,12 @@ void packet_user_logging(struct timeval *tv, struct ucred *cred,
 		return;
 	}
 
-	print_packet(tv, cred, '=', index, NULL, color, label, data, NULL);
+	str = strndup(data, size);
+	if (str) {
+		print_packet(tv, cred, '=', index, NULL, color, label, str,
+			     NULL);
+		free(str);
+	}
 }
 
 void packet_hci_command(struct timeval *tv, struct ucred *cred, uint16_t index,
-- 
2.47.3

