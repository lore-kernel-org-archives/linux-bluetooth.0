Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898757;
	b=gpwGvB8rXssBKzbUhr4T2uKDfpWIxuoh9zcITjMfoHdeVzCEtQBTYAT8ocNpHjfmCCsH
	 LxaObEVfgiHtqcRcB5XWdu7MMCgy+hOe5AeIonD0kUeHMPj6u3tlw181M9BTqIaUC1WQC
	 mqpqJHOpsV/oJQLEGDHtDTRQXWHfm10TdiK7AWyzwuWZw9/MF8gbbulqDMzTrZPuau5+E
	 khGjA6SMMU17kcqSEoWWG17iXubmSLgSTlX0h9aV/2Mei0yQu+GFX7gghZITW6axLN3Um
	 i3NjD/4sqpYWAKnoffXN1MMhteus5+wjZKq26jJbG8PRqQ1oxAkmLdFPMcrjnBkvi2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898757;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kmAhCPt5hVPx/14LVKcoTlz4NOP32MoZ2ItD5XSQrdw=;
	b=BuOa6Byx/zgBboXIeFKb6OL9OsnUkkumcMrwBHuSlVcCjf96RofBV5TGkTb1GsnLrUM1
	 7KWecSlI0epMNDMk6b9Iz4AJXj+WLKEYdidXeVu7EwzPwoe/sGluORtP653SlF8yuoe/Q
	 8S6WntssNLpVL4IJ2EV1jZwMiQfwaK5AJHOdSHWEGC6UKX8hFVqrlJwrYWakORAQDjjX/
	 JV9zAh3WWVNu87td1HFYsnTxMaab7HQISqzQKHgxqvBuShO9dvld6cNclelNkgbo2OxWT
	 qRSLs25nF8LLexNVL74M89L7mz3sVHI3AsstO3VyAzFb4XvU5Bl7RG+Lnhj62nrn9Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=streamunlimited.com;
	spf=pass smtp.mailfrom=streamunlimited.com;
	dkim=pass header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=piuRCSrM;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3337606A33A
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 10:32:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3337606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=piuRCSrM
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so1122465f8f.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 02:32:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=streamunlimited.com; s=google; t=1796898755; x=1797503555; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kmAhCPt5hVPx/14LVKcoTlz4NOP32MoZ2ItD5XSQrdw=;
        b=piuRCSrMI6ngUrdSgubH8YkAzv2sPJYw5oPDgXrGv+oMs9ziCbv/k7OJx/ZtFgn31I
         aGv8hk04KYcjMaXGAfAGZaUu40GWWvJtB7q/C6UyWw+XRtpURmTsESZJV77xyJMp0dKx
         SnZ3Pj/FrBjyJBngbbfMfVB6KQKgIv23QWFAQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796898755; x=1797503555;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kmAhCPt5hVPx/14LVKcoTlz4NOP32MoZ2ItD5XSQrdw=;
        b=SK6HBygoaPYX2Wg3lZ04wM5V2wXHcLEQke1tF1aVgrl5Sf4TyLmqyehpUKYv1v43Py
         NF7pxdx1uRQAtXuNl48zIHpZ/TQN3UkVKo+VYfE8E5r03peUD6SyjS6d2jVnXwaZBFQH
         Jy2mWIS+WTAzbwWiGhLTpJeSHOdD5zdmkiH2CbqJaAV97GbbcoSCSDU8Bmm8vdbIWAHx
         3j5v60BS5jON4IB3y6KwhIY5euXMNLEHRCXqzMcFod2FMq7tcadxCcTSJlEbZhrFyeu1
         PTFVi68pfv2+r8Zr/yc5+8Cwr/yYEzLr8iAX9bAuh6uwruiIQYH8Xpt4ta6NOP68cmR1
         gtsA==
X-Gm-Message-State: AB4q+uEwyJUwjHHBCSozpfN7yY6G+uo+bnW9jBzYFzdLWiyjvAZrr4o/
	GTWL0u1iskeooNq/L92QxHTUjXB8QLOYMKHLHOc1UaRSlT0qdl5KPHYfx/+Tuk6tScsUtIB3+8N
	wjjgqlYk=
