Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745681;
	b=bedPz83PhLvJ5BXSp/FzNodz77+yRtmsQ9XgPVKNAx6oBztv8C1OVV/pHNYG/aHN5FtQ
	 kjO52HLynDCxY6fb7ugeT2U4EV/igx84ttYloX/W/0/5A6FJU+t4tQohesKL912Wz7w0U
	 uLTr35bqHU5OUmZjGG5Z33CEB1rAHNzCDYOgaaEDDE9JrRYYQaFrK/1uXPaptuQWLwL0u
	 7blNbx0WEPwfW9KNWJr5959gQgXrLgYoBRU1ehi9Sg+AP/GyrMieyrN0N8qwQKCKkuvIS
	 ty6SlyXmxWhxFbM9Ho/s6j78eHscGa5/38gAhPs4yjwDbr/C/lLCZGecps9t5guDMVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745681;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=jQa2K6beAymBlZmXgQ2l63EvDr1z4PTviCxn8/4a5Yg=;
	b=bCQQmG5hjF0tmq6LgbBYEX+nd2LLnDndPPrthGPm2Ikb8l2+8Yu1Z/eXKanZATH7KyZ/
	 lSqneMpUFxaIG/52grKjwlYFKlN7KXxkjfRcEB/6n8t+QEbeEJTzXZ0s07VXZEoK/KVcW
	 dfh9LVqnHVgkJuf13Dsk5dKtcoMw20Nk4bPYv4d+MSIjj3x64A7zUVxQPyFTWmhCJm1Fn
	 d2SSgLmdNYp9z+m/V6V5NY48F6gre+EbxAVOvMKuVO3qke95E2PZnZVgWFyNUjCUKaWLX
	 l3EwvK4JUrJeWQpWnNxFi/rYgh52BLA7zwGRDgmw7THP3jbqsgFqWw52/IWQae+NLIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y3Pb8zgG;
	arc=none smtp.remote-ip=209.85.221.180
