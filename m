Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798553100;
	b=F3fqjmnbFcJi3N1H15gpjcrUI4qO3n+xbm00SecX6YxAzo+LXkr7snBGX5X/Ot+s8Tdg
	 jpjrByiPxWqYRtdeKEi27WcWfJ8InsFF6oUZqN4xiH/Fhzgr9xBNTT7rRvZr/09MjSWSE
	 bp1+Uq7KXpiXl/d9LGyQvxKBIpcIRVRvI61qKnKFDEvHDtETvMmNooFTWL/MuAcW8OdyR
	 wltgmPbyMtKwdIydfOS3Lq+TbAhUx6FgjnzYOZBMacX+wwW1n4BW/YEJcDW1nLJuDJN4T
	 U0QQlYbk7/h8CVZ1uNCuzxwb8uASra9nvADkd6yr9IY94l4Kww6n4wgCFIfWtQX8lGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798553100;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=GWWlFzSI2TF9I7JV8pK+i5eWPsF9oeYzgQ+tgGazDYw=;
	b=uAysKAi08ms06QZISFA8Cf3kqH8SD6Sn6vtMUIWHphctmoJw/NUx4yJdEsr27qCa3JgU
	 yGNOX9oKQ+ZiR2GyXkzaGIPCoCFbAbMqSYqNcgQZyox+2Glm0OM00fiy17M+/uXJ3Hpd/
	 bynMcVMk62T7WLmEXBEWJI0gMQc+8ObLXlFqRrbChT+dvELlQC/zx9i9b6W/+zAKpevc0
	 IcJjKxKe/ci2pDQp6UQpydy0okwXwMW3/kS+v1Dt7PTHqVSQwUBAJwpPyTVGebHtjWbxg
	 5VA0e1Zq19QESXUGu4k9/eXCRN1XwVmy9VdF0J6v2+chnOQ62oxWF2u6gZKVJPRzQIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kS76EVSf;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3001606A682
	for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 14:04:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3001606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kS76EVSf
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ef78b685b8so4970867f8f.3
        for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 06:04:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798553098; x=1799157898; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GWWlFzSI2TF9I7JV8pK+i5eWPsF9oeYzgQ+tgGazDYw=;
        b=kS76EVSfCDQVFzYH61npiHndwkMWdUB7GwFI5v/pN3vg9s5k9i1iKJ/pfyMXmVoAKr
         /PZCuwNs5RIN3sq34ootwXYvFtvuhKqf7wEHUTigxMRlPKex18QH0s0L91Jb1wwMfXSA
         Pe6GkREBi1W1RMAPnnv4bnVQ6muWPhP4ZijD+RbeHvoeUlIg8bWOEcd+1ZiZnaheKtB/
         YT6vWIY1UhhIIAvrUoFCCkgcu/UVlN2uCIXBJHwUSV6zWig8EKSlevTvXQKhnDnzjUX8
         tU4m51SOYTbxbfy1e+DBJdRjvKfDIWRQolJacd4If/Vy52qwHPxDHYgBAaJ1f7Y8pHMH
         KFwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798553098; x=1799157898;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GWWlFzSI2TF9I7JV8pK+i5eWPsF9oeYzgQ+tgGazDYw=;
        b=DirWKZstwerRtq9wopHUYhI2Zf0GTG9+mKE5DHWhpsNAjYUHcueg41NC1S+3FMUkVk
         mkbYRUenRpR/BmRDkyFUUrdtO56nGC3S6LGwvK2KQMa2p4xi0QoKMG2WqD5EjWjnjypr
         zWuh32qaw/87m+3vm5u7MiYdycZ+kDarCI78Upr3N+6q3vfIlvvgluZapLZaY2k0LB7F
         XnDGAE41BQH9bIAfHmq5WkjMkgZEeIv+04ZSAjF8Rjrvlp2ftFH7mpSfizsdTk+dqtkU
         IOswu0fx7PoykMN4qrgvoAyA2PmauNeZZ6tgI+JKjnvsgWSRt/TXRABQHOQuV8EluvaJ
         H2cw==
X-Gm-Message-State: AB4q+uHVgqfdteW3eiFY5o1CHG0ugIGAuwpVvDJRHNpGRq/KG68hgSnK
	qn3gZp2UFD3I0r1OjtqUlnQFJFRpblUXiJcDA7T+xFfGUoqvrXD1mHqT+2U38kV9
