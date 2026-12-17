Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530841;
	b=FVhzOgH/Kk41lJskekwQOrGHZEWDjKuB1lYsLZxun4NspYn7GavjQX71hU5XSd6aTgz3
	 EyA8rBez9eZ/IcBqCkUKFn1xNzzMOVOhrcKVINRnlr+5fH7/EOY4+7oTuWuG+sK2fKR8O
	 cnO85HT1jX3HSLlmIeInsG04y8mDES75mF7G0XASo6mut/3lrGqBf+EC8cAV7p7FeM0uc
	 FhlOUrEcVOvcc0DYji9NXrtt8nBTEvc/AG6d/EKFib8iUbgicBqcLu7KT2SNDu466vLs5
	 Bpi7mFjGXQlptQB9Ant/iL8u/4CVCigYZ/c9h+qHKp89yNNIscU830kIwSMOoOmytGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530841;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/0WekQG9bkI3MqjoIjTLGsRmT6YF1rOpAJtzmnTkVmQ=;
	b=dYXZh38pQKzPRB2AjMrPjzA85Ljjq6472vft7gKk1l4CtRwmr+W4k4XTs3WVUExeIO+j
	 dGVq+r7qBvRgiWG73esbgOIEV9ulDQmBWVZr3guirNRjhDzPWTcbd4YRGn6DbHR9yODNw
	 /Znl733p2pFsvSoWfD5qfZyPG94Wr+AQjCxLet8z8YvpKtcBauDj6XrI1QnqRYpz5xXil
	 f5a8qFxc5uR++QzUoI0bpqbBCikQuWRtZklT/jvU7DF8NEypsFoyLutnKFsXHNjPHYln9
	 2it7GrPZzpqynXTNlVv4AfqQ1LYlnBmkNRvosrz3/w1bTn1GTyzwPkTAet5Wc8YI6OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=or6CmUUo;
	arc=none smtp.remote-ip=209.85.222.52
