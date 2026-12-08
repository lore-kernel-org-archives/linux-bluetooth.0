Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746850;
	b=g/m2uDYRHYWzG4OmTxX3AYwKL+azIcg99cUhvnJTh55eRd8BFWkPH1XHOhUReKxJuiH6
	 AxzoR9DKaJym9uMlrFnmnKAaDOGfQ44lo9EVfF9oEIChzNV/9pZbNZXAWR/sapSKEaXHH
	 8P7Vec9wuO+FMRG1RhNE9MKAjxUJeIywqaTTq3dtLDFn+hpZoCRkJr254BaaLtMSacmFq
	 lUpi3B3gLgmnFoeNyfOcDfkrsuIjX0JxBh8ueo98W4/Vrj3RFFP6xGB20/73gPDtGBRm/
	 FjhNvN/qP9NVo/f13GIPJ+FVYDXr3ZXPiThvRn+Uh9UHiT3C35W3k83uPuzckdS44mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746850;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AbHni1NydVXcy91ulCrv2N2WFIlO3KKpy5pWDNKMqlo=;
	b=S21aPvRDbKvec20+pYhA85GPV1PS+Q0M5p4j6TP+9gA+mSIzaHR5V0JehcpQ9ob3ZXzV
	 o+hJJR79WrayF43aGtjvIW7e+eTx19VcAT2SubxJvWG+J57AYXtPXGLZS6vJXm9i9ukYo
	 EHFTvLTyFy/qLsz0cEN2xqvYuT6bKiEuA7GcgUaw2m4vwkgmR5jFN/B80jZk3VxODLfp8
	 Q5EcjEsH6K4pGXvmjD7sLkQOYznSWwQFhj34KCkQ/kfWQUG/k8xBdTf39AbWNA9tLh99e
	 MqcrQPNLDHLzd3uQGk0wEKZFq1LBJM1TuYtWM7r3D77R36/8M5+SHwjpiBe8L8d7sdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=streamunlimited.com;
	spf=pass smtp.mailfrom=streamunlimited.com;
	dkim=pass header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=P3XdfNhb;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2B4A606A32F
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 16:20:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2B4A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=P3XdfNhb
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-48e47347279so18739f8f.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 08:20:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=streamunlimited.com; s=google; t=1796746848; x=1797351648; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AbHni1NydVXcy91ulCrv2N2WFIlO3KKpy5pWDNKMqlo=;
        b=P3XdfNhbsbA806k2pQ/azQi7wWY/wcYN9fnaJh7/LeZPY2/x/eEnPYbavR8jnRTg0c
         CMeorJmxxf1IgcLLgqB4aEhMO3YzwAlp/V+aSO6ivqN1KFHn/s4xizclX724pquLcI60
         X2TfRtq+ItHb5siumBOIf75M/xdnyAN596drw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796746848; x=1797351648;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AbHni1NydVXcy91ulCrv2N2WFIlO3KKpy5pWDNKMqlo=;
        b=x2/kfuyp5rnP4bxAJrSq7TwSCKHd4Rg4E/VqWsdxYcOGI/cdV4/EVeMS1LCnV41DA6
         PvLIy92qXYWhJ3hGvzWQoOZ/Caz6wAT66pMcg5I/cx+qxdnXuenWbLErc3+xT4F1/fmA
         gszeAajiXcUEUdVMO3cb1TKPsAQYruaNg2kMgvTeZz2AXqRFw/dxpfZqnGrVebF+uRQ+
         nzSE+MjvhMCL1IjIcLbsBvDAJs6klZNeiNXqhP+W6R2bE0bxWwO8gvjw5Mf+R0ZFP/b2
         e+ASTBQjx8kwKO7ID7D8BWtvQGZcjzSX/Ys7qr8jqYXLm7mrrKiVZOYZV0zNmZC/L1fK
         ozfw==
X-Gm-Message-State: APuU4Z+vsH2K+tVJw2HKjpU///gBgpM6Zg06Timd0aIBJjZve6T45pQG
	3XR0uWv8wZke8jlsrIramNvdf2IX+sObFUB6a70QvVOcZVc0XQDbJB64JtD/KWAzSEotg0cdC6I
	MSqJ0R+I=
