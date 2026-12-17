Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528134;
	b=gecLQdYLPw7kofMJ7oTA/vYllupt9Vrr6+TYjrMuJKw2OwdCJgUhlj5xVnSfCzsc6I+P
	 Sh1jCOCBGePXPJUyx7Ie0SG6vx7jwjSRqIrSDBPabQmxRmZMn3c29DUGkxWeB13q4/AiE
	 bvq8/ZI+nQ2mF+9D+wvl35CLB5sK9BV1h0mPSAy5LNYdXEnlmkZ0PDA3recrFh9iqRCUo
	 pR+Joh/tL7eqkcckUzuKjm646GXu1an7iT0QaUIrG9iIM18mt4jfRrVZfvNd91tBVRZep
	 omVUw0IzCh6HI7Fefhy9iETIeyK150UwNXYdyGMTxy+a37w2M0NcRpdbcGc8n05ZV3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528134;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=8UZ+ddn1TyWBwXcUU/HBpdlDQ11flqd9tMZjujhqjJQ=;
	b=40YIFtOOMFbR3ksVRGDYwQJhzbYNfT6tLvRpisdTW0iX17jIv1qsKCJQv3lhutSswHJO
	 9/zKBBsW6L6Z+RQHj+lyqKlc4M8wqEEO9C6kGqitFHF8Yll3ijxu7oGe/yYX8rHz8OuCg
	 iOOukoWq3tBJf1g20aeOLUCcxnHOz7TKhXorRcWzo7BJcbo89tHZPovEySXrDlzQQBwyh
	 VX8lwxN5qxbyUP1HqKLhbxRXaPP0q8HLt08nhrf46qe10TG4RDhLkmkxH8QjxcnjLCC9s
	 ZhEfD/ORO/+IZMjojZbWrNLrAe3mtz2KTwhmGTLnpX97l6MlZJKT1DPobro1kA1LKgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xHGRLuJl;
	arc=none smtp.remote-ip=209.85.222.43
