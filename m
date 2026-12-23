Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798065455;
	b=YJui52RQ7oXi2MrbIo4YuEioHMbpV/qgqJw3DoU3Dbv1tNViv2fhCwZmYVhBWv+rY7/D
	 46RKwhFP5zXvDbdXFgLmSlxeTAN95+iawtTRb/nGdgUAiYRqG8aTmuCZ6jIF67rORNWnr
	 PM6mO6MG4q7x+fxEMoTj8F43nv5jTe5FrOaJj3A5yL7t3VFkAlFHHg5nYRXrYPkTwtG4L
	 UbOwNCWxaei34YaJe50yQKisAAk1zDbi730CLOUZNSRIzOZ8lOmBVyD2QaeJxoQ0XLKLT
	 log18udO951tkctbYK2DjAPVutvAmspGSOrP9wQEXQEQZ4/VqDcOfvhqKenE+vUbChA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798065455;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=m3XtzHwr5zXsY4ckSATqU8FWe1WtaGRvxzalkKkxbsI=;
	b=ifbLgA8wiFlqN6y949vRhcx8jinbqHKFeGwsY7A3to9WCdYcXIY29lHoE+hmnhMYBNjG
	 Vx7/TDRmIIt76bIzzsinTcmzf53gqUtZth9YKWdtutIqBVgjRasO4nvsUXUfd9ewRRy7v
	 pP5XYDDw5t6U1BaIvH8xuLu03vsRcvUm0k7EwIVLI8PN5G+3pDOg10LpT9nIzEwsJ2mU8
	 ePbctOs7BggbJEeIA0nKEyO+Ljjzsp3yP9QT1tIcmS/L6rZVT+YQH6ngfeITk/QclhCdv
	 2bv/1qatwtbvCCTxLmA0nBgj5naGbw8Pe4LlhKlms/0aIN1SjBC2d0VZlgB53lc+D6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hectorzelaya.dev;
	spf=none smtp.mailfrom=hectorzelaya.dev;
	dkim=pass header.d=hectorzelaya.dev header.i=@hectorzelaya.dev header.a=rsa-sha256 header.s=google header.b=eLxZYB1p;
	arc=none smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AC65606A31A
	for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 22:37:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AC65606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hectorzelaya.dev
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=hectorzelaya.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hectorzelaya.dev header.i=@hectorzelaya.dev header.a=rsa-sha256 header.s=google header.b=eLxZYB1p
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b92245c36dso15592267b3.3
        for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 14:37:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hectorzelaya.dev; s=google; t=1798065454; x=1798670254; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m3XtzHwr5zXsY4ckSATqU8FWe1WtaGRvxzalkKkxbsI=;
        b=eLxZYB1pQvSu4rKKebNYxpyyEwR9hDmJ9dz/qoNqNfTGct5MCikHz5OfMn5uJHOrft
         /b4gxUehOZ1PRqgD0h7sWoJ409uq01N7RRushRujTGQiSf+jEpJ6nZCJzGQJuWedt2MZ
         fAi4w0yPEEJirsGJEHaeqUVvpYlXyNLOQ5sg0xOI0/I/Sw8t81S9gipOdikQ5UivhCGV
         rQZ3+eff81s1StrxMIr1zL6eQvj1NcrpLv0DmUOV39VrweTN3Mg0vgd8YmOQGzeU8eqp
         EQiVGN7weQoJ/pZaE1J4Fgb3+581tvzACBqavhHaj9QPErpC6+iWKEWIIuBEAZabZyp8
         7/vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798065454; x=1798670254;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=m3XtzHwr5zXsY4ckSATqU8FWe1WtaGRvxzalkKkxbsI=;
        b=ooYK8R8qLSjlJzDwLFS65fPYEf//YPzL23Vy+/nC5uT7LpMkiQZ7kbZbbrbqsWNIJS
         hrBTMACCqJWj1VnyIapo89+moXgImax0qx9s4ytwsdS+LbeA9Wrltksk+a5deqhcm/GY
         TUEpz4fxpba042AsPEvOo9T1b4sLP7rJv58i3eN8AeEkfx1Pb4MTegnh9FwBHpXhQpPB
         obhnvOQHxBFUH6CjNBftEtqFnXcAYuo0FgInBCjFbDyavJIWioryjGrr+3JTnlozKDNE
         9Qe3iO4UmT53TJWfE9oyAzp8c+Y/bX6FXQ2hENqK1l4JLy2KOYDGZirH4QdEWyIxa4vi
         99ow==