X-Gm-Gg: AZFdTZfrUAh13sJ/cvon9uAwUYgBLRDACZE5KF2ckNYVPqf4X2p/qh1TSqI0Yhox+zU
	RP15hivArOrgDnDSGHqPteF0G3j0W3oYQwONDDl8oFPO+IWTxGF3v3n0fgm6t8NrWckVdPg9Jir
	0NTQgg6/4ggkTqGbuSYc7RObwhXoXpAtpuZOyvoZy2V6sjZdX0f59KJu+8aTQHfSEH/9tlNQxmH
	oKP5qlOsD/rlheC2otoF5FIieu4hlyzJqld0zr3F3FCln1e0H2D2lsH+5KUV/G5g6o9Xp8t05M2
	EoRKLZbX6YcxltMeoInBvl93aW1rGFYwyhv6lS1FmrDonjX7Uk6lG2v7QcEfum6g8Zn0JurmUGl
	gcZx6/XDxBjyzgPx3FR/eQfTKeQ62LbqzsA+DP+wH43IFpV+NrscOqmoQ0eyNawaVR6dHXYkoxN
	6g7Mm/ukU5C1oBsoc8QEnLgMBGf3iw8ki2zzs26lTs+9Bm8p+aLih3sCiEOW+yuZIzyYOloKX0a
	eTjR+W8onlHa8AMt0H8CLzYTXvRU8pugnAuFIw6vwaLboYSjYMHNsQZLJDwdKxWL0C0D01dGWxR
	ZeckSysP/M7giyrAdw/rkk1xz09Sz+uskwEHzLZIH6aHTLU6cw==
X-Received: by 2002:a05:600c:848d:b0:4bb:6947:3e1d with SMTP id 5b1f17b1804b1-4bbeb8eb88amr248972425e9.20.1796746848385;
        Tue, 08 Dec 2026 08:20:48 -0800 (PST)
Received: from SMI-ubuntu.sueba ([2a01:390:0:101:924f:33dc:c6ff:1792])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c01020sm77613095e9.15.2026.12.08.08.20.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:20:48 -0800 (PST)
From: Simon Mikuda <simon.mikuda@streamunlimited.com>
To: linux-bluetooth@vger.kernel.org
Cc: Simon Mikuda <simon.mikuda@streamunlimited.com>
Subject: [PATCH BlueZ v4 3/4] audio/transport: Add Mute property
Date: Tue,  8 Dec 2026 17:20:37 +0100
Message-ID: <20261208162039.2591293-3-simon.mikuda@streamunlimited.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208162039.2591293-1-simon.mikuda@streamunlimited.com>
References: <20261208162039.2591293-1-simon.mikuda@streamunlimited.com>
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

Add Mute to BAP unicast transports that have a VCP session, read and
written through VCP like Volume. A2DP transports don't get it: AVRCP
has no mute.

Assisted-by: Claude:claude-opus-5-5
---
 profiles/audio/transport.c | 93 ++++++++++++++++++++++++++++++++++++++
 profiles/audio/vcp.c       | 20 ++++++++
 profiles/audio/vcp.h       | 12 +++++
 3 files changed, 125 insertions(+)

diff --git a/profiles/audio/transport.c b/profiles/audio/transport.c
index 77bc5929d..34d8678b6 100644
--- a/profiles/audio/transport.c
+++ b/profiles/audio/transport.c
@@ -1278,6 +1278,64 @@ static void set_volume(const GDBusPropertyTable *property,
 	g_dbus_pending_property_success(id);
 }
 
+static int transport_bap_get_mute(struct media_transport *transport);
+static int transport_bap_set_mute(struct media_transport *transport,
+								bool mute);
+
+static gboolean mute_exists(const GDBusPropertyTable *property, void *data)
+{
+	struct media_transport *transport = data;
+
+	return transport_bap_get_mute(transport) >= 0;
+}
+
+static gboolean get_mute(const GDBusPropertyTable *property,
+					DBusMessageIter *iter, void *data)
+{
+	struct media_transport *transport = data;
+	dbus_bool_t mute;
+	int ret;
+
+	ret = transport_bap_get_mute(transport);
+	if (ret < 0)
+		return FALSE;
+
+	mute = ret;
+
+	dbus_message_iter_append_basic(iter, DBUS_TYPE_BOOLEAN, &mute);
+
+	return TRUE;
+}
+
+static void set_mute(const GDBusPropertyTable *property,
+			DBusMessageIter *iter, GDBusPendingPropertySet id,
+			void *data)
+{
+	struct media_transport *transport = data;
+	dbus_bool_t mute;
+	int err;
+
+	if (dbus_message_iter_get_arg_type(iter) != DBUS_TYPE_BOOLEAN) {
+		g_dbus_pending_property_error(id,
+				ERROR_INTERFACE ".InvalidArguments",
+				"Expected BOOLEAN");
+		return;
+	}
+
+	dbus_message_iter_get_basic(iter, &mute);
+
+	err = transport_bap_set_mute(transport, mute);
+	if (err) {
+		error("Unable to set mute: %s (%d)", strerror(-err), err);
+		g_dbus_pending_property_error(id, ERROR_INTERFACE ".Failed",
+						"Internal error %s (%d)",
+						strerror(-err), err);
+		return;
+	}
+
+	g_dbus_pending_property_success(id);
+}
+
 static gboolean endpoint_exists(const GDBusPropertyTable *property, void *data)
 {
 	struct media_transport *transport = data;
@@ -1631,6 +1689,7 @@ static const GDBusPropertyTable transport_bap_uc_properties[] = {
 	{ "Metadata", "ay", get_metadata, set_metadata },
 	{ "Links", "ao", get_links, NULL, links_exists },
 	{ "Volume", "q", get_volume, set_volume, volume_exists },
+	{ "Mute", "b", get_mute, set_mute, mute_exists },
 	{ }
 };
 
@@ -1646,6 +1705,7 @@ static const GDBusPropertyTable transport_bap_uc_test_properties[] = {
 	{ "Metadata", "ay", get_metadata, set_metadata },
 	{ "Links", "ao", get_links, NULL, links_exists },
 	{ "Volume", "q", get_volume, set_volume, volume_exists },
+	{ "Mute", "b", get_mute, set_mute, mute_exists },
 	{ "Desynchronized", "b", get_desync, set_desync, links_exists},
 	{ }
 };
@@ -2631,6 +2691,22 @@ static int transport_bap_set_volume(struct media_transport *transport,
 		return -ENOTSUP; /* TODO: MICP */
 }
 
+static int transport_bap_get_mute(struct media_transport *transport)
+{
+	if (transport_bap_is_playback(transport))
+		return bt_audio_vcp_get_mute(transport->device);
+	else
+		return -ENOTSUP; /* TODO: MICP */
+}
+
+static int transport_bap_set_mute(struct media_transport *transport, bool mute)
+{
+	if (transport_bap_is_playback(transport))
+		return bt_audio_vcp_set_mute(transport->device, mute);
+	else
+		return -ENOTSUP; /* TODO: MICP */
+}
+
 static void transport_bap_destroy(void *data)
 {
 	struct bap_transport *bap = data;
@@ -3229,6 +3305,22 @@ static void media_transport_emit_volume(struct media_transport *transport)
 					MEDIA_TRANSPORT_INTERFACE, "Volume");
 }
 