Received: from mail-vk1-f180.google.com (mail-vk1-f180.google.com [209.85.221.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76703606A31D
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 16:01:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76703606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y3Pb8zgG
Received: by mail-vk1-f180.google.com with SMTP id 71dfb90a1353d-5f038c6f3beso10118e0c.0
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 08:01:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796745680; x=1797350480; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jQa2K6beAymBlZmXgQ2l63EvDr1z4PTviCxn8/4a5Yg=;
        b=y3Pb8zgG9ExuqUpcI+S729pKvUneNFEKP7pxPISa6IQzfU41TutX/KuWrVud9kSoy+
         8CiViSFcTNRxMuLGflS2768BqnaKAu2w7uhyVw9glg1t+E4lbVZlGwFZyaogFQT8BM6C
         5yEjYxSir+liK8K24tLBlbRH7yhJgr5OLwCUXP0yXFcLyTn8H0KJ7UZru5g6gJFaRx58
         UST9teFCgo+TeQp17Wu5lhCz05hBaQhgF93bsa8Lp+WYcatBbKNVUAp5LWfFT8ZiGN/v
         aA3c7Fq3P3lOyPnX7ikklTgTmGKygPrD5WqTT3d/FzvvGNvTI3TdIHaJKOX45Yt55iMz
         I0Yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796745680; x=1797350480;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jQa2K6beAymBlZmXgQ2l63EvDr1z4PTviCxn8/4a5Yg=;
        b=bsJxaPHIaH2TN0IsmdecB4zcHuczji4q/bj/QrYM2BReK8luZEZP70ibnDPYwOdxre
         r4robxXBdY+z/tij4A/AAO9XrqVWYnVdDP9bmUs6tqh8hMI/my0OHnmQlH4KzTX0NK55
         y2PvjCAsZ+cArf/SCrG9yoOjStff++7GtL3iUcuemG/ikZSnIwEdEHr862Vnc9SAJIUc
         wdG+t4ErGUp3GIlbBxHMAXpmGRedTs9evyKRUGyinvhdtqx6qpyHNOZWUSFx2UulSkYq
         MLDItbgCZne/4s0jFePWDGFCB7Evdcxd2zOI9yHHSVx5+bMtTDgdE1JKPSTYOIvmOF9v
         Fr7g==
X-Gm-Message-State: AB4q+uGAqhUUgemp2fxDrpeiK7ZOoS2JrvqM/P0vdw5ICRCI58m1DW1C
	VizCw9Hf5EpqhQYawQSQt0sOiCDYjnVdLjsb4nTJTU2L0rYbseE15+v0oKKG60sF
X-Gm-Gg: AZFdTZcU2P3hSnO3lR9ImPzVY4gdH0uwFv9CissbPr0PJJvtCKbuFB5WSB0Lve/ncTK
	yT3hFjsp8vtZ1XARPJApcBcQGIoa4HPDLPOiKCWyx3HXoKJ5zWCq59OU9ADxG1SlvkLxqkU4kDl
	dUHuuufivGREt3T89piDB0CfQNCKTmsJCIHu17ahQ8cECPUfaVLF7JDQSVN+bIx0FuSjmGoZKko
	Q6Tg3isJMtseLREmSMcRTH+MgN9fbq6cuPlZ8Rd9wtZLkGmm9t1rC8mwbhxfjJXTfNn8AjJlppF
	ef8kCxAn8iwiRV0SeN3i5p3djdXGIXvB+rVNl9qgVtBwP64y4cxIjznhDLWd9n0WMK6d7UHGFO9
	FYDIIQ3Y6s9ES906HNJVpBjWjTeAtJTwSlNBQJq2RJ0IQNHnY0SgVLp1pA0L0R1cVMaGanDjTMQ
	yRwTFE5j/aUwhWzYGF8Vj0k1TvRiNrE/WjsDfX6O9P1uqqDaKywgpzWNv3xqbCebgAIBwo/IkLt
	bnDMn/SoI3JzWQl8fcPHXdCITUbFLJV5QlNNjz+3jtmvI1cpKwii6nwLqo/ExqHUs9yD2npnRJ8
	Pk2VnC78JIUT7nswvFztFUyWjW3cAbXelFFYWSCDuBdHWH2F4+9E2nqGnrOAYgqke63OXJqzf58
	wSg1WCvGVHRfYjmCGVHksmbHKmkDsKhiXEV2WFAN5wEgNPZr6Me7IP8I=
X-Received: by 2002:a05:6122:130d:b0:5f0:452a:7a14 with SMTP id 71dfb90a1353d-5f0452a7edcmr3767990e0c.9.1796745679990;
        Tue, 08 Dec 2026 08:01:19 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-99f22db0418sm6893830241.4.2026.12.08.08.01.19
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:01:19 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 1/3] device: Add btd_device_get_conn_params
Date: Tue,  8 Dec 2026 11:01:08 -0500
Message-ID: <20261208160110.2561649-1-luiz.dentz@gmail.com>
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

Allow profiles to read the LE connection parameters tracked by the
bearer and add a conn_params_changed profile callback so they can react
to changes reported by MGMT_EV_CONN_SUBRATE.

Assisted-by: OpenCode:claude-opus-5.5
---
 src/bearer.c  | 22 ++++++++++++++++++++++
 src/bearer.h  |  3 +++
 src/device.c  | 18 ++++++++++++++++++
 src/device.h  |  3 +++
 src/profile.h |  3 +++
 5 files changed, 49 insertions(+)

diff --git a/src/bearer.c b/src/bearer.c
index 154e132aea8e..a0324c12dbd1 100644
--- a/src/bearer.c
+++ b/src/bearer.c
@@ -675,6 +675,28 @@ void btd_bearer_conn_params(struct btd_bearer *bearer, uint32_t interval,
 	}
 }
 
