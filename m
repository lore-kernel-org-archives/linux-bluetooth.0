Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807105;
	b=3o4qUUjiyVhZ0Hsu3B24NAldHxYqLCHmWNEy6sqWEFl1uNkHoMxxy4C6VFr+ckpXxu6N
	 wBdgvW+fJdV2I41woi+96Ft6lPFFerqag3bhOBtVsaKkx+7coU5562+jjjRTOd+LQLsej
	 IFpKT54tYQSh+OG2SOtCWHvsb6ehhkf6hWhevuDu/V1w2VyEouPodiv61W2OyDF9pb3XA
	 n9LJ+vPTSVZlLAX2ha7p5k6UeCPS409tKaYgxDyDj9cU79jbJvP0k4/+5hB/R7mAAKe88
	 bh3WTHlRe3XaKr9fysfXh02aAAQ9/jB+sIAgZ7/B5MKRDhbLd0e2MHXNXR4NfPbDd4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807105;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OVqslRSoHP9+yRDx4zgqV59T9RZjH+Dmt4Af5PhnTJY=;
	b=Z8IPthjwz2XMnpiHDJpi/CagaRbh997yM/baYb8fk4kDrikubnc/vjg3XAMQ2i+VSnD9
	 KZHucytUrtNagd5dpkmI7KSJIEPNkeVmo/Lej9Y2ZloeACQtpDYWGGmZ9xRzpd/XEvvwM
	 VJmS+A+GymQJ+ESkX43E6+U8zUohipG5wdlwKO5esoP6RLfvpqOCGvIQyxwE7fbkrWJv9
	 Y9osO792md5XgpJawAFv2lsvxPwzEEuVAJRBgEuAIjI+TblhDUwnh7YnMIXyMS62HBtNe
	 SZQ5RZm4k6QlMNU7Mnyoi2NgNMbZAB27MWy91LQ4xiU0GTdsN+NzvxJiDiZjDMZunwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rkslZDeH;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2423606A685
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 09:05:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2423606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rkslZDeH
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb995ade6cso669045e9.2
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 01:05:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796807103; x=1797411903; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OVqslRSoHP9+yRDx4zgqV59T9RZjH+Dmt4Af5PhnTJY=;
        b=rkslZDeHup2g0XjI3y22D9MseVA74YVvexIDViG2zYOiCGbLYGkb0EbCkOncVCWgtM
         HqydVTDUDn2yFOuD3a2aVe6f3i+LNR51W8laaGaX2sBsyJFQPwYoummfwV2jhQ4ZRy1T
         fDo9GN4y7FgNyFNzVxi+WAYIL4hPoae0aAGjQUVrvL2WFCDMw7tJe6de94GVAXfO/Rwy
         95R6wAHXEuTJvu6+uqm/AX9BwzMZWG8iLSbFFtlcURMhMbpOLr/iNrI9+73cCViXmGPJ
         yvmAtShr8qWeFJgBDrZ1FPrXVUFyMPVU8IWwYNQRyG5u/Qy0E4ffWiMewAZ+7zEGTKTm
         s1bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796807103; x=1797411903;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OVqslRSoHP9+yRDx4zgqV59T9RZjH+Dmt4Af5PhnTJY=;
        b=zWHdfVhCAL2Y6wvDBrfgrDYQ2Y1l2WLCzsubQdeIStexa0csVyepfCiEEvR/hFSS91
         D7wujgIOY1y5ZEndMVJ5NS86gDRfcIParkfn2X4qz4A/Z5sVE6CSk5CJwahQSNNG4bDd
         fhW3VDPbkTF3Gm6u1cj9icczl3g+djSGvi57vESEFDyfkM+2JNl4yQ0XUqn5fZKu0cT3
         CxbF51j4W9yJxpwgaCcsMCZhOO7likRKSTII5vZyt/RjJF8O5ZqAih+DFvaiqYQreRaJ
         +lX2Z250CSoQ3il6vLwKRiHMSMTH0RVsycpw2ibTJ3swGSw3kddK1gXGjeyjfUFdUQea
         7qcw==
