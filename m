Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747194;
	b=I9wcLfYJ81feY8oXTnlSrOlF4RiofEU/piExChOI2nrPKi1g3SF0o0fx4fguG1FV98os
	 CF1VYiC3wNaC3EoExkGHUrsFjmUXEE5KQDySzdNM2BTJaQHV264O+dhVakxkHt/WWq38v
	 NjyggxspBDkx/AkWplWNP6Iev4tsCYqJolAFED47Ra4n1QHrB6sjkaykvLZTqGtyZSelB
	 uaeJHdFdlBGNNMo0Y7zLWykpZcTUw+BKBS1ISuKAf60VzKrAFOANFbEVgxPYigQaf1Mw3
	 4/hPKVjUSzAgBJd2tBd19HuM7reGRfo3Vcd/SHHf+7p0MMBXoQQqssYQ00FteeBaD6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747194;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zwWv7FMCJ1W6+U9UGpMu2B1emtGCPMPnz8PxazK+mws=;
	b=SlNcPsyf8fhz4+aCsi/3r57UoCzOILWgTswkfeOCc+vMT4Nai5Y81QHOyDma0U+6Xf+P
	 iUyP6aheoBqbewczjiA4wHGIYSDpzu/EemzyDoPTbO1ryYNU9pVC22j1PGy8bHngKfQnm
	 2E0oMnqMJQaoT4HQQ++3ksXIXropNWC88iuetOakA1SC78VNh0SFD0MHAzwkGOYrc7qPj
	 oGUI44/Xf+kIjg/fGA8RMNs5zhC2LLdAuzZ9PF4/8MHugMJbIYJE8jdeLH1VFUEbYRrCo
	 Z6tTOiKLUfdr6x9seEmoyj95bPO0mBOfPJjPUZEH7SYUg74S06HGrOJ2+Bx0WflcnWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y4FJMMja;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1A97606A68F
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 16:26:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1A97606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y4FJMMja
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-3874cf7625cso6018121eec.0
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 08:26:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796747186; x=1797351986; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zwWv7FMCJ1W6+U9UGpMu2B1emtGCPMPnz8PxazK+mws=;
        b=Y4FJMMjaBvuYLdCla7T1vLcNYFiWsbF5sJIOgevq16G+0gow7t6+y3+3Uq0WrYfSP6
         4Xgtc4HcGYlkeZ/ShJzbg2s/lgf9FUxM7CZNji2J1iqzhnntt7PHS+NMKseAyc2vlbHd
         eT0PumIQeeGETkvw8OpHGFc5jym2t2ULDmui+KkzYNlqOW386+i3skso0v7Decmo9a/0
         zAC6QdpbiS/pd6keVBfFhxnyYrqhxh1Cx4VonsMws3ZIB1Jd2BUfwSchMOBJjbUS04s1
         aAn1UaetbnkS+QFGkxWYIpHeOkHYj5hbov0OtAqzJvl/eyT8OfkRMJUW6WYhMfXBHPt/
         9FKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747186; x=1797351986;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zwWv7FMCJ1W6+U9UGpMu2B1emtGCPMPnz8PxazK+mws=;
        b=xr9iyv8Tjtx7Z2Fgyz4ZJ8lBPgGxfvb88xP5cNSjHc8VmfK3qAFMzecRVZPrL9y6RM
         njv3bCR7axF8igUXL70kljfA+eJ7fUVy8U3am7pE6Yln/+C+8oXAifozz0ZqHBvzeB8s
         Ua//gJ4BZtk6ejWdN91YWge6yqwoMwenU4YTam71cyam5pvu8u9tmw+z6WgTYji443aa
         mza5mndeU3p/k4fuo/NvxLQRfc0rMHLt9PkAQn/fpEDFEqKsCflGcEETfEspZ5cjOPEC
         32TAh66KiFoaI0aUUrV2Yubq+zcncgs2psWqwuBqlqb/TXzhNF8+JiS859CGJ5+3SWq8
         WH4w==