+bool btd_bearer_get_conn_params(struct btd_bearer *bearer, uint32_t *interval,
+				uint16_t *latency, uint16_t *supv_timeout,
+				uint16_t *subrate)
+{
+	if (!bearer || !bearer->conn_params)
+		return false;
+
+	if (interval)
+		*interval = bearer->interval;
+
+	if (latency)
+		*latency = bearer->latency;
+
+	if (supv_timeout)
+		*supv_timeout = bearer->supv_timeout;
+
+	if (subrate)
+		*subrate = bearer->subrate;
+
+	return true;
+}
+
 static void bearer_clear_conn_params(struct btd_bearer *bearer)
 {
 	if (!bearer->conn_params)
diff --git a/src/bearer.h b/src/bearer.h
index 26530c11a971..99c93fd9f7a0 100644
--- a/src/bearer.h
+++ b/src/bearer.h
@@ -22,5 +22,8 @@ void btd_bearer_connectable(struct btd_bearer *bearer);
 void btd_bearer_conn_params(struct btd_bearer *bearer, uint32_t interval,
 				uint16_t latency, uint16_t supv_timeout,
 				uint16_t subrate);
+bool btd_bearer_get_conn_params(struct btd_bearer *bearer, uint32_t *interval,
+				uint16_t *latency, uint16_t *supv_timeout,
+				uint16_t *subrate);
 void btd_bearer_connected(struct btd_bearer *bearer, int err);
 void btd_bearer_disconnected(struct btd_bearer *bearer, uint8_t reason);
diff --git a/src/device.c b/src/device.c
index 720b4af69921..1888ace9fd28 100644
--- a/src/device.c
+++ b/src/device.c
@@ -8544,8 +8544,26 @@ void device_set_le_conn_params(struct btd_device *device, uint32_t interval,
 				uint16_t latency, uint16_t supv_timeout,
 				uint16_t subrate)
 {
+	GSList *l;
+
 	btd_bearer_conn_params(device->le, interval, latency, supv_timeout,
 								subrate);
+
+	for (l = device->services; l; l = l->next) {
+		struct btd_service *service = l->data;
+		struct btd_profile *profile = btd_service_get_profile(service);
+
+		if (profile && profile->conn_params_changed)
+			profile->conn_params_changed(service);
+	}
+}
+
+bool btd_device_get_conn_params(struct btd_device *device, uint32_t *interval,
+				uint16_t *latency, uint16_t *supv_timeout,
+				uint16_t *subrate)
+{
+	return btd_bearer_get_conn_params(device->le, interval, latency,
+						supv_timeout, subrate);
 }
 
 void btd_device_foreach_service_data(struct btd_device *dev, bt_ad_func_t func,
diff --git a/src/device.h b/src/device.h
index 4527c16d1f5b..f6f691b8e260 100644
--- a/src/device.h
+++ b/src/device.h
@@ -255,6 +255,9 @@ void btd_device_set_conn_param(struct btd_device *device, uint16_t min_interval,
 void device_set_le_conn_params(struct btd_device *device, uint32_t interval,
 				uint16_t latency, uint16_t supv_timeout,
 				uint16_t subrate);
+bool btd_device_get_conn_params(struct btd_device *device, uint32_t *interval,
+				uint16_t *latency, uint16_t *supv_timeout,
+				uint16_t *subrate);
 void btd_device_foreach_service_data(struct btd_device *dev,
 					bt_device_ad_func_t func,
 					void *data);
diff --git a/src/profile.h b/src/profile.h
index 270f09ea2b96..941dd2f54993 100644
--- a/src/profile.h
+++ b/src/profile.h
@@ -75,6 +75,9 @@ struct btd_profile {
 
 	int (*accept) (struct btd_service *service);
 
+	/* Called when the LE connection parameters of the device change */
+	void (*conn_params_changed) (struct btd_service *service);
+
 	int (*adapter_probe) (struct btd_profile *p,
 						struct btd_adapter *adapter);
 	void (*adapter_remove) (struct btd_profile *p,
-- 
2.56.1