X-Gm-Gg: AZFdTZecezTb6vJdtl53ZrDmTWDa+AP7fY6k/BE2mcIyFgjFaAYMwCL04CPnywoOxOJ
	4aWS3G5YLUD2D3/YWodXEBG+kPyMIwv2+M/M53GTbMNfUMocTg6O4eIw0c/WALfL25uhGRkCN4V
	P4xJm5gi1TcHHDXT3IYBg1egdsuykiunJm70vV2/jbo7m46ZPBRKfFKBOIUtjVSdm0FYcvCdJen
	KZq3F6twE0+9db8dxuLkucxIw8qNFstASvcDEd3lyiCm8dYGYhHERAkBExUk4Bhg9qd5PbmAKav
	N9xylTTcG4oy2gFvDN5AiJuQfwv7dfuoL9bFWF3GhBsx/HdyqCxD/ulV3+uM/nr6i0xO+5tyRUJ
	F/7aM5FoIZTTTQ1k1ciNY+JgwbvMPjc0NtQ5eNk7BoLNG5fy3bk3GQe7FOhLRMNZ8EY1boU1KJN
	7aesAaXEGhlwuZ7ZHFpgmMRAIEsNjhbtlpkia4ZEQwdOqPxWZuUmpshSH8mbOUXjtho5ziobL/Y
	aHrPjR3/tIPV7DuoDG4auUmU/YdKAaLAHB25wYiaRD5Hp0RqRKnGhmgS1LZc6JlWNVos96hrj8C
	bmHjWthFMcDUXQdFeb0IFdnZm9w9tgtEwXkNzQV7RQHHsWkH8dniPskSr7an41aR4cZ/3q+iy5+
	vKcnDD99mdNnEG8ztMIsoVLiCKdF70eoqdiqYjLexXP+3CE13ggMdSduAOfELwTTLU50XXD3aLP
	rCVdT5roZ/HgRMAQ==
X-Received: by 2002:a05:6000:24c2:b0:4f1:5806:86b7 with SMTP id ffacd0b85a97d-4f15806874cmr22322679f8f.35.1798553098146;
        Tue, 29 Dec 2026 06:04:58 -0800 (PST)
Received: from idlab266 (2a02-1812-171b-8500-ff17-cbd3-4af3-38f7.ip6.access.telenet.be. [2a02:1812:171b:8500:ff17:cbd3:4af3:38f7])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ea99db3sm42412936f8f.45.2026.12.29.06.04.57
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:04:57 -0800 (PST)
From: Merlijn Sebrechts <merlijn.sebrechts@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2] policy: Fix A2DP staying down when HFP reconnects
Date: Tue, 29 Dec 2026 15:04:53 +0100
Message-ID: <20261229140453.15657-1-merlijn.sebrechts@gmail.com>
X-Mailer: git-send-email 2.53.0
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

When the media endpoints move to another client, e.g. at login from the
GDM greeter to the user session, HFP reconnects while the sink is still
connected, waiting for the idle AVDTP session to time out. Connecting
the sink then does nothing, and it is not tried again after the timeout,
so the headset is left with HFP only.

Set the sink timer in that case to connect the sink after the timeout.

Fixes: 477ecca127c5 ("policy: Add logic to connect a Sink")
Assisted-by: Claude:claude-opus-5-6
---
v2: Fix the commit ID in the Fixes tag, no code changes.

To reproduce, connect a headset that supports A2DP and HFP and run
"systemctl --user restart wireplumber". The same happens when the headset
connects at the GDM greeter and the user then logs in.

Tested with a Bose QuietComfort Ultra, PipeWire 1.6.2 and WirePlumber
0.5.13. A2DP came back after a WirePlumber restart in:
- master (fc302ab): 0 of 3 tries, with this patch 3 of 3
- 5.85 (Ubuntu): 0 of 3 tries, with this patch 3 of 3

GDM login, tried once each on 5.85: HFP only without the patch, A2DP
back with it. make check passes. There is no automated test for this.

 plugins/policy.c | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/plugins/policy.c b/plugins/policy.c
index c0004e743..c5324171c 100644
--- a/plugins/policy.c
+++ b/plugins/policy.c
@@ -466,9 +466,19 @@ static void hs_cb(struct btd_service *service, btd_service_state_t old_state,
 		/* Check if service initiate the connection then proceed
 		 * immediately otherwise set timer
 		 */
-		if (btd_service_is_initiator(service))
-			policy_connect(data, sink);
-		else if (btd_service_get_state(sink) !=
+		if (btd_service_is_initiator(service)) {
+			/*
+			 * If the last stream has just been released, e.g.
+			 * since the endpoints are moving to another client,
+			 * the sink remains connected until the AVDTP session
+			 * times out. Check again once that has happened.
+			 */
+			if (btd_service_get_state(sink) ==
+						BTD_SERVICE_STATE_CONNECTED)
+				policy_set_sink_timer(data);
+			else
+				policy_connect(data, sink);
+		} else if (btd_service_get_state(sink) !=
 						BTD_SERVICE_STATE_CONNECTED)
 			policy_set_sink_timer(data);
 		break;
-- 
2.53.0

