Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797948453;
	b=VYw5kbBunaIEGDL7zZNBNwnXKqH1YTbb3+2T6HI4/b0js7B6Gqyxo+qrkbu8q86Y66XF
	 PVbyPKTLcGTdB3VEcquhKqBSVpvdYAwKkoSUT6+AYe47UJP+ew/k0/KWkJrpAH88SnH1D
	 hCTaQUpaR8HtdpwqVIvpF5Z3QVq2q9YueBpNmmkg8LFb8TQicIdfYydKYDFTGaqNemPwj
	 m5MXVGr/GbwaDK2rI8pYXYcc44Npg6TG9yZncZ3JKKLoDRCHTWrZHcmX4SsPxSsLuDeGl
	 nSDU9TQ2a/x/1tcCQKE8aYGo5cwUui6T0dsJR72gK4v/Bj4oqBbVEfzCMoz94qwurqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797948453;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VKFHAlKki1J5oKGpCvKOWkhZeP1R0uhgPUA/ledI7gg=;
	b=d98uaecyd4iavmFj7OnGSFUBdi0pWa9t+s6yFXGmG48057gHVljWDpuGFX9muZ85axxc
	 cXJGJzWmxSnak+6ugqT5emlMudGa61dSGDtF89GkWeww7Pd7gARdjIH4PldRuSpPiaA8X
	 PNSZnu1WPok6OxwrJTejfY8+T4mYTjr8z3aNxp7Q5ydengi6Lr4J6gYIZCyOkvw98X4Bv
	 RVGS9QtTlPdUXDrRkCSnC9/7vRug8+3KzdKpQdjcnPq0marUwNSzXdI6FwVHhnZENjQim
	 iiaWT/7+cNrxxa8aInH/auL0s2MXPUFrinRarGH7Oy0T6fJoxlZArvLZB2ZsCQDmD0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MGk5GdKt;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B579606A338
	for <linux-bluetooth@vger.kernel.org>; Tue, 22 Dec 2026 14:07:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B579606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MGk5GdKt
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4eff9a7079dso39986f8f.2
        for <linux-bluetooth@vger.kernel.org>; Tue, 22 Dec 2026 06:07:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797948451; x=1798553251; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VKFHAlKki1J5oKGpCvKOWkhZeP1R0uhgPUA/ledI7gg=;
        b=MGk5GdKtoWI78e1EfxqGYzsV6jirfSA3Kyjxu0pEFnUYDkzQgJhF4KS2HlGX2E6bDd
         4qIcH/gHE0ydOsIXRsqnnPS5WtSQbtL4/SmssF6dN+4CaaNb/N2xrR4WOMUwS7xxM3qI
         wQMlagYAAUqwv7/kl6058WkTfpHc0ahdSXWi8kBrQSGjLNr6qu8A62A/ZQZAKB/CxxdZ
         4m3bQIC1fw7TvsHa6frXPEdZ+0+YKtLt/DlQzad3FU/2sl/hs6Eil2qQglpLfvmJrDfa
         ewfJxWwtvQOJVWBFMo2W3dOuC/xVrLDwvhN4JMZjtFnrUhxqRMwmoS8TwjhlFmuEUsvK
         ehZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797948451; x=1798553251;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VKFHAlKki1J5oKGpCvKOWkhZeP1R0uhgPUA/ledI7gg=;
        b=DQrhaqblXFaE/GrHsxo2o87V/DWKY8veyzEgGvZAroiGXcLqjaImCgJ7wjw7rzkn+I
         WAUkWoISFgDAWR8kGkLQ/8lCSAgQHhoScvIvR+Tk8DbRCITJ8W4o2MgoBhqMeQfyzbA8
         6r/wKsih8+rwPCkV/JRN1WjcdUthLJJRn+C4ZzKA72ektiWBlrSZcwvTQo+fBVe1gwF2
         Uh5y8iqSxFTcDmYNDVEKP9lGxS1n3HQ2qd1PN+oNr2xiUFhb8IuUAgBgUkb+2mGk/eYh
         1wRatgXGoexaWuvgHsJw5oUfHLdXAok2m4/cdW/4Wzc7hQ+TbtuLOY4Rt3qjt9rFWLAx
         UEZQ==
