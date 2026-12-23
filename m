Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=37.230.196.243
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798019072;
	b=Q7FwnA7Yp3jsnzxavR01ps3QQscO3p6Ez1tBzDKGQtzfTrpn1Y/hwZ3rnbTBzeVAOOr7
	 w78M1nc3Ggs+GPwYsIdTsek8zaXxiH2MUgr3WKIe23xoLKOO4grMGudJ14htha+T7NWwo
	 HkdBLCLC0V0B0HC23dsXMhb0U9Ne01dtmA2hFOrOnSf58+JSHc7B86l2hRI5inZf6HX0u
	 05L5xJnqnTmPTER9Rg61aedAFvahLntt3eWLek9UmycQyBMbDNRGLcGBdLPVqswbZXkqP
	 3OLCtiSAS6Ep7PgWm9Lkz0X3oNc0VhogMpiLE6uUQ3Dk+q1eWJnGuNJ01PtHogGgsfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798019072;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-KSMG-AntiPhishing:X-KSMG-AntiSpam-Auth:
	 X-KSMG-AntiSpam-Envelope-From:X-KSMG-AntiSpam-Info:
	 X-KSMG-AntiSpam-Interceptor-Info:X-KSMG-AntiSpam-Lua-Profiles:
	 X-KSMG-AntiSpam-Method:X-KSMG-AntiSpam-Rate:X-KSMG-AntiSpam-Status:
	 X-KSMG-AntiSpam-Version:X-KSMG-AntiVirus:X-KSMG-AntiVirus-Status:
	 X-KSMG-LinksScanning:X-KSMG-Message-Action:X-KSMG-Rule-ID;
	bh=qfC/wUgent9bylP6IHczwAJUztlmKB6MHIk3aAAtrIk=;
	b=soWgAa+WTJaM5mQVKR3kdK6qEd0gpnL3Nq3dWKm3jnjkVhWNDNF2+nWnTyOmFOcGawHY
	 4QLbMOHdvZ9y24TlJ3Nd2zKbufUQtPL30jdSd4AT9KhGzcQHVjKRaKNHY2/waRBmJsN7o
	 UXCEFhvmoKZTmdCmJWDcdk6OpDn26DN2ZF27glg+rvXk1jp6OcvOmJht1Q6NynnR/3uUe
	 aQCzMaFNxFvTAiPjSdpw2cyXFP9fhME+Pgq985cHR9M5qvSKfDTNf8l4J+GWavWoPnB4k
	 9moVHQXu9/IXpRZf/z+HhXIUYKxivVUbHKw9tvHFFIBVxOmIYGZ22996H+jfNWj2Qpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=astralinux.ru;
	spf=pass smtp.mailfrom=astralinux.ru;
	dkim=pass header.d=astralinux.ru header.i=@astralinux.ru header.a=rsa-sha256 header.s=mail header.b=d1wgEVwP;
	arc=none smtp.remote-ip=37.230.196.243
Received: from mail-gw01.astralinux.ru (mail-gw01.astralinux.ru [37.230.196.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89009606A31A
	for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 09:44:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89009606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=astralinux.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=astralinux.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=astralinux.ru header.i=@astralinux.ru header.a=rsa-sha256 header.s=mail header.b=d1wgEVwP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=astralinux.ru;
	s=mail; t=1798019061;
	bh=pe3Ctd2cz+K8hcvoo+WDjOMQNClL48a4flezfh4YVTY=;
	h=From:To:Cc:Subject:Date:From;
	b=d1wgEVwPJnCfQ6XBpHzVPdR6tNGaNO6bfoaML4bXKeQQQsucLZgOfzudEjaHo4Y4e
	 kPiF68ZNYTZcGOZj4wX4+1Du4kJzvg/qK15QAwFJiXtBjh1xNCzUjJzvEm7fG2ZsTK
	 C3bY4E0QuylybzSAqHdf2kludMtHVgpeeweDURTkDvxfMkndjj4fk8SfDXXh7u5PF7
	 Frn4fLZ4Yv21q7sR1PHMzBtTFYcyw0nBNSL/nLPXmFIN8kFlur/7uDlp/Crn14JNff
	 bKHRVIUEa47gm3ptL4WyrWkFQTkGHzgQzRHe/FL2zPEfqZgZOL3d0m3SlHJPAXLXr/
	 IlHNLV49uAlCA==
Received: from gca-sc-a-srv-ksmg01.astralinux.ru (localhost [127.0.0.1])
	by mail-gw01.astralinux.ru (Postfix) with ESMTP id D9B7A26A58
	for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 12:44:21 +0300 (MSK)
Received: from mail.astralinux.ru (unknown [10.205.207.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail-gw01.astralinux.ru (Postfix) with ESMTPS
	for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 12:44:20 +0300 (MSK)
Received: from 401ffc8846f1.devsec.astralinux.ru (unknown [10.203.69.54])
	by mail.astralinux.ru (Postfix) with ESMTPA id 4jvRsc2SJ1zK6Y;
	Wed, 23 Dec 2026 12:44:20 +0300 (MSK)
From: Andrey Kolesnik <akolesnik@astralinux.ru>
To: linux-bluetooth@vger.kernel.org
Cc: Andrey Kolesnik <akolesnik@astralinux.ru>
Subject: [PATCH BlueZ 0/2] monitor: Harden print_packet against untrusted input
Date: Wed, 23 Dec 2026 09:44:08 +0000
Message-Id: <20261223094410.321251-1-akolesnik@astralinux.ru>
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

print_packet() in the monitor is fed data taken straight from the
monitor socket, and two paths there are not defensive about it.

The first patch bounds max_len, which is derived from the terminal width
and was never clamped to the space left in line[]. It can go negative or
exceed the buffer, which underflows the size_t argument of snprintf() and
indexes line[] out of range when appending the ellipsis; this aborts
under _FORTIFY_SOURCE and is an out-of-bounds write otherwise.

The second patch validates the USER_LOGGING header length and passes
NUL-terminated, length-bounded copies of the ident and the message to the
printing path, so an unterminated or overlong field can no longer make
%s read past the received data. The binary decode path keeps the raw
buffer so L2CAP frames are not truncated at an embedded NUL.

Andrey Kolesnik (2):
  monitor: Clamp max_len in print_packet
  monitor: Bound untrusted USER_LOGGING fields in print path

 monitor/packet.c | 40 ++++++++++++++++++++++++++++++++--------
 1 file changed, 32 insertions(+), 8 deletions(-)

-- 
2.47.3