Received: from mail-ua1-f43.google.com (mail-ua1-f43.google.com [209.85.222.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A9B3606A337
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 17:22:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A9B3606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xHGRLuJl
Received: by mail-ua1-f43.google.com with SMTP id a1e0cc1a2514c-9a1887b50b3so275700241.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 09:22:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797528129; x=1798132929; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8UZ+ddn1TyWBwXcUU/HBpdlDQ11flqd9tMZjujhqjJQ=;
        b=xHGRLuJl+8MZz9kNUj61W0Sj+VmB5g8Bv1x0SP+ow9200B/0ekEW39/vbZZ7Ta9pjO
         KmbcCExSOr1sM3RJTpxTMVIKJIzyCEx9gSKdTWEvEPj3Lh/FYNz1jxSlV9kuOge8x4xO
         pbIxVOCi7y3nF+JM5C54IOt9/vGxqcf4/xOV4eArsj9fWKK6jW6OhXNUvMHjNG4W9Pku
         3n4+7vDVhID3MbvDb5yObrvij7ro7GK6NELbJTbDZbHAuudZcV/ao0MloBRZhBm/jGyD
         pqPEdK+DFQGuXQrnrwvztOq1M8SsGSS5XAGjwSGPnA6VbeERszjCI00s+r+8qCY5R0jM
         q0zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528129; x=1798132929;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8UZ+ddn1TyWBwXcUU/HBpdlDQ11flqd9tMZjujhqjJQ=;
        b=hIy3tZ5EQihrQ24uva4/bhPT/oYvYy5+71veEwrM020ssJQB2c/cE5wXHIKXJM4aq8
         8RePuxAme5EejqXqHealSIAf7tk/xFeEi2GLUzx/3oo5kb57IMzDQbL86inmdqc3mjuX
         BKd+TWFjbcnw4qOSSFysvvycwH0lMokX9qyO3g7Swh8ECt3aTE+IqnzfnSg0Ajw/Zo5N
         uhLx/vXm8RfpQyQvHPnmmO1rq/Ls8SIfB3siG/sR1JPZYfza1ngGkKkldM7C+z0HH44q
         vRpmQ3V+yUKfygkjOrwF/NlN8/hD/klw1aYwVn0KXGzFatvHqsQNJK9FxQb3KjCxemzq
         8D2w==
X-Gm-Message-State: AB4q+uF4LlGqEdKK+nV7a2J1LLzPdpFT7QIpcq3pc9FHqAYveELtJcKd
	lKvmEtdpzt5WBDD+t+4IBl2I4/7JXLFZexdbDJspBjHlzicgmYQ6bkcT8KpVpZ3k54w=
X-Gm-Gg: AZFdTZciI1pZFInMajheJKJtO/Dh2DCW//Du5i9E1UnwumBdeTuEAU2wpiymr89ZjMP
	xi7QXQg+07hD4+I82IAsTant1Tt6GdaeX8E5Ni+qbwoncxKNx1x6xpq4BYqrAp4pBQEEziv3wt/
	gnOxUW2yrufv3sUJCso2eWd6bC40gPguHfohSrZ3kG3DjL6ibP+RtmMzfZZ9CS3wmBrCNsGek7u
	/n8LMKL6NjB+73Z2z+qgpH6ig6HPILCCjBLMqgOQ64lkA6HSPGQSJvYzq8cmNZVdidUOWtEhrI0
	f22nj7wq5ssuekx5qzQg/o7V/dD/UDrs5DzM4hH/Z45rDsMcEUGlSulEgjgA+3/2M19HXSUod/1
	GjfRJ0ITaEd3GpmJHonotajtiJVMq8LNi9RdSr4mUqOmVEE0bLCdBuNlg/6clTSBe2+196Aa80m
	qtmB7d1XlG7tITE8KDGab0Pc47NP7HHnZDlhb3NxBPanEvpstTPAhabg2FeSw7rTUVGrTrviSXR
	Y1Qu+m4Kn7mHZMdKdXHH0JK709Dt3IanFUEV1A0knwhAyRbF1ul3UdpkMBfEmdZMiMOdv4oFKbG
	Sgs60FhvIJzkVtF9sNsfKILaF7rgp4JUG2SDpmbKbh7a1VT2zfnKNkMoCUDl/LwLHHCQzc5UR2u
	07ryu7g8Z7cXDSOQbLWlzK5LyYuJXG4V11VYYJ5yauvniMWkOjVfnPQoUVSnjXQ==
X-Received: by 2002:a05:6123:6e:b0:5f0:46f8:57db with SMTP id 71dfb90a1353d-5f1bf8fd0e3mr1420213e0c.0.1797528128930;
        Thu, 17 Dec 2026 09:22:08 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1a1afdc5esm2556371e0c.7.2026.12.17.09.22.07
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:22:08 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v1] emulator: Fix use-after-free when a btvirt timeout removes itself
Date: Thu, 17 Dec 2026 12:22:01 -0500
Message-ID: <20261217172201.818683-1-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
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

From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>

If the callback of a btvirt timeout removes it, its data is freed
before timeout_callback() reads the id, and the id may already be
reused by a timeout added in the callback, which is then removed
instead. This crashes btvirt under ASan or leaves the mainloop
waiting on the removed timeout.

Apply the fix from src/shared/timeout-mainloop.c and run the mainloop
unit tests against the btvirt timeout backend as well.

Fixes: d7ef45305b15 ("emulator: Add time travel calendar to btvirt")
Assisted-by: OpenCode:gpt-6.3-astra
---
 Makefile.am        |  8 ++++++++
 emulator/timeout.c | 22 ++++++++++++++++++++--
 2 files changed, 28 insertions(+), 2 deletions(-)

diff --git a/Makefile.am b/Makefile.am
index e7950b69d3eb..67303db226c7 100644
--- a/Makefile.am
+++ b/Makefile.am
@@ -602,6 +602,14 @@ unit_tests += unit/test-mainloop
 unit_test_mainloop_SOURCES = unit/test-mainloop.c
 unit_test_mainloop_LDADD = src/libshared-mainloop.la
 
+if TESTING
+unit_tests += unit/test-btvirt-timeout
+
+unit_test_btvirt_timeout_SOURCES = unit/test-mainloop.c emulator/timeout.c \
+				emulator/timetravel.h emulator/timetravel.c
+unit_test_btvirt_timeout_LDADD = src/libshared-mainloop.la
+endif
+
 unit_tests += unit/test-eir
 
 unit_test_eir_SOURCES = unit/test-eir.c src/eir.c src/uuid-helper.c
diff --git a/emulator/timeout.c b/emulator/timeout.c
index 772cbfa4d4ce..3e36d4a3fcf6 100644
--- a/emulator/timeout.c
+++ b/emulator/timeout.c
@@ -34,14 +34,27 @@ struct timeout_data {
 	timeout_destroy_func_t destroy;
 	unsigned int timeout;
 	void *user_data;
+	bool running;
+	bool removed;
 };
 
 static void timeout_callback(int id, void *user_data)
 {
 	struct timeout_data *data = user_data;
 
-	if (data->func(data->user_data) &&
-			!mainloop_modify_timeout(data->id, data->timeout))
+	bool ret;
+
+	data->running = true;
+	ret = data->func(data->user_data);
+	data->running = false;
+
+	/* The callback may have removed this timeout and reused its id. */
+	if (data->removed) {
+		free(data);
+		return;
+	}
+
+	if (ret && !mainloop_modify_timeout(data->id, data->timeout))
 		return;
 
 	mainloop_remove_timeout(data->id);
@@ -54,6 +67,11 @@ static void timeout_destroy(void *user_data)
 	if (data->destroy)
 		data->destroy(data->user_data);
 
+	if (data->running) {
+		data->removed = true;
+		return;
+	}
+
 	free(data);
 }
 
-- 
2.56.1

