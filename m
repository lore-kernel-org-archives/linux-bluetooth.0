Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530842;
	b=F5R6CUCWQKDl2e5Vf7dfOWn5MwxflABfoySrHeJpVTIV/Yu/FIjnwzdIJGg7AZwYYB4a
	 m/AuKYgB4WBshp96I/FERzQBIHe0anAfwyeb8zq3i1+67gGKIhLA/pQU9JjMa0j7IBlqt
	 SjRqbZuv+BCchfmCCh+jFpQJJGp8NP9fjH/Iw55LqJulsMV02FTn4fzveNPH0QbEg0Yxt
	 BpuDu0yQANtAI/ZPbFpIkdS5D0Q0tGa8wrWUbdxq2bOZWXuOA5A6IijYsyxn7XvReiCV0
	 J//qWnmZHFJxikNbUxlU0k6ehNsmg5Yb8LLEmaVTCK0cwYwd45OGr4ddc9W9WxpS/0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530842;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Du+ag23M4/eGB2hGkK27Fhqqo40BDdCoRwP9EVcwSeU=;
	b=2IC+ZBOCamcWDYQUbeAfY3xWfDCTLXHrKAPwbknvRFv8KPI3QGnJFYI9gVCeohAf4GY3
	 ylb/JFqR2AogT76YRPmAyF3J5POPJ95YuxUsvYaN6whH3QFe9NNVI7Hv6I7tBf3hNCp5a
	 8jLxg47+ZdE+Ewrl0PqZ7XA2GuVo7EajHi1sR9IU87YmsPXcGQ0PsEF5m41OWIcPWNUuJ
	 MxJoypD7rasYhPnfVJSQFzPimilNaPDdi3na/LoxaW7kq3sOweVfgAwIy6jJwYTz6zWcz
	 R1SKiP4kIMG/y5BBQe4QiRbQUp5H/JMI+PxSx+XT1HwuNpKdUxl8FI0a8/bmy4rkQvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OerBdFJa;
	arc=none smtp.remote-ip=209.85.221.170
