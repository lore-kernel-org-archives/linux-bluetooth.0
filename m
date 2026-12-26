Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798256586;
	b=r0pA399h9lQwcSCw1WmYJzWJIE6ZBMDmE4YJV0Wr41qIpuelSmKmTFNBVOmrlwnHEfs7
	 VWuZIkAHqFJXWpfQ6an1iPXKDxH1holsuGGgAz6UtmOp552KNW8G++u176Xoy3tf4EuDi
	 YReHuJvzvBldly+4mehT36AsasBU1+1qMym347uos8orZ/8T3vsy21CloaggERNa2QXvC
	 Mqw/cz7H1Cqs6cW5Upjp4/ByyZ9YZAwyKpEZ6SgTAR6NRqh3jV3elt9yl6KqErkzrFsGm
	 FT4T5aO6S46klKaQKOzPXS6QeJWlQ7ejVR28sqborNF7BBI7A8L/MlCjArmohTRFe+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798256586;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lRcfFBxr6Z5rgwC3NIY1/4OWqJY+xwfg+ihaWSYDrf8=;
	b=fZ5jTU7p5oPqjyl6U17LioeIPXbyqZDJH3IpRL4EE0R2+qcYfYuWvROSLXAV+P9DMGI5
	 lCltb1Bv2WdqK/uE3pJbdzrcIA2wLHxOh2Kx5BroeJFxa+g+R5AOCecI8yIgbF1pLPdYa
	 C3HYkRTUn31kMVSu7Jz6qYVkJBlGj1B4klpg7gJyLlmh/6iW9oMk6KvaKxd+n0ShAb9w7
	 fSsI0o/klch5u0xtSa0qSiAX3HFJUaCqkRuozkjUb1ABRrX1BQU0LFXujfGXLQSuZdtPE
	 uA5gmQCFifRyGvcx0rZ1NobzKgetWHjK8W0QyY3K4JsrIyurKeH8GiIqH3o0l/AMttA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dickson.st;
	spf=pass smtp.mailfrom=dickson.st;
	dkim=pass header.d=dickson-st.20260707.gappssmtp.com header.i=@dickson-st.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=GM2HECec;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5979A606A336
	for <linux-bluetooth@vger.kernel.org>; Sat, 26 Dec 2026 03:43:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5979A606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=dickson.st
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dickson.st
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dickson-st.20260707.gappssmtp.com header.i=@dickson-st.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=GM2HECec
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-15ea896ddc8so4552358c88.0
        for <linux-bluetooth@vger.kernel.org>; Fri, 25 Dec 2026 19:43:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dickson-st.20260707.gappssmtp.com; s=20260707; t=1798256585; x=1798861385; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lRcfFBxr6Z5rgwC3NIY1/4OWqJY+xwfg+ihaWSYDrf8=;
        b=GM2HECec0H0GgpZKQPEOHRVhICc6D4ueUM8cXnSb5+Ek+bPTBDHJL0T93zRekpgh8m
         l967Vajdk5BIlJYxPkLR9hXFp9bmnQL8O2KVt1G9HKqwgNkgbg8iZ5bYJWbHCX1elHLO
         zq/RLhT9EBifdsB4ctTlHDHthuErakkGcSx+PehVxVI9IYRVGIXVb//Tx2WNRGgNszjD
         dsbEySRxVtQVZICH107LTCBUmysKTHm6BoRiZZn405Qb9engN5a4fLnP002DYaFAKFmY
         xUjZLNK4hGtDHFjkrWhh2pfbCAXBGRNuajPus8+EWMrB5zSpGdWegFcjW7lJNox7Pbsw
         OWCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798256585; x=1798861385;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lRcfFBxr6Z5rgwC3NIY1/4OWqJY+xwfg+ihaWSYDrf8=;
        b=USXKMSaAdfzZA/wRMUmlC2smXByGXeI/GEhiUuRZKhRFNkMj+t8nQ8RVsH0hcxfyKl
         i/5PE3F3EQJtrKi/gf86Uf61Wjd14ilCEJH55iHVJowlDHLbo0d6zCke50hgCZXL/NER
         5zWi1sp9oYrFQ2pA8iIg1acvAZWgBAV7FWByBp6sFSlOf9Ak/73h8BPEr6xxO04Xwb5l
         Y9bm/ZGzf414nHl9YzuJRoM73M+pOQaBhbO8cz3+1x/dSAncd1qQKHixIs6ov+uYNaOR
         eBpOPBg+BmX8iFgzZvuOZaiWloCRZVhGR/DQ+VVy3ZFpLCXQbF1+a4eAy/ma5I5oT4ro
         sfAw==