Received: from mail-ua1-f52.google.com (mail-ua1-f52.google.com [209.85.222.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DE8C606A333
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 18:07:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DE8C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=or6CmUUo
Received: by mail-ua1-f52.google.com with SMTP id a1e0cc1a2514c-99e156fe905so1043592241.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 10:07:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797530840; x=1798135640; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/0WekQG9bkI3MqjoIjTLGsRmT6YF1rOpAJtzmnTkVmQ=;
        b=or6CmUUoMn3/b/4+lrP4/FWCsKC5gW6mOQllCItPuuG/hsIDz7asftjkrgAYILX/ft
         LXwG5SjtFL2jga4Exb/dR6tLXScKSuTlwUHIRzlYJlxtqR35t9w6Jv8PxNlV+oVctsY4
         6Vh34eLtgF6MsaeCoNBG+Wl54UZrm3EZi2vndbx7c0S9wCiIEwrI4g1b88OlDk7B+Spt
         8Iv7+8rwzkQhVT6XVWRmFrxicLV8vqWIZIqdxbWqoRZ/k20wnxsr2c4Kop2h0ZKWiRHA
         4JRNqhHwkw8AT33H0/eZ8EFBtzS7H1IHj6luqMi635SwTGByHIW5uHj4YfLrp7ic3H+y
         va7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530840; x=1798135640;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=/0WekQG9bkI3MqjoIjTLGsRmT6YF1rOpAJtzmnTkVmQ=;
        b=SE1cgqatOJzXjexaOLoNm4iqIAhsEwMsuaXemz+aiFlG7u0VQw+jngfuZS/fsXtyBc
         zv78vHFC+tCWzgmOCth3m4QDnJIT17qpZMqBCWN6Cu3Ac/dahuxmpJEGd7cCHQA5/GRR
         GgzWIlJtb+9lZH/A3bwmkotaZLf2MpESyiPNr9ZZyg3v7iM+esx4Mn8wYBUHlxG3JwAg
         dzwRlxPpgMiz+PKYF39KRtYozJ4VJUNJrHo0o6buuy7lp9jm294IJTLYkWWEnwooCgwR
         QfXPV1NHVCHj0KM2OPFNTjObRzIIZ1TEq/uIVAvQf+Ft8IDKpVrixt8fgenMb4QBTRXl
         I29Q==
X-Gm-Message-State: AB4q+uEIKuCIb96l/7ZasRDoNlEoIzr5kFY4JHQ+eYitn5vlfDAbTWG2
	+JeVlO4E/xUcWwj39J9oCVMxpJKjpIl0dGrxL922VQG7eyKgTglOAXvMEuDRNht/Afk=
X-Gm-Gg: AZFdTZerNJUfyHyIbhwWQEWNRUTt1uP4esqgr4wjSZYtF/D/IXC8Pgvkp3oV0dclJVC
	wb5KJK5bCKBaVj86UGz4J2WuM+8hcnCbJpAqZRUJNSS8lBfF3ge0k28zfgm2ktxA5ZdY7JKzrq+
	pOS4E3olfXVs12TkNgIA2mPJ25Wn/yBp/dSTFdBeOOnrk5mOZmRq7ePpyyRYvUEocvng/HB3s/4
	8E6BDdOiWU+n2no3r8lAYpvwRAxJHnkICP9g8gm9846Hk9zUe8yagBVVDxGTFTyLu5OlD5WnfRI
	1Xglah9X7qvZLhgrvB3Fb8W8WVmvNh6nnx/Qz81vWHDxAgBdxdBWX/+lEDX0ZK5XaM3Jo+/AzBI
	BONquHLzHYJWup1uILUhy7lVJ6hwvSlSyd24nUpzYCAoJQDMQfDVXb0y4NLn8ytMK1ygI55nLH1
	eFoyxOm09zmJ60C3vEMctin8i8qVlwbyfEUQBwVLZqbQD5Sb71xDXzhdZfzky0Wl6tbZZ44vTEs
	nEEsRMOO0Wq5w6yMhnY3EeSr6scR2dBD9dq9F3u+zpTcXYkUT6nyEWqNOsDXWGhZ2/ai7ecg3xI
	O2oA/F1EUJo4SPjDTS5XujOaU1RyevyvscOx9kxEJLm3Cq18Ukh3PVhSjttUh+Zm4S1cnkkRbwu
	SRzoQ+UEPrUs5T0na5c2bJK1Ldz7gqTlTsOEUtYRsYU1qI7Gm1BQUKjkkk0yAXQtSv95G6J/oAg
	Hf
X-Received: by 2002:a05:6102:32d2:b0:7db:2e75:9dae with SMTP id ada2fe7eead31-7dd5fd68a31mr1525772137.45.1797530840119;
        Thu, 17 Dec 2026 10:07:20 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a17002fd6asm3013694241.1.2026.12.17.10.07.19
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:07:19 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 1/3] emulator: Move the time travel calendar to src/shared
Date: Thu, 17 Dec 2026 13:07:07 -0500
Message-ID: <20261217180709.939661-2-luiz.dentz@gmail.com>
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

Move the calendar into the mainloop library so the shared timeout
backend can schedule on it, instead of btvirt replacing the backend
with its own copy.

Assisted-by: OpenCode:gpt-6.3-astra
---
 Makefile.am                           | 1 +
 Makefile.tools                        | 1 -
 emulator/main.c                       | 2 +-
 emulator/timeout.c                    | 2 +-
 emulator/vconsole.c                   | 2 +-
 emulator/virtio.c                     | 2 +-
 {emulator => src/shared}/timetravel.c | 2 +-
 {emulator => src/shared}/timetravel.h | 0
 8 files changed, 6 insertions(+), 6 deletions(-)
 rename {emulator => src/shared}/timetravel.c (99%)
 rename {emulator => src/shared}/timetravel.h (100%)

diff --git a/Makefile.am b/Makefile.am
index e7950b69d3eb..cd7f27a18ac7 100644
--- a/Makefile.am
+++ b/Makefile.am
@@ -271,6 +271,7 @@ src_libshared_mainloop_la_SOURCES = $(shared_sources) \
 				src/shared/io-mainloop.c \
 				src/shared/timeout-mainloop.c \
 				src/shared/mainloop.h src/shared/mainloop.c \
+				src/shared/timetravel.h src/shared/timetravel.c \
 				src/shared/mainloop-notify.h \
 				src/shared/mainloop-notify.c \
 				src/shared/tester.c
diff --git a/Makefile.tools b/Makefile.tools
index f67a890853fb..b6b77200bf92 100644
--- a/Makefile.tools
+++ b/Makefile.tools
@@ -106,7 +106,6 @@ emulator_btvirt_SOURCES = emulator/main.c monitor/bt.h \
 				emulator/le.h emulator/le.c \
 				emulator/vhost.h emulator/vhost.c \
 				emulator/virtio.h emulator/virtio.c \
-				emulator/timetravel.h emulator/timetravel.c \
 				emulator/vconsole.h emulator/vconsole.c \
 				emulator/ttclient.h emulator/ttclient.c \
 				emulator/timeout.c
diff --git a/emulator/main.c b/emulator/main.c
index 7be303716ca4..00f1439404ff 100644
--- a/emulator/main.c
+++ b/emulator/main.c
@@ -28,7 +28,7 @@
 #include "server.h"
 #include "vhci.h"
 #include "virtio.h"
-#include "timetravel.h"
+#include "src/shared/timetravel.h"
 #include "vconsole.h"
 #include "ttclient.h"
 #include "le.h"
diff --git a/emulator/timeout.c b/emulator/timeout.c
index 772cbfa4d4ce..dcc6a3192d46 100644
--- a/emulator/timeout.c
+++ b/emulator/timeout.c
@@ -23,7 +23,7 @@
 #include "src/shared/util.h"
 #include "src/shared/timeout.h"
 
-#include "timetravel.h"
+#include "src/shared/timetravel.h"
 
 /* Calendar timer IDs are kept apart from the mainloop ones */
 #define TT_TIMEOUT_ID	0x80000000U
diff --git a/emulator/vconsole.c b/emulator/vconsole.c
index 7d288458a759..a3e4b3712581 100644
--- a/emulator/vconsole.c
+++ b/emulator/vconsole.c
@@ -26,7 +26,7 @@
 #include "src/shared/util.h"
 
 #include "vhost.h"
-#include "timetravel.h"
+#include "src/shared/timetravel.h"
 #include "ttclient.h"
 #include "vconsole.h"
 
diff --git a/emulator/virtio.c b/emulator/virtio.c
index 34c8f5d3f93c..d6e8cd1517c8 100644
--- a/emulator/virtio.c
+++ b/emulator/virtio.c
@@ -27,7 +27,7 @@
 
 #include "btdev.h"
 #include "vhost.h"
-#include "timetravel.h"
+#include "src/shared/timetravel.h"
 #include "virtio.h"
 
 /* Virtio device ID 40, see include/uapi/linux/virtio_bt.h in Linux */
diff --git a/emulator/timetravel.c b/src/shared/timetravel.c
similarity index 99%
rename from emulator/timetravel.c
rename to src/shared/timetravel.c
index be70acd3c10d..446a25ce3b2d 100644
--- a/emulator/timetravel.c
+++ b/src/shared/timetravel.c
@@ -31,7 +31,7 @@
 #include "src/shared/queue.h"
 #include "src/shared/util.h"
 
-#include "timetravel.h"
+#include "src/shared/timetravel.h"
 
 /* Protocol of include/uapi/linux/um_timetravel.h in Linux */
 #define TT_ACK		0
diff --git a/emulator/timetravel.h b/src/shared/timetravel.h
similarity index 100%
rename from emulator/timetravel.h
rename to src/shared/timetravel.h
-- 
2.56.1