X-Gm-Message-State: AB4q+uGDMyeWlrK5tMTIwzbxqoaVQv3tGNI+72OMYjJsYYfvBIyXsliV
	NHl590jBebNGKea5XoiA4XhoKctAx+Ss4Pm9rael1cVJp1S50gX2MJfUwNmnbXrz
X-Gm-Gg: AZFdTZeZXAK9HlqCGqZhnkMQ37TQP7CdmBWr9D+gTT1PNcigBWiHWcuFkv7P2JdvA26
	x/uLA8UxhtqkaUqGCNVx2DTKvb9JVqU25I3lGvTpH/MoC/yVyt9nU1CWBevZJv6LF6IX3OjoTOC
	zjRyhxBc3IdK74T7DpvPYjX4nJNnGruaMACTxloHsNAy3DucSVIAkoTcnCmfaJ7ZQY0Ult03weg
	7n65Pc4KU9oYsNijVVM+Q2eLcr8dwk07gkf1mpMUZAKiqi1ChDpjVWhwf9yyEhDOXrXHHsbQRuW
	lelztCVeVLcFf0bTPWKRduTv1CtawqIkuNLlJ25p8EbZfw0oGgKF37HBdTdv812IOG1qNdg1O5y
	8ehKofuedJYjFQyimqyIINXgvTeNmm0Ylhz9cXhyFZkEE7QKm/YDczJKqh7n3+rcv241EJAiE8j
	EYB8AMnc15bgBsfkObcnJrFZ+4+uCQYKSk/DtirJtQFTgNxRriznygwaZsaAJLIbMqIwTexM/UC
	5pwBv+08Mws50oZ4CXq8XS2/Ub3X+hcg18Lix7FSmYsxwhdwcIHNieMhDpZzIsil8RRdvo4pGqz
	gZCezL7XmFH/YvDywUF4iqKsujknoe3xRWZpeNHCKEHZ+IhHEHHazW1yc2adGbZRFfHP66XzHAQ
	=
X-Received: by 2002:a05:693c:8642:20b0:36f:4981:da16 with SMTP id 5a478bee46e88-389bc59fad3mr8188eec.25.1796747185488;
        Tue, 08 Dec 2026 08:26:25 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207ac8csm60782010eec.2.2026.12.08.08.26.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:26:24 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Weihong Guan <weihong.guan@gmail.com>
Subject: [PATCH BlueZ v2 2/2] device: Set Address Resolution on bonded devices
Date: Tue,  8 Dec 2026 16:26:03 +0000
Message-ID: <20261208162603.1275131-3-weihong.guan@gmail.com>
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

adapter_set_device_flags() sets DEVICE_FLAG_ADDRESS_RESOLUTION, with LL
privacy and CentralAddressResolution on and the device having privacy,
but only when another flag is being set: on Add Device's completion
(devices on the auto-connect list), WakeAllowed and PAST. A bonded device
with an IRK that is never added to the connect list, such as a GATT
peripheral connected with Device1.Connect, never gets the flag. The
kernel then keeps its IRK out of the controller's resolving list while
scanning with the accept list, and once the device moves to a new RPA it
can no longer be connected.

Set the flag, under the same conditions, when a persistent IRK is stored
and for the devices loaded from storage. The latter after Load
Connection Parameters, which frees the kernel's params for devices that
aren't on the connect list, and the flag with them.

Assisted-by: Claude:claude-opus-5.5
---
 src/adapter.c | 11 +++++++++++
 src/device.c  | 34 ++++++++++++++++++++++++++++++++--
 src/device.h  |  1 +
 3 files changed, 44 insertions(+), 2 deletions(-)

diff --git a/src/adapter.c b/src/adapter.c
index 5bd56a5..39f51e4 100644
--- a/src/adapter.c
+++ b/src/adapter.c
@@ -4977,6 +4977,11 @@ static void probe_devices(void *user_data)
 	device_resolved_drivers(device_get_adapter(device), device);
 }
 
