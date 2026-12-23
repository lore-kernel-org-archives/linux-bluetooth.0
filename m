Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=37.230.196.243
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798019072;
	b=nqSI0YFyjp21/orFC9eHQmop5z+d02LFXbebWdMylKVD7yI+/XY1Sk3jst+FRFJoVmQM
	 xeI53xmgopGpG4Xwm+UrWG4akiM31Ez9wGqHXf1xFjnxQEqWnK+uZ7J4obHFiF5ALrUWO
	 /WTk1bT+hC4u+RyMMAKrr++eRmv13kXlqhx5KIBBkPjzolxqBtX2/pJnO3m4twF7YFODq
	 AmbKtfPbYI3CSicwYyKIbkDDeov6BVYfIr/CRsnxH9U6akPcpnWIsmF5NqLEkUdAfDtWJ
	 qPcvY1RB074Xu3TKJFMzCOLmG+CNqaIRyzBCfT8KGgM75zx4rUWYX6maZa+Z/o9+5jA==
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
	bh=zDBy2l0ScxFSeM3sPKG3W3h+Q0xf3ONfVj/pKew0nM4=;
	b=shMut3BbtjI9GG0ojvThUC4h/bds1hmUTzZaSTL2u4hEBiyk3QwsahZQSnFmUDgyXarN
	 NEH19kvZ6iCbhZFml3Wojf5R9f0peAop86FXpmAqGxEeln+lbWKu5074W93x7kTCyNoYf
	 eaNHRpRjp6owEh5xPWtfCzCeHv1RPOmyhD5lRp/SyY9YiTbOlYBH9l1c/stPNIE/8rsmp
	 uMd1CXWmurqkE8AUb8+aSEuxpSNtMbSVQpg3YApO1qSml57P/lFMEneqg4YoroVe2Co8p
	 pHFBhiaC2aY+PSpvT6m2K4NbEaw/K22ShnfaaeHjPZKP6f0ZGvY3Z35DPeLG8564iiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=astralinux.ru;
	spf=pass smtp.mailfrom=astralinux.ru;
	dkim=pass header.d=astralinux.ru header.i=@astralinux.ru header.a=rsa-sha256 header.s=mail header.b=IfYgQ7Bm;
	arc=none smtp.remote-ip=37.230.196.243
Received: from mail-gw01.astralinux.ru (mail-gw01.astralinux.ru [37.230.196.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF975606A334
	for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 09:44:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF975606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=astralinux.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=astralinux.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=astralinux.ru header.i=@astralinux.ru header.a=rsa-sha256 header.s=mail header.b=IfYgQ7Bm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=astralinux.ru;
	s=mail; t=1798019069;
	bh=VlBbDcrelGljNDA3rVwSlM8sV1aO3Ng0XDvdqIULByk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=IfYgQ7Bm6vVkPkFLusUuyXDmjrFq6U1HlM+sBHhjYfXwQfrN4CmDGXmf/hL3KRyzN
	 Ity5tlX1tdK2gtI5bCEnseAIbaaEsi8CBSzvL0zVHRqxPaw7MFGdRDxaFZQgJKF7VH
	 feYNy0o8w2IKa82A75XmHFL86FXkssWlqK0jx6fxJW00tptZtzaNkU13l5kM5zrd8h
	 kd9bbDasudfvdexpmhGZPLuW6yt4TpYM2HtEPhYXot7JlObk0ckYEOcHXaW5pH874t
	 xJ4xwbwonogATbh2jOkMUsMOsXI82cCc61EZ7+jZ2bBRNGZnZ+TNJakgO5MkOmGnt7
	 FWDXzQrN09khw==
Received: from gca-sc-a-srv-ksmg01.astralinux.ru (localhost [127.0.0.1])
	by mail-gw01.astralinux.ru (Postfix) with ESMTP id 0B1BC268E5
	for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 12:44:29 +0300 (MSK)
Received: from mail.astralinux.ru (unknown [10.205.207.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail-gw01.astralinux.ru (Postfix) with ESMTPS
	for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 12:44:28 +0300 (MSK)
Received: from 401ffc8846f1.devsec.astralinux.ru (unknown [10.203.69.54])
	by mail.astralinux.ru (Postfix) with ESMTPA id 4jvRsm2tnszK6d;
	Wed, 23 Dec 2026 12:44:28 +0300 (MSK)
From: Andrey Kolesnik <akolesnik@astralinux.ru>
To: linux-bluetooth@vger.kernel.org
Cc: Andrey Kolesnik <akolesnik@astralinux.ru>
Subject: [PATCH BlueZ 2/2] monitor: Bound untrusted USER_LOGGING fields in print path
Date: Wed, 23 Dec 2026 09:44:10 +0000
Message-Id: <20261223094410.321251-3-akolesnik@astralinux.ru>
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

The USER_LOGGING opcode is parsed straight out of the monitor socket.
ident_len was never validated against the packet size, so a large value
made the message length computation underflow and the payload pointer
run past the buffer. The ident and the message were then handed to
print_packet() as raw pointers and printed with %s, which reads until a
NUL; a producer that omits the terminator makes %s read past the
received data.

Reject packets shorter than the header or with ident_len beyond the
payload, and pass a NUL-terminated, length-bounded copy of the ident and
of the message to the printing path. The binary decode path keeps the
raw buffer so L2CAP frames are not truncated at an embedded NUL.

Signed-off-by: Andrey Kolesnik <akolesnik@astralinux.ru>
---
 monitor/packet.c | 24 ++++++++++++++++++++----
 1 file changed, 20 insertions(+), 4 deletions(-)

diff --git a/monitor/packet.c b/monitor/packet.c
index 27f595aa5..12a57c294 100644
--- a/monitor/packet.c
+++ b/monitor/packet.c
@@ -4476,7 +4476,7 @@ void packet_monitor(struct timeval *tv, struct ucred *cred,
 	const struct btsnoop_opcode_user_logging *ul;
 	char str[18], extra_str[24];
 	uint16_t manufacturer;
-	const char *ident;
+	char *ident;
 
 	if (index != HCI_DEV_NONE) {
 		index_current = index;
@@ -4578,12 +4578,22 @@ void packet_monitor(struct timeval *tv, struct ucred *cred,
 		packet_system_note(tv, cred, index, data, size);
 		break;
 	case BTSNOOP_OPCODE_USER_LOGGING:
+		if (size < sizeof(*ul))
+			break;
+
 		ul = data;
-		ident = ul->ident_len ? data + sizeof(*ul) : NULL;
+
+		if (ul->ident_len > size - sizeof(*ul))
+			break;
+
+		ident = ul->ident_len ?
+			strndup(data + sizeof(*ul), ul->ident_len) : NULL;
 
 		packet_user_logging(tv, cred, index, ul->priority, ident,
 					data + sizeof(*ul) + ul->ident_len,
-					size - (sizeof(*ul) + ul->ident_len));
+					size - sizeof(*ul) - ul->ident_len);
+
+		free(ident);
 		break;
 	case BTSNOOP_OPCODE_CTRL_OPEN:
 		control_disable_decoding();
@@ -14118,6 +14128,7 @@ void packet_user_logging(struct timeval *tv, struct ucred *cred,
 {
 	const char *label;
 	const char *color;
+	char *str;
 
 	if (priority > priority_level)
 		return;
@@ -14156,7 +14167,12 @@ void packet_user_logging(struct timeval *tv, struct ucred *cred,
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

