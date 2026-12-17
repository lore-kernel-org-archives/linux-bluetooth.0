Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530842;
	b=rLNt6R/I0izLkYBBzElHAYWi/bYwG7XykmX+OReT9Y8yv64pVDcQXBuZbUiamsIENTI9
	 /6bXcRi6BRQiBRr/MEoLxKQaePHeE2hflXEMxIP/N59GT08DZkxtkH85nsQqmgem3Ern5
	 e+ctDfV2WT8VFMNEwMSBHJa4owCR1u9msrFaniN43etLZ91OxtECuwQLp5MHCeKaOjzK1
	 T+J01utKlz1V3yGQJ6Xms1i/AYX3rouzrGUyOxazJPImecjWl0owW5IbnJS+p1x/Os0jh
	 stbL5XVXdnhwe82uVd6rzvblLZ9dS4IqWlKkhca89y9BYdi2484rrntnwWFFBRvxLSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530842;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aQhOba3DwS9xCrM0oCGsIE0yqf0P9P9r+d72AX/Zs4c=;
	b=yZrLI+UGC41Iy0c8zMG5NDCxUUD/8qGKuPxbHJZ18eoi3TPTrQ0n5W3XkhkKYsO7zZVy
	 zq2FYfMK3NxA5ubkUu84ZNxmvUGrx9ik6TW7tPoYg8Ce/3556N++UlDK6hGNrYeiotaAl
	 KPWj47YaY4LqlrCv6vnlO5dRFrznmla7NWdTtJrdqRH+Oc6ES3FgJ1hO3TzNo0ijnxw0U
	 gdDJITmqHlU2pNm/Sl2Urvw4jgn6YFiD3vaQNDlG/6RlsIR7avw5+iMuMRgxSfzFU3jZ2
	 d5C1Ya2g1EHEyZ1kPP7lBOQzODha246jfur1Izlx13H0n8r02fgVRDbPOxGpqddp8WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QLfxi7RL;
	arc=none smtp.remote-ip=209.85.221.171