X-Gm-Message-State: AB4q+uGsABR++3vX/VN/rUj01Fq6nzud3wASxkyndzAPQPOSzfjvm+dM
	xN3AliAU3jUtk2eTvOfA3wc1jio4WNR350ct5RE2lHTn0FRwi6iQH66fIeJ1/5W3BTemK07ozOt
	VXKZN4H8=
X-Gm-Gg: AZFdTZc80jWE6whqSMXQNNRN9nqLfUAaJIP3y5lS+dWoWpz24xgOYQ1GOq4lrDymRGU
	vRMHyFM/Zwfx3CrXDY7L5wYahrXdJDP1gzPZ9HMJ2HJrcxgOoINGK2HW4w7uNDYzpI/DzaLNBnN
	smTgNJWFvybCULpeRZGsMfzirlOx33zYpTxw9rxvdbz2ZOnpKXoRcoinIte/vButkhrDQzW6hIb
	7gdQBHyun0C4npR9+o5MnxpYuy5yEgFW3opMwA+rnJ+cKIoqZm//BdA640/S01XIbqkigdd0FXD
	G1oxi5HmE54jwpTfPZJAtdWRzBaceuS5wli/FdYd/vs5zF0WgfpVxVCBncxSsXkKRY4JfRm/RAY
	fLUGOSO48IhSbs9HpUJgdRFNrPBmygXnBA4Wi0tqxMZRSJFS4gbDXOHW/aOLYnSEAh1Ak0G63l6
	74uRlzSvw5Ng+ZkHVZFld064ro3gefEzMM4+Zd/TTtO3Jyth0+DG/CztEsY30tgR2Y49WG+ecJl
	BMycxekzRnJNQIMCFgM1+c7lwmAUzZLFdkigcoVaNGlPiC0ycHzGCPB8EZVniIjFdK45p+YcIv+
	5N/YuUco7xU96Ntg8gJr/TVxi4mNLFQceIQ1MFWwRMpHeo1KwGM=
X-Received: by 2002:a05:7300:d507:b0:38a:7bfd:91 with SMTP id 5a478bee46e88-38b182a904amr19624005eec.13.1798256585289;
        Fri, 25 Dec 2026 19:43:05 -0800 (PST)
