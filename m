Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747190;
	b=MRKnqUCTVErBWtv7k+SHGq9nwR5PoU+NB0E1nIEGsyrc/7Gdvw9OqP4ecJQMtnrpPWHR
	 HDx3h/gf3mjlR8a9mwLuIn8E5xzHORvknHEyMQWCT3iYytZbQPbMjOTOM/HLmrwrjf9m1
	 H6g0hro3+YVFIHfIEahHTh/LlFOt5F+orgLKqctlw0EyebudFX18soDvRIEzy+eKSz378
	 dWMaUzQ4JQdsjOTdK2Uq+GoMz4QOJpWN49FlsNm1d8NOSn77iqejc0DtoUlzHQqF4Rdk3
	 xErQUJ3nXVjlcxhD4PbM9iOUaELqHtMYuIzfoMdWRUk/HMC9Xncr12tAz/YYUZ35/jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747190;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3Mc+pspz56B1x6j45mfo0+RHsH0hyLAtTzn6DwlsjR8=;
	b=YreEETmPaCyDBiJFcE1JmuWA8/4C3UnVkPr7VYws/3cIkn0iW7xzl04CzDhTLpc2EPGh
	 KlJ1K1gYwU/wacDtIpMch1Q1YpvQVp3LuOq2OeOn/2YLo1H26kD/Ao5eZ0QpShHYpH0xp
	 uHmha1VDcKUZriBHbZ+Ql27y5mDi1HgpGYQytzpf570BgUmrPgTjSZQ8nENkRKMKD6Jj2
	 mhgbE2nB9xuAFl1CJ8S3ODJx2eyJGSrTrjiTMOez6TeRzPHt0kZQGua2bPhvNKnI87Az1
	 XCwZBvj+xvQWYOfuItuww16kdllXUXDXB1y4uSVapfqfHAFRqIHBu6lE22GtTAzGm7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YcCzio0W;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA126606A69B
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 16:26:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA126606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YcCzio0W
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38431138772so6697296eec.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 08:26:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796747185; x=1797351985; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3Mc+pspz56B1x6j45mfo0+RHsH0hyLAtTzn6DwlsjR8=;
        b=YcCzio0WHrDmAskOtk9T9eUDUcuBrhMUrU9NFE/ag85I7Hla6zjAfYAP8hDOa2Mcbo
         PzaM+SJyOnvxsqOuIKFfI2lppXpS2FkXPuD12Vg7fGvFB4sYsmk0KbMgjMZHrvGzDawK
         +4edsPAerlZQ4Nn6N7zfrczfL49w0O7iSS7GoBMgrE7417yNm6nqOnG+UAPb7xkMtzBL
         5WxZsnkUPNp6zdtIoKNKfsLIEEQwzXHbx5btQw/PyFlkK6nD7Km799IEALZguJzc8cZl
         GB5q1Zd4BUpzcKLDj97C5VOn9JZ5H05wlXGqcHGaZRbTQmHivlgTHaPhJC9MJIRxU5cl
         m13w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747185; x=1797351985;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3Mc+pspz56B1x6j45mfo0+RHsH0hyLAtTzn6DwlsjR8=;
        b=xhvMMHp6ctP4vm7LXD5KV3Tl31Gd2O9hJiibLqmcD0p1Vyen5YCQfbN4SgEy+xAPzU
         nk3YwLH/4ok7Xl4ypvArCJ37aL8n/ZFSzCkk8UFjpjdPkgoaCPFFKvUKfIVjwKRRaweE
         hgn1uOq1FQIYsm49WBdVWAJhsXPDeC/O70boce6pqi8m675Z7SB5uWurKEQ9ws0y03lU
         9fRV6p0tmE1T80bXDYBLM15mdxsOCEBjy5B+khilje6wWrxVqEtDP0471wlDOTqUkhYV
         sscsgT2lzQLgp2SxMWQjc6yd89M2179rz4IZGaIuy/I6efYweFPvYQKpuBopz0gw9FsK
         JxAw==
X-Gm-Message-State: AB4q+uEuygWS2mRmNDrGup3TImt/PmNzcghTlNsN2DEgGrKu0d3jhSIa
	R/Ahjsos0XLvmz8lPs7baQX4iwQhN35FoP+vnSqhjpjeLE7smOTvU2ietQzpCbce