+static void media_transport_emit_mute(struct media_transport *transport)
+{
+	const char *uuid = media_endpoint_get_uuid(transport->endpoint);
+
+	if (strcasecmp(uuid, PAC_SINK_UUID) &&
+				strcasecmp(uuid, PAC_SOURCE_UUID))
+		return;
+
+	if (!mute_exists(NULL, transport))
+		return;
+
+	g_dbus_emit_property_changed(btd_get_dbus_connection(),
+					transport->path,
+					MEDIA_TRANSPORT_INTERFACE, "Mute");
+}
+
 int media_transport_get_a2dp_volume(struct btd_device *dev)
 {
 	GSList *l;
@@ -3303,6 +3395,7 @@ void media_transport_volume_changed(struct btd_device *dev)
 			continue;
 
 		media_transport_emit_volume(transport);
+		media_transport_emit_mute(transport);
 	}
 }
 
diff --git a/profiles/audio/vcp.c b/profiles/audio/vcp.c
index 00ee2b64b..7adac4dd5 100644
--- a/profiles/audio/vcp.c
+++ b/profiles/audio/vcp.c
@@ -185,6 +185,26 @@ int bt_audio_vcp_set_volume(struct btd_device *device, uint8_t volume)
 	return -ENODEV;
 }
 
+int bt_audio_vcp_get_mute(struct btd_device *device)
+{
+	struct vcp_data *data = queue_find(sessions, match_device, device);
+
+	if (data)
+		return bt_vcp_get_mute(data->vcp);
+
+	return -ENODEV;
+}
+
+int bt_audio_vcp_set_mute(struct btd_device *device, bool mute)
+{
+	struct vcp_data *data = queue_find(sessions, match_device, device);
+
+	if (data)
+		return bt_vcp_set_mute(data->vcp, mute) ? 0 : -EIO;
+
+	return -ENODEV;
+}
+
 static void vcp_remote_client_detached(struct bt_vcp *vcp, void *user_data)
 {
 	struct vcp_data *data;
diff --git a/profiles/audio/vcp.h b/profiles/audio/vcp.h
index b538cebf0..35ffc09f8 100644
--- a/profiles/audio/vcp.h
+++ b/profiles/audio/vcp.h
@@ -12,6 +12,8 @@
 
 int bt_audio_vcp_get_volume(struct btd_device *device);
 int bt_audio_vcp_set_volume(struct btd_device *device, uint8_t volume);
+int bt_audio_vcp_get_mute(struct btd_device *device);
+int bt_audio_vcp_set_mute(struct btd_device *device, bool mute);
 
 #else
 
@@ -26,4 +28,14 @@ static inline int bt_audio_vcp_set_volume(struct btd_device *device,
 	return -ENODEV;
 }
 
+static inline int bt_audio_vcp_get_mute(struct btd_device *device)
+{
+	return -ENODEV;
+}
+
+static inline int bt_audio_vcp_set_mute(struct btd_device *device, bool mute)
+{
+	return -ENODEV;
+}
+
 #endif
-- 
2.43.0