+static void set_addr_resolution(void *data, void *user_data)
+{
+	device_set_addr_resolution(data);
+}
+
 static bool load_bredr_defaults(struct btd_adapter *adapter,
 				struct mgmt_tlv_list *list,
 				struct btd_br_defaults *defaults)
@@ -5414,6 +5419,10 @@ free:
 	g_slist_free_full(irks, g_free);
 	load_conn_params(adapter, params);
 	g_slist_free_full(params, g_free);
+	/* After Load Connection Parameters: it frees the kernel's params
+	 * for devices not on the connect list, and the flag with them.
+	 */
+	g_slist_foreach(added_devices, set_addr_resolution, NULL);
 	load_conn_subrate(adapter, subrates);
 	queue_destroy(subrates, free);
 
@@ -9603,6 +9612,8 @@ static void new_irk_callback(uint16_t index, uint16_t length,
 	store_irk(adapter, &addr->bdaddr, addr->type, irk->val);
 
 	btd_device_set_temporary(device, false);
+
+	device_set_addr_resolution(device);
 }
 
 void btd_adapter_store_conn_param(struct btd_adapter *adapter,
diff --git a/src/device.c b/src/device.c
index 7029769..90f9332 100644
--- a/src/device.c
+++ b/src/device.c
@@ -1752,7 +1752,7 @@ void device_set_wake_allowed(struct btd_device *device, bool wake_allowed,
 					set_wake_allowed_complete, device);
 }
 
-static void set_past_complete(uint8_t status, uint16_t length,
+static void set_flags_complete(uint8_t status, uint16_t length,
 					 const void *param, void *user_data)
 {
 	if (status != MGMT_STATUS_SUCCESS)
@@ -1784,12 +1784,42 @@ void device_set_past_support(struct btd_device *device, bool value)
 		flags &= ~DEVICE_FLAG_PAST;
 
 	err = adapter_set_device_flags(device->adapter, device, flags,
-					set_past_complete, device);
+					set_flags_complete, device);
 
 	if (err)
 		error("Failed to set past support: %s", strerror(-err));
 }
 
+/* Set Address Resolution on a device with privacy, as
+ * adapter_set_device_flags() does when another flag is set: a device that
+ * is never added to the connect list would otherwise not get it, and the
+ * kernel then keeps its IRK out of the resolving list.
+ */
+void device_set_addr_resolution(struct btd_device *device)
+{
+	uint32_t flags;
+	int err;
+
+	if (!device || device->bdaddr_type == BDADDR_BREDR)
+		return;
+
+	if (!btd_adapter_has_settings(device->adapter,
+					MGMT_SETTING_LL_PRIVACY) ||
+			!btd_opts.defaults.le.addr_resolution ||
+			!device_get_privacy(device))
+		return;
+
+	flags = device->current_flags | device->pending_flags;
+	if (flags & DEVICE_FLAG_ADDRESS_RESOLUTION)
+		return;
+
+	err = adapter_set_device_flags(device->adapter, device,
+					flags | DEVICE_FLAG_ADDRESS_RESOLUTION,
+					set_flags_complete, device);
+	if (err)
+		error("Failed to set address resolution: %s", strerror(-err));
+}
+
 static gboolean
 dev_property_get_wake_allowed(const GDBusPropertyTable *property,
 			     DBusMessageIter *iter, void *data)
diff --git a/src/device.h b/src/device.h
index 4527c16..7eea33a 100644
--- a/src/device.h
+++ b/src/device.h
@@ -183,6 +183,7 @@ void device_set_wake_allowed(struct btd_device *device, bool wake_allowed,
 			     guint32 id);
 
 void device_set_past_support(struct btd_device *device, bool value);
+void device_set_addr_resolution(struct btd_device *device);
 
 void device_set_refresh_discovery(struct btd_device *dev, bool refresh);
 
-- 
2.47.3