X-Gm-Gg: AZFdTZchT5yGyYSnY198hptE4OVd7dbuCzWGymb3SlJbaii4BTw5RJj9hgVkftG8n76
	k5sfiV9CUmmj/5pfrYy95hxBOOuDU4wZRZpWrXcrCrwNpB2O4wISvd0jZ9O+K2X9xOUdFJd2dGa
	JpbQrv3qBMh12c36o44xWwRQlpunme/Xz/+D84mxZ0wgqEkZxhdled34CjrUlEJRcQf26QUf6sH
	M0AzFN7zyvtadU2vLRSvz/pBmYw0rnd4L+My5VEw8ntN7L9ORpnBLtpFrH1fQ2rIZSbxmpuIsL7
	ediVXKqH7MC7Xj8she78/EclXocbMVxjWxN7+hZcXfIRBbHPnmwb8QgD19ag3k4j5slhYSWudKU
	GwNVG4CkfAUPC8WcfFw+VDd47nq2qGLGAKOhVScC9vybJo6bzO5mQXDNUUXO1SgQ6NbCU3XXozT
	JnWBtDK4zL2aR08YTtd00yRkSNOepKTx3Jvv7YsxK53l17I+pnn3HldH7s28mW4G8HbWmXj/9ai
	O7xYFTysY4S3sNTD5b8iAFQKoFlP4XJBRCSyKNX1G2OMem64LcSKwdKqNRCS8V4kELOVVm2Wwoz
	rQhh9qwpz7jbIUCrd+mta2ozt8PjK9Ufn+sO0pV/2JXDz/JgCg==
X-Received: by 2002:a5d:6143:0:b0:4a9:5848:3640 with SMTP id ffacd0b85a97d-4e04b4a31b1mr7401033f8f.55.1796898755050;
        Thu, 10 Dec 2026 02:32:35 -0800 (PST)
Received: from SMI-ubuntu.sueba ([2a01:390:0:101:8996:de84:bbe9:eb7f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca6c2bsm12773723f8f.5.2026.12.10.02.32.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:32:34 -0800 (PST)
From: Simon Mikuda <simon.mikuda@streamunlimited.com>
To: linux-bluetooth@vger.kernel.org
Cc: Simon Mikuda <simon.mikuda@streamunlimited.com>
Subject: [PATCH BlueZ v5 04/10] avrcp: Fix byte order of TRACK_CHANGED identifier
Date: Thu, 10 Dec 2026 11:32:18 +0100
Message-ID: <20261210103224.491173-5-simon.mikuda@streamunlimited.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210103224.491173-1-simon.mikuda@streamunlimited.com>
References: <20261210103224.491173-1-simon.mikuda@streamunlimited.com>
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

The Identifier of TRACK_CHANGED, in the interim and the changed
response, was copied in host byte order. The identifiers sent so far, 0
and UINT64_MAX, read the same in either byte order, but any other one,
such as the UID of an item of a browsable player, is swapped on a
little endian host, and the controller then asks for an item that does
not exist.

To reproduce, with a target that reports the UID of the current track,
as "avrcp: Add browsing support in the target role" later in this
series does, change the track to the item of UID 2:

  btmon: EventID: 0x02 (EVENT_TRACK_CHANGED)
  btmon: Identifier: 0x 200000000000000 (144115188075855872)
  btmon: AVRCP: GetItemAttributes: len 0x000c
  btmon: UID: 0x0200000000000000 (144115188075855872)
  btmon: AVRCP: GetItemAttributes: len 0x0001
  btmon: Status: 0x09 (Does Not Exist)

Fixes: 9ab125a8ec20 ("AVRCP: Use track's UID in event notification")
Assisted-by: Claude:claude-opus-5-5
---
 profiles/audio/avrcp.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/profiles/audio/avrcp.c b/profiles/audio/avrcp.c
index bba5a9c1c..c76014788 100644
--- a/profiles/audio/avrcp.c
+++ b/profiles/audio/avrcp.c
@@ -804,7 +804,7 @@ void avrcp_player_event(struct avrcp_player *player, uint8_t id,
 		break;
 	case AVRCP_EVENT_TRACK_CHANGED:
 		size = 9;
-		memcpy(&pdu->params[1], data, sizeof(uint64_t));
+		put_be64(*(const uint64_t *) data, &pdu->params[1]);
 
 		break;
 	case AVRCP_EVENT_TRACK_REACHED_END:
@@ -1639,7 +1639,7 @@ static uint8_t avrcp_handle_register_notification(struct avrcp *session,
 	case AVRCP_EVENT_TRACK_CHANGED:
 		len = 9;
 		uid = player_get_uid(player);
-		memcpy(&pdu->params[1], &uid, sizeof(uint64_t));
+		put_be64(uid, &pdu->params[1]);
 
 		break;
 	case AVRCP_EVENT_TRACK_REACHED_END:
-- 
2.43.0