X-Gm-Gg: AZFdTZfnaShv7vQAEdyWAhfLSnxRyZSuqHoPAKmWHnQnYiRCNY5la3UYXxe1as3o/68
	17wAw6CUyseUOPgjVwNPe7fiDpScZIlt2lyfESg2XEOzycJd8oxsdGx6UX/EDl7fw4K1g5P/4tX
	ji0o3et2xIt8ARFRHS+rFyVZ3/d0vwcREH64aGX93TR9/ONi7ewlw5ctJ7w292CCjn8GZtkQhXE
	ztef5tgZfUdnBoL9DGl0AvaKbyAoeMzRLYpa7NwhgrJ69aBSe1vEdZM29f9pfqlfMjIlOjkKwZ2
	bSbF8b0+8JT++IWyOH9VFehEhtFO/FvmZYWgZ9YQCg+clYZlKEBjAgc3fOKXvzrj8j/oFyHfg7O
	O44Cr93lxcmm9jgXQKioTkQ6rj+8wzOTOCGz5Hnp2MoAWd/fqnl40MXpeQuG+Wy3msclrcuXJ0G
	Xtx2eoKRcdpF6/ShHdlmLlwOLIXah8PHHs9R81MEFdKn8R1Fxwz/fwfKEIBSfzlGMN47TuoRQ+f
	d7kHYkIYaid4eWRYB06pTLdPYQKo6VhyNW3EBNbYDVrw2Z2pXAhEXqJjGEGXOw471ewsFlyDDsB
	/FcFSdt6WkzJ77cmccIiebmicMBJ2iSoG8FzZuzwFy20/GO2cG6TU3I5U8Y4dpgHIIxUsAwuWSN
	IpttNylAXXxdrBJPWfvN7
X-Received: by 2002:a05:7300:b08f:b0:387:4b48:637c with SMTP id 5a478bee46e88-389bc5ab929mr7727eec.8.1796747184500;
        Tue, 08 Dec 2026 08:26:24 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207ac8csm60782010eec.2.2026.12.08.08.26.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:26:23 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Weihong Guan <weihong.guan@gmail.com>
Subject: [PATCH BlueZ v2 1/2] adapter: Record the flags a Set Device Flags request sent
Date: Tue,  8 Dec 2026 16:26:02 +0000
Message-ID: <20261208162603.1275131-2-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261204164201.865006-1-weihong.guan@gmail.com>
References: <20261204164201.865006-1-weihong.guan@gmail.com>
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

Each completion of Set Device Flags recorded the device's pending flags
as its current flags, and cleared the pending flags with them. When two
requests are in flight, each sent with the flags pending before it, the
second has replaced the pending flags by the time the first completes:
the first completion then records the second's flags and clears them, and
the second records none, although the kernel holds them.

Keep the flags each request sent with it, and record those when it
completes. The callers' completions keep their failure handling.

Assisted-by: Claude:claude-opus-5.5
---
 src/adapter.c | 63 +++++++++++++++++++++++++++++++++++++++------------
 src/device.c  | 23 +------------------
 2 files changed, 50 insertions(+), 36 deletions(-)