Received: from t560.lan ([2403:5813:85c0::5a4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2cc2384esm13519776eec.9.2026.12.25.19.43.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:43:04 -0800 (PST)
From: Jason Lewis <jason@dickson.st>
To: linux-bluetooth@vger.kernel.org
Cc: luiz.dentz@gmail.com
Subject: [PATCH BlueZ 2/2] unit/test-ad: Add tests for bt_ad_pattern_match
Date: Sat, 26 Dec 2026 14:42:34 +1100
Message-ID: <20261226034234.509114-2-jason@dickson.st>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261226034234.509114-1-jason@dickson.st>
References: <20261226034234.509114-1-jason@dickson.st>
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

Check patterns for each kind of AD type against the advertising data of
bathroom scales and a BTHome sensor, along with offsets, repeated and
empty fields, and malformed data.

Assisted-by: Claude:claude-opus-5-6
---
 .gitignore     |   1 +
 Makefile.am    |   6 ++
 unit/test-ad.c | 189 +++++++++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 196 insertions(+)
 create mode 100644 unit/test-ad.c

diff --git a/.gitignore b/.gitignore
index c97fb1f23..21fcfdb32 100644
--- a/.gitignore
+++ b/.gitignore
@@ -96,6 +96,7 @@ tools/isotest
 tools/iso-tester
 test/bluezutils.pyc
 unit/test-tester
+unit/test-ad
 unit/test-mainloop
 unit/test-ringbuf
 unit/test-queue
diff --git a/Makefile.am b/Makefile.am
index e7950b69d..fe435bba2 100644
--- a/Makefile.am
+++ b/Makefile.am
@@ -608,6 +608,12 @@ unit_test_eir_SOURCES = unit/test-eir.c src/eir.c src/uuid-helper.c
 unit_test_eir_LDADD = src/libshared-glib.la lib/libbluetooth-internal.la \
 								$(GLIB_LIBS)
 
+unit_tests += unit/test-ad
+
+unit_test_ad_SOURCES = unit/test-ad.c
+unit_test_ad_LDADD = src/libshared-glib.la lib/libbluetooth-internal.la \
+								$(GLIB_LIBS)
+
 unit_tests += unit/test-uuid
 
 unit_test_uuid_SOURCES = unit/test-uuid.c
diff --git a/unit/test-ad.c b/unit/test-ad.c
new file mode 100644
index 000000000..8edffa373
--- /dev/null
+++ b/unit/test-ad.c
@@ -0,0 +1,189 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ *
+ *  BlueZ - Bluetooth protocol stack for Linux
+ *
+ *  Copyright (C) 2026  Jason Lewis <jason@dickson.st>
+ *
+ *
+ */
+
+#ifdef HAVE_CONFIG_H
+#include <config.h>
+#endif
+
+#include <stdbool.h>
+#include <stdint.h>
+#include <stdlib.h>
+
+#include <glib.h>
+
+#include "src/shared/ad.h"
+#include "src/shared/queue.h"
+#include "src/shared/tester.h"
+
+struct test_data {
+	const uint8_t *ad;
+	size_t ad_len;
+	struct bt_ad_pattern pattern;
+	bool match;
+};
+
+/* QN-Scale bathroom scales: complete name, flags, complete UUID16 list */
+static const uint8_t scale_ad[] = {
+	0x09, 0x09, 'Q', 'N', '-', 'S', 'c', 'a', 'l', 'e',
+	0x02, 0x01, 0x06,
+	0x03, 0x03, 0xe0, 0xff,
+};
+
+/* Short name, incomplete UUID lists of every size */
+static const uint8_t uuids_ad[] = {
+	0x03, 0x08, 'Q', 'N',
+	0x05, 0x02, 0x0f, 0x18, 0x0a, 0x18,
+	0x05, 0x04, 0x78, 0x56, 0x34, 0x12,
+	0x11, 0x06, 0x00, 0x01, 0x02, 0x03, 0x04, 0x05, 0x06, 0x07,
+	0x08, 0x09, 0x0a, 0x0b, 0x0c, 0x0d, 0x0e, 0x0f,
+};
+
+/* BTHome v2 service data, UUID32 and UUID128 service data */
+static const uint8_t service_ad[] = {
+	0x06, 0x16, 0xd2, 0xfc, 0x40, 0x01, 0x64,
+	0x06, 0x20, 0x78, 0x56, 0x34, 0x12, 0xaa,
+	0x12, 0x21, 0x00, 0x01, 0x02, 0x03, 0x04, 0x05, 0x06, 0x07,
+	0x08, 0x09, 0x0a, 0x0b, 0x0c, 0x0d, 0x0e, 0x0f, 0xbb,
+};
+
+/* Two fields of the same type */
+static const uint8_t manufacturer_ad[] = {
+	0x05, 0xff, 0x4c, 0x00, 0x12, 0x02,
+	0x04, 0xff, 0xa8, 0x01, 0x55,
+};
+
+/* Length of the last field exceeds the data */
+static const uint8_t truncated_ad[] = {
+	0x02, 0x01, 0x06,
+	0x05, 0x09, 'Q', 'N',
+};
+
+/* Zero length terminates the data early, whatever follows it */
+static const uint8_t terminated_ad[] = {
+	0x02, 0x01, 0x06,
+	0x00,
+	0x09, 0x03, 'Q', 'N',
+	0x03, 0x09, 'Q', 'N',
+};
+
+/* Field without data, followed by a name */
+static const uint8_t empty_field_ad[] = {
+	0x01, 0x0a,
+	0x03, 0x09, 'Q', 'N',
+};
+
+#define PATTERN(_type, _offset, _bytes...) \
+	{ \
+		.type = _type, \
+		.offset = _offset, \
+		.len = sizeof((uint8_t []) { _bytes }), \
+		.data = { _bytes }, \
+	}
+
+#define define_test(name, _ad, _match, _type, _offset, _bytes...) \
+	do { \
+		static const struct test_data data = { \
+			.ad = _ad, \
+			.ad_len = sizeof(_ad), \
+			.pattern = PATTERN(_type, _offset, _bytes), \
+			.match = _match, \
+		}; \
+		tester_add(name, &data, NULL, test_pattern, NULL); \
+	} while (0)
+
+static void test_pattern(const void *user_data)
+{
+	const struct test_data *test = user_data;
+	const struct bt_ad_pattern *p = &test->pattern;
+	struct bt_ad_pattern *other, *pattern, *match;
+	struct queue *patterns;
+
+	/* Patterns are ORed: put one that never matches first */
+	other = bt_ad_pattern_new(BT_AD_URI, 0, p->len, p->data);
+	g_assert(other);
+
+	pattern = bt_ad_pattern_new(p->type, p->offset, p->len, p->data);
+	g_assert(pattern);
+
+	patterns = queue_new();
+	queue_push_tail(patterns, other);
+	queue_push_tail(patterns, pattern);
+
+	match = bt_ad_pattern_match(test->ad, test->ad_len, patterns);
+	g_assert(match == (test->match ? pattern : NULL));
+
+	queue_destroy(patterns, free);
+
+	tester_test_passed();
+}
+
+int main(int argc, char *argv[])
+{
+	tester_init(&argc, &argv);
+
+	define_test("/ad/pattern/flags", scale_ad, true,
+			BT_AD_FLAGS, 0, 0x06);
+	define_test("/ad/pattern/flags-mismatch", scale_ad, false,
+			BT_AD_FLAGS, 0, 0x04);
+	define_test("/ad/pattern/type-absent", scale_ad, false,
+			BT_AD_TX_POWER, 0, 0x06);
+
+	define_test("/ad/pattern/name-complete", scale_ad, true,
+			BT_AD_NAME_COMPLETE, 0,
+			'Q', 'N', '-', 'S', 'c', 'a', 'l', 'e');
+	define_test("/ad/pattern/name-offset", scale_ad, true,
+			BT_AD_NAME_COMPLETE, 3, 'S', 'c', 'a', 'l', 'e');
+	define_test("/ad/pattern/name-too-long", scale_ad, false,
+			BT_AD_NAME_COMPLETE, 3, 'S', 'c', 'a', 'l', 'e', 's');
+	define_test("/ad/pattern/name-next-field", scale_ad, false,
+			BT_AD_NAME_COMPLETE, 3, 'S', 'c', 'a', 'l', 'e', 0x02);
+	define_test("/ad/pattern/name-wrong-type", scale_ad, false,
+			BT_AD_NAME_SHORT, 0, 'Q', 'N');
+	define_test("/ad/pattern/name-short", uuids_ad, true,
+			BT_AD_NAME_SHORT, 0, 'Q', 'N');
+
+	define_test("/ad/pattern/uuid16-all", scale_ad, true,
+			BT_AD_UUID16_ALL, 0, 0xe0, 0xff);
+	define_test("/ad/pattern/uuid16-wrong-type", scale_ad, false,
+			BT_AD_UUID16_SOME, 0, 0xe0, 0xff);
+	define_test("/ad/pattern/uuid16-second", uuids_ad, true,
+			BT_AD_UUID16_SOME, 2, 0x0a, 0x18);
+	define_test("/ad/pattern/uuid32", uuids_ad, true,
+			BT_AD_UUID32_SOME, 0, 0x78, 0x56, 0x34, 0x12);
+	define_test("/ad/pattern/uuid128", uuids_ad, true,
+			BT_AD_UUID128_SOME, 0,
+			0x00, 0x01, 0x02, 0x03, 0x04, 0x05, 0x06, 0x07,
+			0x08, 0x09, 0x0a, 0x0b, 0x0c, 0x0d, 0x0e, 0x0f);
+
+	define_test("/ad/pattern/service-data16-uuid", service_ad, true,
+			BT_AD_SERVICE_DATA16, 0, 0xd2, 0xfc);
+	define_test("/ad/pattern/service-data16-payload", service_ad, true,
+			BT_AD_SERVICE_DATA16, 2, 0x40, 0x01);
+	define_test("/ad/pattern/service-data16-no-uuid", service_ad, false,
+			BT_AD_SERVICE_DATA16, 0, 0x40, 0x01);
+	define_test("/ad/pattern/service-data32", service_ad, true,
+			BT_AD_SERVICE_DATA32, 0, 0x78, 0x56, 0x34, 0x12, 0xaa);
+	define_test("/ad/pattern/service-data128", service_ad, true,
+			BT_AD_SERVICE_DATA128, 14, 0x0e, 0x0f, 0xbb);
+
+	define_test("/ad/pattern/manufacturer-data", manufacturer_ad, true,
+			BT_AD_MANUFACTURER_DATA, 0, 0x4c, 0x00, 0x12);
+	define_test("/ad/pattern/manufacturer-data-second", manufacturer_ad,
+			true, BT_AD_MANUFACTURER_DATA, 0, 0xa8, 0x01, 0x55);
+
+	define_test("/ad/pattern/truncated", truncated_ad, false,
+			BT_AD_NAME_COMPLETE, 0, 'Q', 'N');
+	define_test("/ad/pattern/terminated", terminated_ad, false,
+			BT_AD_NAME_COMPLETE, 0, 'Q', 'N');
+	define_test("/ad/pattern/empty-field", empty_field_ad, true,
+			BT_AD_NAME_COMPLETE, 0, 'Q', 'N');
+
+	return tester_run();
+}
-- 
2.47.3

