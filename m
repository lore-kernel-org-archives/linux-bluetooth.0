Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673269;
	b=0IYqnOojUn1ii+HGOdMQDZzZPUWB9qKbmU0PAZsQ1HUKg5xBv8XX1in90Kz/zorYmgPZ
	 lxCIeQYzAymEIwOKqKVL5hMpTLCLLNF++UfAZmNUy04mhdOk60bzhX1JQvOBndzfPPQme
	 +/0LC4YWVNR9JYGD2EY9Wmdh7KKMERJMTOEl+PW7/CYntg2PQaA2Xzv6G3f3tIGZzR7sd
	 8L3bqbPLLVYb35aNAKu647GUGOi3jdh8LJB0WbxK5KAhOLNgwk5EtDWTOaHWWpO+Nv3IX
	 QlArELXVOoROStA8GBCw+2s2kyND+d3/0/2zwzaeY+os/otZLF80+ymQX+XwQguN32w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673269;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jQa2K6beAymBlZmXgQ2l63EvDr1z4PTviCxn8/4a5Yg=;
	b=OMYud2DRvdziyg1GqaSzhO7h4j11JymB0ViWaf+2CibGIuVERIz6JNJHp2uDFp+ImBpR
	 pYGlMsK4c/TPmEZbFohPUX3fB8c8nQexh4fz975EsGFSvnkjyKpWRGoRevkYgnDjUgUn/
	 HrYkYY2sO265cKv3vy8HqQDBDlfiRgPpW9HU2OE5QbTJl8AKBrTMp9teaor6UskYXICwf
	 YGhjZ3hvsr0n+MuysM2Zzb5geYpL80jQJ8YM1ZG2q6PIv5jw9GSbOC25ctdX8ljMH9eXo
	 R1Fsld1vR/4ZRG9VtqKOs197UXptoVrNJWIfuV6DQl/6x5xN+8sPUi3tqmDsEI5SqwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K507c7zZ;
	arc=none smtp.remote-ip=209.85.222.43
Received: from mail-ua1-f43.google.com (mail-ua1-f43.google.com [209.85.222.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21E2B606A330
	for <linux-bluetooth@vger.kernel.org>; Mon,  7 Dec 2026 19:54:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21E2B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K507c7zZ
Received: by mail-ua1-f43.google.com with SMTP id a1e0cc1a2514c-9906870a9baso16224241.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 07 Dec 2026 11:54:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796673268; x=1797278068; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jQa2K6beAymBlZmXgQ2l63EvDr1z4PTviCxn8/4a5Yg=;
        b=K507c7zZnugHT3r8kMSFVOB5jjyGZTb+5dB6uSK4iHyTm92otqB/BcYTZ/S3t16THl
         apLLCQZ586RgZirTjjNdChL5NrNF+jT9XOLIi30kK6hQVGbwDQUNQHnP5uXO42h0nepj
         yPmXIShMPjcfLz3c9bOC1KDaHUvwjDvd2dHilTtMGZ3zHlVqLE0ebg18RgNZ+rmDR0Fd
         gvacDsltfABASZ66eO08/nq8xn/10XhuewuT3rlgzXX+0yudj8/AAdLYSGkR64Frx9kl
         SuLOpDuJo92syE002LW8r2gQzIyKKRaCGCPwbKVQc3XjZkQTRH2PjB6YDqZsZirrh/M0
         3Iwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796673268; x=1797278068;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=jQa2K6beAymBlZmXgQ2l63EvDr1z4PTviCxn8/4a5Yg=;
        b=Ozhjul5kPLLVO4arkTinIECvxT9gNYJpEFzEJhyX4aJpGugFrTnfofiiEC9AaHi+4Z
         jfUj3u2w56BgrPeFBEVQHd9wDKc87QQDfG/WjMCKwtLW6KD5dzjVdlurVUvILHts2S4O
         fLop3YPd4cSG7xDlofbM7mcro0Khga1759gkH52gN/mS1W2Ou3eLUJRqafr9aXN62Zs4
         TfCgPEeq3P8Z/6YOObYJsRaJAgIEmMPcUhbYzYa6Xq67vxoqZyFlM5HsbLmAnHHrgDrl
         OjSjJgmB99PCsJre4ZvGiRFpyHTXW1nekd0CXr8xayBnWo112TsbOx4PWGKwZxtunqaE
         CPUg==
X-Gm-Message-State: AB4q+uG1FrTcYpSMI77OCOUIJ3KwWfdzJsvpvlj8aFadF/Zutg5ETnIA
	2eDX25dvRy54Xgo6fM9KvC4AAPs/DRkSIs6IQlVxnzKHflF6Ul01z//G2lUBW1QyOLU=
X-Gm-Gg: AZFdTZedFyeWRnb9d6XRqMMQVOxTONvWnReSi+UYgLXw7nHZDxjoxPGAl0kO+vhIX3j
	wIwVIc1wldVpthYafJjavWrfYtr1bHghhQO0yBhJfaTSfJPGDAPHlJOEDxydkDD5LPX2R5MJReL
	pabvVZ2lQe9minvC3zPJRpLebmXA+udIkEh9kt+/dfMcnpV3p6LUhrfzfIw8vMGet4COiSJDhh4
	k3SRDCwXwgPTzJb7dBoFvjV8w1CWoXtqgYqPWrA4Q5A4tkMisoo9MlAvy/bsbDzOFroCKbr/drS
	KRCOKxG0Ji79uQyhCOkU3w7qxGL567MyOW0A9mGDcJgOHiQo/kXotuFTlmcY6w854qDF0i/Ides
	I6wyOdYzHZBe8hDCVV+C1wa48bGwaHS+06pSpUUU8Ka9xoMj2m86b/l22FmLgtwqr85d2v66vVd
	V+rU4hvbDvSfX1+4w/JHPo3E+9iTnGxsxshXgqKeddEigltOOIby2GutjTCVVZ1qHiDUuRc+tr8
	fW+RL4fw5JZHPn0TEXgQ+Q+sRYQpDUFWNIukhre+ksQOJ2sHXxcSQGmBQsdEWq9aVx0y6oOMypL
	0V1hVpnKShFTtR9oSoMtI488/C6HOR7cpVze3UNSgpuHmc/8ODapff8mq5chmINTNwX7R0dHPhY
	RFnACtP6qecPpWunq1H0xldhL1Pg0bJ8AmiD1jF5bVltjbWbZ1oAbF+t0OyUeJry+CYbhTuSI+8
	J+
X-Received: by 2002:a05:6122:1c8c:b0:5f0:4596:8a26 with SMTP id 71dfb90a1353d-5f045969197mr1643100e0c.13.1796673268108;
        Mon, 07 Dec 2026 11:54:28 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f03fbbaf79sm1352057e0c.7.2026.12.07.11.54.27
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:54:27 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v1 2/5] device: Add btd_device_get_conn_params
Date: Mon,  7 Dec 2026 14:54:14 -0500
Message-ID: <20261207195417.2245741-2-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207195417.2245741-1-luiz.dentz@gmail.com>
References: <20261207195417.2245741-1-luiz.dentz@gmail.com>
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