X-Gm-Message-State: AB4q+uGQO3JTvmqVQU3H57RssnnPBoQaZ9YAsJ+fubqwXojOkI06OHgl
	fGKtH0mYwUWnBUv6T8XMHHda7lGMbG4TJys7q3EqTB3Hkfpzy/tNmsUH/cyk7/vP8wlRH30uHeb
	axgWMx+zc
X-Gm-Gg: AZFdTZe060sMcYRqOvVulSSPLsf+RYDokDHQZgmF04f4rsgG9wPX96bAu1HqCv1aF6w
	4QRrLuV63kD/AddwQseOWUJwFVN8ZdOkhoQ8F5ZcondrS+dIX0Vl7ehIE+iAHTjzlytKcUW+J2l
	xTMY/UTkljBfI8plz8odHuHYCACJRDFiLeWtxbbgVxoJYYpr0TNF1RKMtjPOngOr2gGNQd+rfs9
	KwJ0hH7kQxMNsEcJl9JNXlIdGdq8GooF3JgvMS5bEk23st0oU1WxMzV59v8Nym9F9bERDwcRhfx
	wKeAjBTr5kXlrUwtDsQ7xA+p648czNKpe5JudXtv8wdaEC/SvH73zAuXzwdiz0lmIb/x9F3CAj6
	DEh5hirViSP11pZfsfwcd6R/1XqdpCDR1VhtlThPC1bA28cOsuzYvRUJpMminpQUrwYfDGp5gYh
	5Z0uzZhpQlG8YIBlK2uPXfHy4m2yb0028S9cCvbp6XuHZ+cnYBWa4E/5yGXMotFje9Ol9A1FCyK
	E3tSjWi+Vm71xK90V3Z0uZH/kqOriTCJ7So4xEL+ivhEnx6jQL3m7nC4KKh82B8xb3TPqdqYDBH
	hyNJJfk06gpRUJicH8GEiuX4elnpbt6J4SQg/jcXm6QdFRE2IwSjRA==
X-Received: by 2002:a05:690c:4483:b0:8b9:2229:f2ae with SMTP id 00721157ae682-8b92229f650mr18310897b3.23.1798065454103;
        Wed, 23 Dec 2026 14:37:34 -0800 (PST)
Received: from g14-laptop ([190.150.67.195])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2ef25dbsm68102037b3.34.2026.12.23.14.37.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:37:33 -0800 (PST)
From: Hector Zelaya <hector@hectorzelaya.dev>
To: linux-bluetooth@vger.kernel.org
Cc: Hector Zelaya <hector@hectorzelaya.dev>
Subject: [PATCH BlueZ 2/2] audio: Honor RoleSwitch in A2DP/AVRCP listeners
Date: Wed, 23 Dec 2026 16:36:48 -0600
Message-ID: <20261223223648.190146-3-hector@hectorzelaya.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261223223648.190146-1-hector@hectorzelaya.dev>
References: <20261223223648.190146-1-hector@hectorzelaya.dev>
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

Honor the RoleSwitch setting when registering the AVDTP and AVCTP
listening sockets instead of always requesting the Central role.

Assisted-by: Kiro:auto
---
 profiles/audio/a2dp.c  | 2 +-
 profiles/audio/avrcp.c | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/profiles/audio/a2dp.c b/profiles/audio/a2dp.c
index d4d100986..15387c8b1 100644
--- a/profiles/audio/a2dp.c
+++ b/profiles/audio/a2dp.c
@@ -2867,7 +2867,7 @@ static bool a2dp_server_listen(struct a2dp_server *server)
 				BT_IO_OPT_PSM, AVDTP_PSM,
 				BT_IO_OPT_MODE, mode,
 				BT_IO_OPT_SEC_LEVEL, BT_IO_SEC_MEDIUM,
-				BT_IO_OPT_CENTRAL, true,
+				BT_IO_OPT_CENTRAL, btd_opts.role_switch,
 				/* Set Input MTU to 0 for auto-tune attempt */
 				BT_IO_OPT_IMTU, 0,
 				BT_IO_OPT_INVALID);
diff --git a/profiles/audio/avrcp.c b/profiles/audio/avrcp.c
index 4ccd1f784..c324fca16 100644
--- a/profiles/audio/avrcp.c
+++ b/profiles/audio/avrcp.c
@@ -4685,7 +4685,7 @@ static struct avrcp_server *avrcp_server_register(struct btd_adapter *adapter)
 	struct avrcp_server *server;
 	bool browsing;
 
-	if (avctp_register(adapter, TRUE, &browsing) < 0)
+	if (avctp_register(adapter, btd_opts.role_switch, &browsing) < 0)
 		return NULL;
 
 	server = g_new0(struct avrcp_server, 1);
-- 
2.53.0