X-Gm-Message-State: AB4q+uFcqS0kRLX1VqhPTFGgiU2WA6pNK8EMCcXDUre6y/wq3urSooST
	Zvpj1BWvD9rZ/vRgOX9jGZPTRfgyZmoxdUJyrBaenRG+10zwKHXh6oXdlMnYsA0t
X-Gm-Gg: AZFdTZefwbIUlNcQ9iEKr9m7Bv7ffFtrtVDtG+yxproCEBVGmhmMSzLxZZVbJ56ayyY
	r44IXrDq8WuG3VYa+40UubFyzrodoxffbdplPGmWN8uSyqoYPgECeLhw0e4ehrEe9CnamIIHRiL
	wqV4LPWXvlfW1I8Hdl2E7FuseGf9MPai1dhDOqpAdQonRK+2vHdp+Fj7WKLhieqlHssmDmLI3Qy
	YK5+ndmT7CHB57NXK1knEznHJQJHOYSfudEXr5QzASmInChRCZS3J9bnLCQmsK5DGx2drbEaIj9
	WcPFDOKfK898AXtQnF1zrJ3aRM9s/1hcNvmVA53PEQt7m8bW4kEpqk32DZVZOifASk6K9W7qdu2
	eOzILpFZ2RvAX/jnUvpGukghme0otpUPgp0By97opmGoFuLUQ3vMlkRsfWzREx0RGO196imWDtt
	IfSD0UvS8c6hxm85UaTa9hfe+Mo1AguorV1n0vrdTjOf0061PqJaECHzKWA51HxDjybic1AZ/jo
	Cd4QOViIgrUIXelflm9i311J2m2QGrvoMhXl6MBH+lAsMiQrLO8GBC7X59UjkWLpGGqq6Tid6/J
	SGtpDq2GPhoqC+2ziOOnaBoBWGALX/z/Png5VLWxOkPAJy1rKttyuqIR38PoiWTKGCiUH2ddMvk
	=
X-Received: by 2002:a7b:c319:0:b0:4bd:9efd:c3a4 with SMTP id 5b1f17b1804b1-4bdcf80e067mr32689375e9.0.1797948451350;
        Tue, 22 Dec 2026 06:07:31 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b3a5:7b00:6edb:a554:bdbe:1b26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f95dcsm301629175e9.7.2026.12.22.06.07.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:07:31 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH 2/7] Bluetooth: hci: Add Periodic Advertising with Responses definitions
Date: Tue, 22 Dec 2026 15:07:13 +0100
Message-ID: <20261222140718.653612-3-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222140718.653612-1-rolandschober1968@gmail.com>
References: <20261222140718.653612-1-rolandschober1968@gmail.com>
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

Add the HCI definitions of the advertiser side of Periodic Advertising
with Responses (PAwR), from the Bluetooth Core Specification 5.4:

 - the LE feature bit of the PAwR advertiser;
 - LE Set Periodic Advertising Parameters [v2], which adds the subevent
   and response slot timing to the periodic advertising parameters;
 - LE Set Periodic Advertising Subevent Data, by which the host hands
   the controller the data of the next subevents;
 - LE Periodic Advertising Subevent Data Request, by which the
   controller asks for that data;
 - LE Periodic Advertising Response Report, which carries the responses
   received in the response slots of a subevent.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Roland Schober <rolandschober1968@gmail.com>
---
 include/net/bluetooth/hci.h      | 58 ++++++++++++++++++++++++++++++++
 include/net/bluetooth/hci_core.h |  3 ++
 2 files changed, 61 insertions(+)