Received: from mail-vk1-f171.google.com (mail-vk1-f171.google.com [209.85.221.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86126606A32C
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 18:07:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86126606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QLfxi7RL
Received: by mail-vk1-f171.google.com with SMTP id 71dfb90a1353d-5f1c79c8644so181265e0c.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 10:07:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797530841; x=1798135641; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=aQhOba3DwS9xCrM0oCGsIE0yqf0P9P9r+d72AX/Zs4c=;
        b=QLfxi7RLYn3hOS7h60+cFg9NwIf6oJNndjP4316RPhkeG0I3Ly6/3iRMrmkxDBTEZ4
         7NHhvqSbAWifS468KU8an7rjdNPAs8NaHUjyhIU1IFQ4vG3mTWIby9WXURbrYgLNI5k1
         HmlIGyOZ3V5vb9sGtdnhcr0i4CQdNPhiRfNzmqc651TKDHPF1r2dZFNihR6IgR3yIvLe
         bB9ijgEcqCE3Kor8GQzT6fU94B1pqDmWYrhlJluwrI2AOWaW8QoKCwdgYvikZALo1iZb
         0uk2qZSkboUSl791uviJLqvpv9w/A03hBnACEVSdjtCarUqJeH7gYUWqr+EdtZzR5p1u
         z0eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530841; x=1798135641;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=aQhOba3DwS9xCrM0oCGsIE0yqf0P9P9r+d72AX/Zs4c=;
        b=dFVqitVllFS+UFikMg4bX/psUYSfg3w3/3Z8dlwIzPL9c4sPb5udGSFh36SCCoI+dD
         n0Cm4UBkn9ta1HPOFjqcbF2XklKYT8N2JMKvDM9mXH2t2SPV+o3x+RcGEdKCp58Hm9SV
         R2Ne5Sh8gJwSRCDSf0YrGzA/Cm2Pn6ePhwZCvpVqNW+F/WjNBqIa2eFrJZjJkuBEPQeJ
         NVb9Axs0POYYI0VLAQ14RlFQY3iNKC6SNj/JKNU18dHphowd30kK2UIcxAxvLo9w+t1t
         Mj70WsPG5WANHFfmu0Poxg6BX6MXs9A3kYygMGMoZZ9Ybh9rnbFVJLgt0yuSsTM2D3mU
         +nyQ==
X-Gm-Message-State: AB4q+uExryiwN1L42WAwFojk6BPI1hWYgr9OMArw9/wgAFr5gnIdt33q
	8BLuRjBbXTCErFLu0vspacCti+7WEAXMcx/5CRz144ckD57gvtMRE8yao2RJjKD1e/k=
X-Gm-Gg: AZFdTZdbo/P7R9yzhI/JSdsMnpKXJF/aVV5KMrLiVeQfnSMprR8CAwaqH3YMzEyTsAO
	S58/MuC6pl55L/ByaVyIqiDVrVk3IYd4zazXgAL43YK2aeos1xtZpylUq8XkoXEvXLC4VvxxvTb
	CoY248Pm8PJveE4g+W8KMK/magEptSzISOSnLSJfn3OOwLpbi60/KW3bKEyTOICgUGcpWUW/q5N
	VHOPPqcYVVaFtEK/yAXcQSkUG9Igb0epGs7J/u1kcTiTAIvufS0su060Cx/jwwwYuCRE3ibsXIW
	ik9aKPkN7gxG5p8LT00V9KbRU6I8pc7jOVnu7x7ioigWrwhT4t2CCjS2oeZbP8vhlyjD/+mjaEW
	deQysnLPkIL/qWxg6EjbK6MA+Z76fgi1Inb0qWXO9z7HG7sAio2Cisrd/DNc9yppAFrdk48b0zJ
	Wp2/8fnqUk//2CBVY8piUQKHOGEQdz9NlSem4CAONH5oJcLfw+LGtY8rGev8O8neywIHbxo7i+F
	5gc9EU6Lp8lsf+Bnj10BqyyQJjjfrbFtCFGkny3XI8TLYaLUXsEe7GdAQtL5uN6Mh0hCmDJWzoq
	6MaUUCkGAWsuCcH/DweUM6ZRCj0OZHCJz8li6b/ZWtSPv3I7buNsdUcGJxU2891RgL9QHlL/zVq
	YgiYqPGVNhCrXVsJvcql8bqbY5FbCu1Ppsg2ma+F2bW/Qln7l+b9kiPbD3RhQSIW7rv2HFx/5fF
	pnM63RglIT3FvUVd1oGKVKpA==
X-Received: by 2002:a05:6122:3407:b0:5f0:464f:32d3 with SMTP id 71dfb90a1353d-5f1bfb53ed9mr1611607e0c.11.1797530841438;
        Thu, 17 Dec 2026 10:07:21 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a17002fd6asm3013694241.1.2026.12.17.10.07.20
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:07:21 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 3/3] shared/timeout: Schedule timeouts on the time travel calendar
Date: Thu, 17 Dec 2026 13:07:09 -0500
Message-ID: <20261217180709.939661-4-luiz.dentz@gmail.com>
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

btvirt replaced timeout_add() with a copy of the mainloop backend that
redirects timers to the time travel calendar when it is enabled. The
copy lacks the fix for a timeout removing itself, so btvirt frees the
timeout data and then reads it, which crashes under ASan or removes a
timeout added in the callback that reused the id.

Schedule timeouts on the calendar from the mainloop backend while it is
open, drop the copy and run the self-removal test on the calendar.

Fixes: d7ef45305b15 ("emulator: Add time travel calendar to btvirt")
Assisted-by: OpenCode:gpt-6.3-astra
---
 Makefile.tools                |   3 +-
 emulator/timeout.c            | 102 ----------------------------------
 src/shared/timeout-mainloop.c |  17 ++++++
 unit/test-mainloop.c          |  71 +++++++++++++++++++++++
 4 files changed, 89 insertions(+), 104 deletions(-)
 delete mode 100644 emulator/timeout.c

diff --git a/Makefile.tools b/Makefile.tools
index b6b77200bf92..6ba569d517d7 100644
--- a/Makefile.tools
+++ b/Makefile.tools
@@ -107,8 +107,7 @@ emulator_btvirt_SOURCES = emulator/main.c monitor/bt.h \
 				emulator/vhost.h emulator/vhost.c \
 				emulator/virtio.h emulator/virtio.c \
 				emulator/vconsole.h emulator/vconsole.c \
-				emulator/ttclient.h emulator/ttclient.c \
-				emulator/timeout.c
+				emulator/ttclient.h emulator/ttclient.c
 emulator_btvirt_LDADD = lib/libbluetooth-internal.la src/libshared-mainloop.la
 
 emulator_b1ee_SOURCES = emulator/b1ee.c
diff --git a/emulator/timeout.c b/emulator/timeout.c
deleted file mode 100644
index dcc6a3192d46..000000000000
--- a/emulator/timeout.c
+++ /dev/null
@@ -1,102 +0,0 @@
-// SPDX-License-Identifier: LGPL-2.1-or-later
-/*
- *
- *  BlueZ - Bluetooth protocol stack for Linux
- *
- *  Copyright (C) 2026  Intel Corporation
- *
- *
- */
-
-/* Timeouts for btvirt: on the simulated clock of the time travel calendar
- * when it is enabled, otherwise on the mainloop like
- * src/shared/timeout-mainloop.c.
- */
-
-#ifdef HAVE_CONFIG_H
-#include <config.h>
-#endif
-
-#include <stdlib.h>
-
-#include "src/shared/mainloop.h"
-#include "src/shared/util.h"
-#include "src/shared/timeout.h"
-
-#include "src/shared/timetravel.h"
-
-/* Calendar timer IDs are kept apart from the mainloop ones */
-#define TT_TIMEOUT_ID	0x80000000U
-
-struct timeout_data {
-	int id;
-	timeout_func_t func;
-	timeout_destroy_func_t destroy;
-	unsigned int timeout;
-	void *user_data;
-};
-
-static void timeout_callback(int id, void *user_data)
-{
-	struct timeout_data *data = user_data;
-
-	if (data->func(data->user_data) &&
-			!mainloop_modify_timeout(data->id, data->timeout))
-		return;
-
-	mainloop_remove_timeout(data->id);
-}
-
-static void timeout_destroy(void *user_data)
-{
-	struct timeout_data *data = user_data;
-
-	if (data->destroy)
-		data->destroy(data->user_data);
-
-	free(data);
-}
-
-unsigned int timeout_add(unsigned int timeout, timeout_func_t func,
-			void *user_data, timeout_destroy_func_t destroy)
-{
-	struct timeout_data *data;
-
-	if (tt_enabled())
-		return TT_TIMEOUT_ID | tt_timeout_add(timeout, func, user_data,
-								destroy);
-
-	data = new0(struct timeout_data, 1);
-	data->func = func;
-	data->user_data = user_data;
-	data->timeout = timeout;
-	data->destroy = destroy;
-
-	data->id = mainloop_add_timeout(timeout, timeout_callback, data,
-							timeout_destroy);
-	if (data->id < 0) {
-		free(data);
-		return 0;
-	}
-
-	return (unsigned int) data->id;
-}
-
-void timeout_remove(unsigned int id)
-{
-	if (!id)
-		return;
-
-	if (id & TT_TIMEOUT_ID) {
-		tt_timeout_remove(id & ~TT_TIMEOUT_ID);
-		return;
-	}
-
-	mainloop_remove_timeout((int) id);
-}
-
-unsigned int timeout_add_seconds(unsigned int timeout, timeout_func_t func,
-			void *user_data, timeout_destroy_func_t destroy)
-{
-	return timeout_add(timeout * 1000, func, user_data, destroy);
-}
diff --git a/src/shared/timeout-mainloop.c b/src/shared/timeout-mainloop.c
index 3dfcdee8143d..bc932a6973b0 100644
--- a/src/shared/timeout-mainloop.c
+++ b/src/shared/timeout-mainloop.c
@@ -13,6 +13,10 @@
 #include "mainloop.h"
 #include "util.h"
 #include "timeout.h"
+#include "timetravel.h"
+
+/* Calendar timer IDs are kept apart from the mainloop ones */
+#define TT_TIMEOUT_ID	0x80000000U
 
 struct timeout_data {
 	int id;
@@ -67,6 +71,14 @@ unsigned int timeout_add(unsigned int timeout, timeout_func_t func,
 {
 	struct timeout_data *data;
 
+	/* While a time travel calendar is open, time is simulated */
+	if (tt_enabled()) {
+		unsigned int id = tt_timeout_add(timeout, func, user_data,
+								destroy);
+
+		return id ? TT_TIMEOUT_ID | id : 0;
+	}
+
 	data = new0(struct timeout_data, 1);
 	data->func = func;
 	data->user_data = user_data;
@@ -95,6 +107,11 @@ void timeout_remove(unsigned int id)
 	if (!id)
 		return;
 
+	if (id & TT_TIMEOUT_ID) {
+		tt_timeout_remove(id & ~TT_TIMEOUT_ID);
+		return;
+	}
+
 	mainloop_remove_timeout((int) id);
 }
 
diff --git a/unit/test-mainloop.c b/unit/test-mainloop.c
index b876e0285907..739d24b2635e 100644
--- a/unit/test-mainloop.c
+++ b/unit/test-mainloop.c
@@ -10,9 +10,13 @@
 #include <unistd.h>
 #include <stdio.h>
 #include <stdlib.h>
+#include <string.h>
+#include <sys/socket.h>
+#include <sys/un.h>
 
 #include "src/shared/mainloop.h"
 #include "src/shared/timeout.h"
+#include "src/shared/timetravel.h"
 
 
 #define test_failed_msg(msg) \
@@ -190,6 +194,71 @@ static void test_timeout_remove_self(struct test_data *data)
 	check(data->destroys == 2);
 }
 
+/* Message of include/uapi/linux/um_timetravel.h in Linux */
+struct calendar_msg {
+	uint32_t op;
+	uint32_t seq;
+	uint64_t time;
+};
+
+static char calendar_dir[32];
+static char calendar_path[sizeof(calendar_dir) + 5];
+
+/* Open a calendar with a guest waiting far ahead, so time only advances
+ * to run the timers of this process.
+ */
+static int calendar_open(void)
+{
+	struct calendar_msg msgs[] = {
+		/* START, REQUEST an hour ahead and WAIT */
+		{ .op = 1, .seq = 1 },
+		{ .op = 2, .seq = 2, .time = 3600000000000ULL },
+		{ .op = 3, .seq = 3 },
+	};
+	struct sockaddr_un addr = { .sun_family = AF_UNIX };
+	int sk;
+
+	snprintf(calendar_dir, sizeof(calendar_dir),
+					"/tmp/test-mainloop-XXXXXX");
+	check(mkdtemp(calendar_dir));
+	snprintf(calendar_path, sizeof(calendar_path), "%s/time",
+								calendar_dir);
+	check(tt_open(calendar_path));
+
+	sk = socket(AF_UNIX, SOCK_STREAM | SOCK_CLOEXEC, 0);
+	check(sk >= 0);
+	memcpy(addr.sun_path, calendar_path, strlen(calendar_path));
+	check(connect(sk, (struct sockaddr *) &addr, sizeof(addr)) == 0);
+	check(write(sk, msgs, sizeof(msgs)) == sizeof(msgs));
+
+	return sk;
+}
+
+static void calendar_close(int sk)
+{
+	tt_close();
+	close(sk);
+	unlink(calendar_path);
+	rmdir(calendar_dir);
+}
+
+static void test_calendar_remove_self(struct test_data *data)
+{
+	int sk;
+
+	mainloop_init();
+	sk = calendar_open();
+
+	self_remove_id = timeout_add(1, self_remove_callback, data, destroy);
+	check(self_remove_id & 0x80000000U);
+	check(mainloop_run() == EXIT_SUCCESS);
+	check(data->old_calls == 1);
+	check(data->new_calls == 1);
+	check(data->destroys == 2);
+
+	calendar_close(sk);
+}
+
 #define define_test(name, function)				\
 	do {							\
 		static struct test_data data = {};		\
@@ -205,5 +274,7 @@ int main(int argc, char *argv[])
 	define_test("Test Re-Add Other Callback", test_readd_other_callback);
 	define_test("Test Timeout", test_timeout);
 	define_test("Test Timeout Remove Self", test_timeout_remove_self);
+	define_test("Test Calendar Timeout Remove Self",
+						test_calendar_remove_self);
 	return 0;
 }
-- 
2.56.1