diff --git a/src/adapter.c b/src/adapter.c
index 7bdabf9..5bd56a5 100644
--- a/src/adapter.c
+++ b/src/adapter.c
@@ -5991,22 +5991,12 @@ static void set_device_privacy_complete(uint8_t status, uint16_t length,
 					 const void *param, void *user_data)
 {
 	struct btd_device *dev = user_data;
-	const struct mgmt_rp_set_device_flags *rp = param;
 
 	if (status != MGMT_STATUS_SUCCESS) {
 		error("Set device flags return status: %s",
 					mgmt_errstr(status));
 		btd_device_set_pending_flags(dev, 0);
-		return;
 	}
-
-	if (length < sizeof(*rp)) {
-		error("Too small Set Device Flags complete event: %d", length);
-		return;
-	}
-
-	btd_device_flags_changed(dev, btd_device_get_supported_flags(dev),
-					btd_device_get_pending_flags(dev));
 }
 
 static void add_device_complete(uint8_t status, uint16_t length,
@@ -6112,10 +6102,44 @@ void adapter_auto_connect_add(struct btd_adapter *adapter,
 	adapter->connect_list = g_slist_append(adapter->connect_list, device);
 }
 
+struct set_device_flags_data {
+	struct btd_device *device;
+	uint32_t flags;
+	mgmt_request_func_t func;
+	void *user_data;
+};
+
+/* Record the flags this request sent, not the device's pending flags: a
+ * later request may be in flight already and have replaced them, and the
+ * first completion would then clear them for the later one.
+ */
+static void set_device_flags_complete(uint8_t status, uint16_t length,
+					const void *param, void *user_data)
+{
+	struct set_device_flags_data *data = user_data;
+	const struct mgmt_rp_set_device_flags *rp = param;
+
+	if (status == MGMT_STATUS_SUCCESS) {
+		if (length < sizeof(*rp)) {
+			error("Too small Set Device Flags complete event: %d",
+								length);
+			return;
+		}
+
+		btd_device_flags_changed(data->device,
+				btd_device_get_supported_flags(data->device),
+				data->flags);
+	}
+
+	if (data->func)
+		data->func(status, length, param, data->user_data);
+}
+
 int adapter_set_device_flags(struct btd_adapter *adapter,
 				struct btd_device *device, uint32_t flags,
 				mgmt_request_func_t func, void *user_data)
 {
+	struct set_device_flags_data *data;
 	struct mgmt_cp_set_device_flags cp;
 	uint32_t current = btd_device_get_current_flags(device);
 	uint32_t supported = btd_device_get_supported_flags(device);
@@ -6152,12 +6176,23 @@ int adapter_set_device_flags(struct btd_adapter *adapter,
 	cp.addr.type = bdaddr_type;
 	cp.current_flags = cpu_to_le32(flags);
 
+	data = new0(struct set_device_flags_data, 1);
+	data->device = device;
+	data->flags = flags;
+	data->func = func;
+	data->user_data = user_data;
+
 	id = mgmt_send(adapter->mgmt, MGMT_OP_SET_DEVICE_FLAGS, adapter->dev_id,
-			  sizeof(cp), &cp, func, user_data, NULL);
-	if (id != 0)
-		btd_device_set_pending_flags(device, flags);
+			  sizeof(cp), &cp, set_device_flags_complete, data,
+			  free);
+	if (id == 0) {
+		free(data);
+		return -EBUSY;
+	}
 
-	return id == 0 ? -EBUSY : 0;
+	btd_device_set_pending_flags(device, flags);
+
+	return 0;
 }
 
 static void device_flags_changed_callback(uint16_t index, uint16_t length,
diff --git a/src/device.c b/src/device.c
index 720b4af..7029769 100644
--- a/src/device.c
+++ b/src/device.c
@@ -1704,7 +1704,6 @@ static void device_set_wake_allowed_complete(struct btd_device *device)
 static void set_wake_allowed_complete(uint8_t status, uint16_t length,
 					 const void *param, void *user_data)
 {
-	const struct mgmt_rp_set_device_flags *rp = param;
 	struct btd_device *dev = user_data;
 
 	if (status != MGMT_STATUS_SUCCESS) {
@@ -1718,15 +1717,7 @@ static void set_wake_allowed_complete(uint8_t status, uint16_t length,
 		}
 		dev->pending_wake_allowed = FALSE;
 		dev->pending_flags = 0;
-		return;
-	}
-
-	if (length < sizeof(*rp)) {
-		error("Too small Set Device Flags complete event: %d", length);
-		return;
 	}
-
-	btd_device_flags_changed(dev, dev->supported_flags, dev->pending_flags);
 }
 
 void device_set_wake_allowed(struct btd_device *device, bool wake_allowed,
@@ -1764,21 +1755,9 @@ void device_set_wake_allowed(struct btd_device *device, bool wake_allowed,
 static void set_past_complete(uint8_t status, uint16_t length,
 					 const void *param, void *user_data)
 {
-	const struct mgmt_rp_set_device_flags *rp = param;
-	struct btd_device *dev = user_data;
-
-	if (status != MGMT_STATUS_SUCCESS) {
+	if (status != MGMT_STATUS_SUCCESS)
 		error("Set device flags return status: %s",
 					mgmt_errstr(status));
-		return;
-	}
-
-	if (length < sizeof(*rp)) {
-		error("Too small Set Device Flags complete event: %d", length);
-		return;
-	}
-
-	btd_device_flags_changed(dev, dev->supported_flags, dev->pending_flags);
 }
 
 void device_set_past_support(struct btd_device *device, bool value)
-- 
2.47.3