Received: from mail-vk1-f170.google.com (mail-vk1-f170.google.com [209.85.221.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE881606A32D
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 18:07:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE881606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OerBdFJa
Received: by mail-vk1-f170.google.com with SMTP id 71dfb90a1353d-5f1c50656d8so169284e0c.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 10:07:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797530841; x=1798135641; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Du+ag23M4/eGB2hGkK27Fhqqo40BDdCoRwP9EVcwSeU=;
        b=OerBdFJaBEJ7ESFtKej5IS+i+39nMmTlf22CM2fg22KG1ceDA3AJR/4edgw5SyioT/
         HTGPtaF8NGjG2uVcHwnE6SJTG6iFMmoUsDggZmKB4NtdJ1HC4U5GdTXMw0xZqyJQjU0m
         YIMiy9+lTuWm52MDXa6gTND/o8YDwGU26BLoaJ5TjSi5P/c+FbyBYmj3VhgwDIDzumf/
         PcyWHceRReLJ4FWJKKXUi7u7/qyjaQ4jKEqj8UioplZfJi2YyWBmAco3dcIQP6tmNbOn
         St1blEyUpAjjeuGZJduMw1m+fzLh6zCZVjLtRK8l/5afgsRtOmflO1DpIq3y5Q3Z93Dd
         D48A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530841; x=1798135641;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Du+ag23M4/eGB2hGkK27Fhqqo40BDdCoRwP9EVcwSeU=;
        b=tAg0Hg6t6k7ZtK5DlNXNW6S24UwyO6XQNNCIQBNJzvczMrVDl34I2mpZAu6zg1kF07
         4GQOM/PUMcWW7ULR7M0JO+j+3BZpb0nH3j8uInUkEwlKV/Ji/vrXaCaKUCV8Q3B4IEql
         6g/hdb+olr25JZ4u0Mlku36eUmPgMSmyPJUGb/t0K0n9OMgJ5sk+lXKe3yQOmLD60ReF
         yAxk/YecOrcNO7HTS+CUnIN0Gxs8+OVbgMeSlL/aVDX5Myyhm7sJTHH3ZiH5mmFkq7kC
         HZ6LVK7EXRHJZGRNEOWdq+branLbgb7QrSJGpR/2hKsluwcH306REp0rm4BAcm/82/MP
         YTDA==
X-Gm-Message-State: AB4q+uFZpjGWw9d8tklwQeKZI47IgazS3zFMvTZrpyKzdItYfezEFY5m
	s8cyv6geh1zMix9QJACJ8t38IJanuWgSAWFSC5umSYwrOdzNhDu2ASmGqQ/TIF7umBc=
X-Gm-Gg: AZFdTZc3IN9VOD7CkxFo6fHGYVtsPMwA2BKbU8Gq/yzEhJR2RvZiVIHmZ0DEl5XgQ3j
	k3pcL4SomnXMJqa4ELgp8ZUtMjskSgRyxq37wojRzKlQJg7qCWVhjdouq/PxtO2BBnwzqNJIix3
	sQDXPI81bX1oyCrfvnZeP2NPvMsuKQltn7HiZYWdgrWzlTT8LIj+PSU0Ulz45JLb6CFodNgi2hD
	VUSCuyDeN/vMzcl2J7BHMZGvi8xZr7jgHJcO4qeV+LgMN62ECp/O1KMzwY/OUbRaaZX0LM48Vn1
	iBgN5ZyO2Ij1AlVJLTg6bKWyHD/zyYiY0kyIL6HcPXyD0BzglNme3Re3YzY29rr+gZ3/nDVGPbf
	AEEUT7OMM/XlS1ZjqgbhWs6g0esGDEvocVmAdVEBhjPVAfglYHLU8JlNzGT9AJfqvLAD54LYNKQ
	OX1TsWNTq4m8SN+o05GrPAVpcFlhHdsR32uAT74dDUAXRR5t7/4+a04iDwCnkFhLGgW7NKiSOPi
	i7vlcM9mL2DE3hRBpyawPNFQjwcRFq6FjoIURxVr+MKgjFPNeTz4CxC0Y/bAyWzOUdsSfNETPeZ
	HinfM/xWAtCa1I5LIYlCS1IiHZ8euKaGHbxclf0ymTjguEzugL0SMJhNjL2vn4i7onBJ5roik14
	q6XqLPemJpBkUkm0H0widGrRYMlZ0Fq8+xcHbkDJsizWwd3SaCofShlroF3NX5yqJoJ0iaMkfg7
	tm4FVtJS4tVnavyQ33joGN+A==
X-Received: by 2002:a05:6122:3305:b0:5f0:3f0a:7876 with SMTP id 71dfb90a1353d-5f1bfb516bemr1251046e0c.7.1797530840696;
        Thu, 17 Dec 2026 10:07:20 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a17002fd6asm3013694241.1.2026.12.17.10.07.20
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:07:20 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 2/3] shared/timetravel: Fix use-after-free when a timer removes itself
Date: Thu, 17 Dec 2026 13:07:08 -0500
Message-ID: <20261217180709.939661-3-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217180709.939661-1-luiz.dentz@gmail.com>
References: <20261217180709.939661-1-luiz.dentz@gmail.com>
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

If the callback of a calendar timer removes it, the timer is freed and
then looked up by address, which a timer added in the callback may
reuse. The new timer is then rescheduled as the old one, or removed and
freed.

Keep the timer while its callback runs and free it afterwards if it was
removed.

Fixes: d7ef45305b15 ("emulator: Add time travel calendar to btvirt")
Assisted-by: OpenCode:gpt-6.3-astra
---
 src/shared/timetravel.c | 34 ++++++++++++++++++++++++++--------
 1 file changed, 26 insertions(+), 8 deletions(-)

diff --git a/src/shared/timetravel.c b/src/shared/timetravel.c
index 446a25ce3b2d..a292a56a4962 100644
--- a/src/shared/timetravel.c
+++ b/src/shared/timetravel.c
@@ -77,6 +77,8 @@ struct tt_timer {
 	tt_timeout_func_t func;
 	tt_destroy_func_t destroy;
 	void *user_data;
+	bool running;
+	bool removed;
 };
 
 static struct {
@@ -207,21 +209,37 @@ static void timer_free(void *data)
 	if (timer->destroy)
 		timer->destroy(timer->user_data);
 
+	if (timer->running) {
+		timer->removed = true;
+		return;
+	}
+
 	free(timer);
 }
 
 static void fire_timer(struct tt_timer *timer)
 {
-	if (timer->func(timer->user_data)) {
-		/* The callback may have removed the timer */
-		if (queue_find(tt.timers, NULL, timer)) {
-			timer->time = tt.now + timer->interval;
-			return;
-		}
+	bool ret;
+
+	timer->running = true;
+	ret = timer->func(timer->user_data);
+	timer->running = false;
+
+	/* The callback removed the timer, so it was only kept around to be
+	 * checked here, as a timer added meanwhile may reuse its memory.
+	 */
+	if (timer->removed) {
+		free(timer);
+		return;
 	}
 
-	if (queue_remove(tt.timers, timer))
-		timer_free(timer);
+	if (ret) {
+		timer->time = tt.now + timer->interval;
+		return;
+	}
+
+	queue_remove(tt.timers, timer);
+	timer_free(timer);
 }
 
 static void run_flush(void *data, void *user_data)
-- 
2.56.1

