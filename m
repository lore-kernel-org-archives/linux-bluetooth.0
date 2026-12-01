Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796154787;
	b=trOCBjoFJ1isId5DXulcvaaR6uuKPyIaFIe1ZfqacuzetLjgtp3/7u+eaFRUzjUR90wE
	 Ui31a7aEOLLJrbg2gNnP0gChyGqslLjzqPXnijPxr9S14MzAghMsaT0EBlrIrVKh/Ydnz
	 RJ0i7mnjniqjILHF3igu8HuVTAnjlXJjbhFpbZh1bD4rMgiDOLiJFi/CII/vVPAa8HloS
	 YIaeb7qqj3q2MvpHe+IGh/GEDNWLTmbCgiV8xpBvfJOZ+oobEnA+EqGgfWm1r97L9kCjI
	 LJabt2NzjE8Br46h+CEpPIluWF10jYHUDYF3dylikwdkfTbD7ixvcF5PDtGfgPy8zMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796154787;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XM7pzFZma09RieLgWmb53FdJkvNWtvrcKMIHKzqDaKA=;
	b=v16+H2lofENs+B8LHxX+7IQVhXkn9eSw4/unFxJgYeRzKSuSeSP5HXlZxCjuqLrbCOTU
	 N2ShVKsDmdvA2xLR6AqFGEO/G8X7pnq95YVyyBHakJpqxekDW7BFzPW2lSCg8DqkeCk7v
	 W6kqEa+e7HyWdT1K/q6LyHXy7eguqMo1fvCD0X7J6249yrkIWk7XGdbvSKrKQTgbrxlZ5
	 BCeXlZ1y/nenHkVwZfvQFiBk74IPgibg7fgLhn3nscGaMQ21N+CA+K3DG0FXLhcmzHKEr
	 vHhkQDFyrfXEVI6ws3sMFtjJYBr1QN1ymzcySRmsk1XCf6ptsK4PpxcB+azqAEt3qOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=streamunlimited.com;
	spf=pass smtp.mailfrom=streamunlimited.com;
	dkim=pass header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=lN2f0bb1;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ED0F606A329
	for <linux-bluetooth@vger.kernel.org>; Tue,  1 Dec 2026 19:53:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1ED0F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=lN2f0bb1
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so103280075e9.0
        for <linux-bluetooth@vger.kernel.org>; Tue, 01 Dec 2026 11:53:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=streamunlimited.com; s=google; t=1796154785; x=1796759585; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XM7pzFZma09RieLgWmb53FdJkvNWtvrcKMIHKzqDaKA=;
        b=lN2f0bb194AfukgziR/VPbSZGgY6MlAeAtETPC4cSM/R+SY2TxP0lTwfF0DdRj5BYn
         7692f9Zf2dwl/YRFG/HlONESjaWDHM3no8P74odJttwifi6T1qKFZNJg+3fM1Z7z7Ywd
         2G2iFoKBTbzoVkICavxpUmL8gYXUMK0fwVGDo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796154785; x=1796759585;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XM7pzFZma09RieLgWmb53FdJkvNWtvrcKMIHKzqDaKA=;
        b=MTECikxe1z+z+hbf0R3IV+03RLjeOiWplaBmLNRMeg78LoHfq2Udkbwqh9unHR+vli
         EDYjYwQJXpSnzwTNIt69C3HtfMpY6fYXJzgdMTq8lAaQwjHNx3f5hiZV4BVDGoZDfP1r
         ghfl8qt6dY8ootHFiaea1f2NKa/qz+a/RyShIWTpP8JOI0+cLV25h/ZXgtper2cn0Us1
         19BW18DYf520ATSjH3bbly61RXWWGgF7QBPkgkxEkoaHaNm5g8uOqvtyj3zr/LrE3pkz
         hN+jluVM7bXQg+bSeVjvdGa3UNQon7s3Z/Rw05Jg91nZ0SF+4KcooLi36t7xCvsq8//Z
         yuyw==
X-Gm-Message-State: APuU4Z8Tsx85cDEMsDNeFYYCZKspSYs7ZolFVYWrj33U/8p15p7C0Rad
	NRhYYKFHmQoUrrCbOpQaVAZeauxTk+WEyIB4vlIQ9PtqD9IYOvac/+80W9pqC8cJRvmTJjaIXgs
	A6J0L
X-Gm-Gg: AZFdTZcEhNr9iJguXyKbqwspsiPYIrk24+gZ6sKKWdtxBB/tOgTaqL0VSzHxQxlE3EA
	rsE3cxXFDGTeDCv/96xwRduh8xWUVXg9RNAm8HxRnd2RSCuMDlCqDU8KycFwhkCAf5cCAChRAOu
	8xKGk9O7s5WfnumHBagtJ4SRO7BHtZn0oWVM1RnWVAnb1y8KmjLuaaaoBN2OHhxIlS9zIK/SSS4
	wQ5mYhnL5q1bTnkJsUBbmQVdMRFjIMJQGE87BlIrrb1cIOsEqi8O9uaTDCd0FcvX6SiWEIIwOug
	riv1ALGt4f/YDq8fPTH9VHw0oZ4RfmUasXr+PdXroftbV343WSoESZk+aBaBs7cqWh+JNd5qxzF
	fuv9yOXPguXtuV7BioUemunQ717FUvTCGCgyOY77f81+lLDqG96MFi2Y2NZ43JjLJkN1vEwdK0p
	4eIbJ6lkvjtChgGfM4wCR2XZqBE4BZ1/B6zeK+9k0mKG9Ws+L6bN9ZlcgJ8ABM7ITMa78l73kn0
	Wik8KQtnsj1XL03dzbBKCZGEhLx9WBMPKEtdmPW9BCGWDQrh+cpKmHroabfxMOs0mrxVDg5IEa+
	KcwAfKxsLl4OZvIJko1uK/keGFsMx3FfMoaSdmpYSM+63gMuC/SuPQ7bz2ReE86Fuw==
X-Received: by 2002:a05:600c:4ecd:b0:4a3:12fb:1ef1 with SMTP id 5b1f17b1804b1-4bb8881e81cmr776959605e9.29.1796154785560;
        Tue, 01 Dec 2026 11:53:05 -0800 (PST)
Received: from SMI-ubuntu.tail1789c7.ts.net ([2a01:390:0:101:ee93:d613:741b:a9ba])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884c3063sm982977105e9.15.2026.12.01.11.53.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:53:05 -0800 (PST)
From: Simon Mikuda <simon.mikuda@streamunlimited.com>
To: linux-bluetooth@vger.kernel.org
Cc: Simon Mikuda <simon.mikuda@streamunlimited.com>
Subject: [PATCH BlueZ v3 3/4] audio/transport: Add Mute property
Date: Tue,  1 Dec 2026 20:53:00 +0100
Message-ID: <20261201195301.3564236-3-simon.mikuda@streamunlimited.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201195301.3564236-1-simon.mikuda@streamunlimited.com>
References: <20261201195301.3564236-1-simon.mikuda@streamunlimited.com>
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
index de8dbd7a6..1852925a4 100644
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
@@ -3209,6 +3285,22 @@ static void media_transport_emit_volume(struct media_transport *transport)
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
@@ -3283,6 +3375,7 @@ void media_transport_volume_changed(struct btd_device *dev)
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