diff --git a/include/net/bluetooth/hci.h b/include/net/bluetooth/hci.h
index a189f264ddfe..762c9d052cba 100644
--- a/include/net/bluetooth/hci.h
+++ b/include/net/bluetooth/hci.h
@@ -679,6 +679,7 @@ enum {
 #define HCI_LE_ISO_BROADCASTER		0x40
 #define HCI_LE_ISO_SYNC_RECEIVER	0x80
 #define HCI_LE_LL_EXT_FEATURE		0x80
+#define HCI_LE_PAWR_ADVERTISER		0x08	/* byte 5 */
 #define HCI_LE_CS			0x40
 #define HCI_LE_CS_HOST			0x80
 #define HCI_LE_SCI			0x01	/* byte 9 - Shorter Connection Intervals */
@@ -2314,6 +2315,37 @@ struct hci_cp_le_set_host_feature {
 	__u8     bit_value;
 } __packed;
 
+struct hci_le_per_adv_subevent_data {
+	__u8    subevent;
+	__u8    response_slot_start;
+	__u8    response_slot_count;
+	__u8    data_len;
+	__u8    data[] __counted_by(data_len);
+} __packed;
+
+/* What fits one command next to handle and num_subevents */
+#define HCI_MAX_PER_ADV_SUBEVENT_DATA_LEN	253
+
+#define HCI_OP_LE_SET_PER_ADV_SUBEVENT_DATA	0x2082
+struct hci_cp_le_set_per_adv_subevent_data {
+	__u8    handle;
+	__u8    num_subevents;
+	__u8    subevents[];
+} __packed;
+
+#define HCI_OP_LE_SET_PER_ADV_PARAMS_V2		0x2086
+struct hci_cp_le_set_per_adv_params_v2 {
+	__u8    handle;
+	__le16  min_interval;
+	__le16  max_interval;
+	__le16  periodic_properties;
+	__u8    num_subevents;
+	__u8    subevent_interval;
+	__u8    response_slot_delay;
+	__u8    response_slot_spacing;
+	__u8    num_response_slots;
+} __packed;
+
 #define HCI_OP_LE_READ_ALL_LOCAL_FEATURES	0x2087
 struct hci_rp_le_read_all_local_features {
 	__u8    status;
@@ -3400,6 +3432,32 @@ struct hci_evt_le_big_info_adv_report {
 	__u8    encryption;
 } __packed;
 
+#define HCI_EVT_LE_PER_ADV_SUBEVENT_DATA_REQ	0x27
+struct hci_evt_le_per_adv_subevent_data_req {
+	__u8    handle;
+	__u8    subevent_start;
+	__u8    subevent_data_count;
+} __packed;
+
+struct hci_le_per_adv_response {
+	__s8    tx_power;
+	__s8    rssi;
+	__u8    cte_type;
+	__u8    response_slot;
+	__u8    data_status;
+	__u8    data_len;
+	__u8    data[] __counted_by(data_len);
+} __packed;
+
+#define HCI_EVT_LE_PER_ADV_RESPONSE_REPORT	0x28
+struct hci_evt_le_per_adv_response_report {
+	__u8    handle;
+	__u8    subevent;
+	__u8    tx_status;
+	__u8    num_responses;
+	__u8    responses[];
+} __packed;
+
 #define HCI_EVT_LE_ALL_REMOTE_FEATURES_COMPLETE 0x2b
 struct hci_evt_le_read_all_remote_features_complete {
 	__u8    status;
diff --git a/include/net/bluetooth/hci_core.h b/include/net/bluetooth/hci_core.h
index c3acafaaeb7f..00f310265bcf 100644
--- a/include/net/bluetooth/hci_core.h
+++ b/include/net/bluetooth/hci_core.h
@@ -2163,6 +2163,9 @@ void hci_conn_del_sysfs(struct hci_conn *conn);
 /* Periodic advertising support */
 #define per_adv_capable(dev) (((dev)->le_features[1] & HCI_LE_PERIODIC_ADV))
 
+/* Periodic Advertising with Responses support */
+#define pawr_adv_capable(dev) ((dev)->le_features[5] & HCI_LE_PAWR_ADVERTISER)
+
 /* CIS Master/Slave and BIS support */
 #define iso_capable(dev) (cis_capable(dev) || bis_capable(dev))
 #define iso_enabled(dev) (le_enabled(dev) && iso_capable(dev))
-- 
2.47.3