X-Gm-Message-State: AB4q+uHXKPndmUUPgs1tdl6VbxMA9Q7ZfhOdW7S0BY80S38xgNpsSHhj
	ZA+6ocxq3pXnuvIaM3HAhpTCCqm9jzg4GnJ4w4S6Ta2VJjfiZD2G70tblCJdhqIF30Y=
X-Gm-Gg: AZFdTZcLf6+VATv/YP4C9kih8Kxz8Ypl8rq7N8ssNpEQvmJ4aviC1Pwj7x4QkpQlVzi
	q8SSOYxAUI5IChJCmbypnED8c/+5b7tL/GFxerJK9WDdL9OLDKeKtkOnFTJwsQ3tbu/O+XtnP+u
	dCeMo86mF3zKMEJxWhWPvNa8W2PTRbo6uZgYAGhXmP3Vt18pZ78G9sKcU9Uw9micLvzH+g9D31B
	tVFS+YhBuP9OkEd05k1/qjyT1v6TNHNLYnnpWc00AGGYp+//tEpoQ/Fq4GMnylMlEy0ms44lNsg
	/ot9NvlOIJetwUvWucWTZRJz4V1+J723CiN4XgGR0t2i3oWoeoj1EJDvUch4Nn9GlmOp/hm/jqi
	FDcm+r9iGAREy6ArfzQEGvBqzEbbnqtaRAdHBhUVwl+hwDvafdHzhjqjxixfSJh0RdOL6O3SAbk
	GL+zXHzW3CAORyXjcBUGTy+9Qjz6mq1g7CyhuxLmP255rtB+8X201pKFa7PloeQK+ujMvms9hsJ
	tkRVgJjxCtQ/NjGjsFFwsUB4hSf0ylWhE4XpUqhMBTmUHXmbvqBSL/Ay3KL1yoUxPhmxZj0SOiY
	Oj2jcaXtBR6VWBSxkJQla0qz75W5oS+SePsQ
X-Received: by 2002:a05:6000:26cc:b0:4dd:a1ee:20a with SMTP id ffacd0b85a97d-4e0f1618e2emr1230655f8f.0.1796807102980;
        Wed, 09 Dec 2026 01:05:02 -0800 (PST)
Received: from schinder.corp.hoffmann-group.com ([2003:8:2:4::5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02885b26bsm4719519f8f.28.2026.12.09.01.05.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:05:02 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v6 04/14] client/mgmt: Fix length of byte arrays with empty entries
Date: Wed,  9 Dec 2026 10:04:39 +0100
Message-ID: <20261209090449.175073-5-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209090449.175073-1-rolandschober1968@gmail.com>
References: <20261209090449.175073-1-rolandschober1968@gmail.com>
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

str2bytearray() counts the empty entries which two separators in a row
or one at the end of the argument leave, although it stores nothing for
them. The length it returns is then larger than the number of octets
given, and with enough empty entries larger than the buffer: hci-cmd
sends octets it was not given, and octets beyond its packet.

Count the octets which are stored.

Fixes: 95e89cd2e4f8 ("client/mgmt: Add hci-cmd command")
Assisted-by: Claude:claude-fable-5-2
---
 client/mgmt.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/client/mgmt.c b/client/mgmt.c
index a7069e5bb..bdf1bbfec 100644
--- a/client/mgmt.c
+++ b/client/mgmt.c
@@ -2398,9 +2398,9 @@ static void cmd_set_flags(int argc, char **argv)
 static uint8_t *str2bytearray(char *arg, uint8_t *val, long *val_len)
 {
 	char *entry;
-	long i;
+	long i = 0;
 
-	for (i = 0; (entry = strsep(&arg, " \t")) != NULL; i++) {
+	while ((entry = strsep(&arg, " \t")) != NULL) {
 		long v;
 		char *endptr = NULL;
 
@@ -2418,7 +2418,7 @@ static uint8_t *str2bytearray(char *arg, uint8_t *val, long *val_len)
 			return NULL;
 		}
 
-		val[i] = v;
+		val[i++] = v;
 	}
 
 	*val_len = i;
-- 
2.47.3

