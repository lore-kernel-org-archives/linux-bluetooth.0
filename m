Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798494361;
	b=eKngG26Gin2UBXcem7eGQuj6wqtYmHC4SLlC53urJkuhXi4qik5ZCZ3niUPnfxpxu3UI
	 OU3qUuG5yfhz9UYwHqrEUVDIANOkPmefu0FNzAPXc+wNZwLk9+CGzJIq+POOaKRvX3pFA
	 mRzKo13utAgXrmy9UIHJi2r1z7EpuuGDCEPmG/sOgeN1uw0VCE+UfMJUFdhwvgqeka581
	 MiF5hlawuZSs6pNIudjc0r3as80rs5JOQY8QxWl4a8gy5d9ijKtdZp8wNGdHkkMi9h73S
	 YPSunPzYbRMR4V3vGpOF+CTWggx0Sjf/b4K2sEMsTECrub06u5aNV+AOs6mJqTRHeCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798494361;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=A75pFRlWjR1fR3rezbYGCzc2sTjtrcAaLBhFlXGfAYQ=;
	b=mhZnd9oJhPt1PhJZy/qpLCc1+cWcbJ/ACKzLXdizi8WMxlqqqd7OQ9tsqDYfRyUWxuEk
	 jl1InkWTYfhiPMDWNBZ9jytVKfIlxNeAjJn6xpRmcN64zST155adzBw99Q02DO21+Uthz
	 uqQ6lj7+Xi950PVlZkSN8cmEauvGGx5U4uqRZLuWHjpTZrl0QOLQWUFS9Y9qswsRYhTyW
	 NkUo2GktMYKe7LS0c5fiV2/dAq7lstVnWY38dcrEsyjt9dsCJfalz98Kq+BiP79OLZuaN
	 j1l65wF8JKbEObhxjv+YwD8LBoeys3D9zkfbRLddasPSfpbc3ULpnZrh2A2jV5dJYtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EXmTqJ5M;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED46D606A31F
	for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 21:46:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED46D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EXmTqJ5M
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4f157907a7dso1517151f8f.2
        for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 13:46:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798494359; x=1799099159; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=A75pFRlWjR1fR3rezbYGCzc2sTjtrcAaLBhFlXGfAYQ=;
        b=EXmTqJ5Mpcg4EwFMIi76bTelfYRZweMBIoPoR+fNtfqS6GYGBEUVcZoKCBawLstj4J
         jHfy2hOmWsz/VTGkgfus7MmJPfyrz0xayVyYzPlPj5qulutTQEIj6m4n3gZc9QTnwOM6
         yEmwxvL4/p1cQuUbf28ZDCOSnRWl/vm4aJZWnzA+P0if8/qJ446PO0VxiKu6cmWTiUGE
         oMfuPXQg4+YwzLVKnBeintq/DaSm7QBxzgLjs/2kofGiE5oz956GUd9QUEUADuI9UHMX
         ovp0DoYt87bhNeeNM8csFEn7ptcteU0XOkFnMk4LVWg+wcNeDf2dCAq0a0UpGte595oc
         p9Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798494359; x=1799099159;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=A75pFRlWjR1fR3rezbYGCzc2sTjtrcAaLBhFlXGfAYQ=;
        b=JzceS5jh8oCmTSPkVre6+5bxkEVVMYohAkDlYgV8aUk4T6L59Z29HXlC2s/e4V4KVF
         ws08wUFAu6/gVU1pGZz3EWTNFtP2IEFoFXx7GBjwZUJMFXjNfafNUEkF5bwzjAQeBvwf
         Kq3jMWQMNjal8IS93zEUU60RiwkBs9yfqPuv/voHFAZaONBL4lKMJuQbR0Q4Y0pE3rl5
         WE+ipDK2ZCv0dsbOzH7c8PLD87KSbN8Uy0Sdb6MxqyhtEQLXgTp5KYNXwZc0BuZ3wo7B
         HVKSxmFy4Z2zXNOL7jpNTMZb6CPAGK/Xjtue99kwbX+mQmjr5/qwLhhK9mwXZw+lJ1uI
         29CQ==
X-Gm-Message-State: AB4q+uG8AeSmecPfdyVmyunR3dxSbW7cPFb8tjA1ZKwWUSo0b7Yietoj
	3GAhAfKFQ2Plqihx+y+DF9IM9Y59gMWkXsWGgGwEIwpH3ADohZK5WBI5mSLOOcYa
X-Gm-Gg: AZFdTZdW+1Wjuv292SFJr/2MSZ8m2FjJQmPTXzd1VwAwNMZFL2+2jLiek51nWDJMzFw
	stcDYlH7/fMJOF57m3JalBX5qeKBCogZvWa3dp0HA2ve/5vDywR1E1dQ2U6PqfFKJyCuNoOXODN
	mabA7F44FA1g5YXIlyGUhC0wBZ1CPwJvDXYjly3/1I8eF0yt5d+nS/OUbzAO+gcw/O7OjzBXEvB
	tWl8jUaWG49MaGggWkfD0tQGdkJNEKseKjJ0JAtH0KU4XSGGagutWZdnFrqjOHya4PluQjDe7TU
	ckFLpzeb9pxBfQf1zWoZ5LQnt2JNq3VtMcM8P8SJ7m1bCcqbSaNDba/c4CEmPEgrCnjMK/KllHa
	yVyprpgfl/KsRqXqTmUoOkw06j/yrRkwqM2gUV3b5e1HPaGQ1gWLLetnxUlLVT+ydrRCOYbAXLp
	BoUQe9FVbFEvoXoHz8tAVailixQMrwm+xb9KZep2lvjcY4YgZI5Regz3/M2eZMnTje0kqUBiTpW
	m4/QeY9ON/aWLZ8qEIvVXn1vP3N9YGejJjm2d5rtLHjECALAd/+tfJEyzK9J9D5678lSUijRwXm
	QHelUxnN8isnrKW2VkSR7v9A6F9FqX5c4cb2xv+twfGavwVlgNBL9SQpVbePP3pLWm6j5/tSKzy
	S1u6oRu5t7in3VefCLYTJ5hhHG5nVzg8IJhgecrG8AFKQaogT5L5lUMkgrteq3N94Ct8Yfb8bkR
	HIbN+JIPLp04ixGw==
X-Received: by 2002:a05:6000:4805:b0:4f1:348f:358b with SMTP id ffacd0b85a97d-4f1348f380dmr32835530f8f.29.1798494359204;
        Mon, 28 Dec 2026 13:45:59 -0800 (PST)
Received: from idlab266 (2a02-1812-171b-8500-e454-1d2a-c7c0-9fc7.ip6.access.telenet.be. [2a02:1812:171b:8500:e454:1d2a:c7c0:9fc7])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm35238498f8f.29.2026.12.28.13.45.58
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:45:58 -0800 (PST)
From: Merlijn Sebrechts <merlijn.sebrechts@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ] policy: Fix A2DP staying down when HFP reconnects
Date: Mon, 28 Dec 2026 22:45:39 +0100
Message-ID: <20261228214539.59617-1-merlijn.sebrechts@gmail.com>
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

Fixes: 477ecca12752 ("policy: Add logic to connect a Sink")
Assisted-by: Claude:claude-opus-5-6
---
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

