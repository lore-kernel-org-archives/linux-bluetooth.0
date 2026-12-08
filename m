Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738282;
	b=fLo0jH0O+9EGIynvlhkdQJuVXyKV648L/oai/TSmcLeg8EXrQDuGP4BQX0GjAZoawaJn
	 XlExZ22VSC9DrIx9pckiWK9Pbc2b3dYu9RuTcsUI9kDAJsOwCncDRvEZaNgnGVvBF2d96
	 i2v3BTKzteraVOvZEXLICldBz5o6t4WXTfYXVOnLhgCJ9wNWoeqkfoT5+jQXgL6NjfW0v
	 9GqCpGIjYIonKimovPG5Gf9ynkGh4iS585sE7Gra0wIO00z4ZAC5yFODpbZiafytgvGnL
	 R3dE8pkqiO5P2z+yK89tbb5h0tgVlHLj48G0xVI5fttNs7wKTpEaVU8EDvqU9UZaWqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738282;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XDMbpy6UE+yp859knoKh2+f08YY3DupCcb4IL6ewvH4=;
	b=OiXhdtjwhTFYy68YJ0piozwrpVrRYcJUqLPcAwXI5orWtdkI3h00Sn6iZteX0qPt6qI/
	 gFgwd27MGsOnssIdCYVY5IgcJWYOiGkAXYoEwlkoCxG5cnesgeNwAY35BeQrazlUjrVRl
	 cLH0Hkx1krbtmQeEmxY/eJHFyCLE0Pf8m/1cPlHz0UBVT6jWOAKShQPwNkERUI7NYbyyN
	 jUtAi1Bp69WkZClgsxPM0JZBzghAMFKAsjQ03sC1yyPCsXuf87yMsXdkHxopOCrDgK0AW
	 CNW85xJYfDBpv4qc2vI05nQHdoyJR2wl2X0mask7HsNBSWhFTeeouE0YmxSDa/EnHHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=streamunlimited.com;
	spf=pass smtp.mailfrom=streamunlimited.com;
	dkim=pass header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=W8MBOkoY;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BF66606A31D
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 13:58:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BF66606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=W8MBOkoY
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so35993275e9.0
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 05:58:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=streamunlimited.com; s=google; t=1796738281; x=1797343081; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XDMbpy6UE+yp859knoKh2+f08YY3DupCcb4IL6ewvH4=;
        b=W8MBOkoYEpaRvC5Lcx/uXCIUPKL3t0DLb2asjoB2scEOkq2GIWKPLPhw6afb4QlpoK
         9CTpdzrZNfufbGbcmZvOQuAU7jkwqiDkTCpKzlWKYw24OXBz+Y/R0uDC8uxFbvfaZW8N
         IICPx1R8HkzLZ18Q5Ua2s960Yk3nXqPQXhW58=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796738281; x=1797343081;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XDMbpy6UE+yp859knoKh2+f08YY3DupCcb4IL6ewvH4=;
        b=xO8+yf++qz9E/fUoD+1VX0yHfO2CAksidi/7pWxcsaEtBkE/pplvG15lKO+B0Td0kx
         PwjBnAtyFHJ38ZSDq9grRzIIR5vo8xc7luyB1tPLfwoZPipgMbWvscLHo0ppHcTVnm4W
         Ywjkx8gyYaqnhD2B+CWWrWgGmkkjdbZe7r39tUmXfLsJy7eNOaM09Iu/B/yHKgpfDd9H
         oqsIoHvIxh5TvgvxHnTAkLLy1Aj0K1aShOSQ9TmXqILdsD3aU9kYP/IfDaC53C+uSoXC
         D8Vui/nWW3yo9EvIBczf12ppnzSixcH5JN7VTlhblSH7DudPfUHzjdUSKTm6rCFG98ZK
         umDw==
X-Gm-Message-State: APuU4Z8lOYgr/tX0S42oEJa6omwmp0zYBv/E76xqbPMnxjeiuc5vfXJk
	wOXqsnDdyQ7gmM7EABBfahw+bCt/KerQbG18I3FjQ6vROJF1TdsbiarfBtVBGS3fA+/bk/WF6A9
	N7Hp2JqE=
X-Gm-Gg: AZFdTZdbcssTPdLZZ8C5oF+keeMK4qnQKHvab+dbQlfBC1A7SpjcXsVMm0TzAY9ZWt3
	4sGEEUEe6X3ezomFkgFB6XY0riKdG/l7Cn9m0sdm2gdMKczIqhE87xfRRcHEH/YuV84lfadtut3
	9jRmMY49Vy8D5EPTkNhmOI6mlA9YUQwvpx33qgsANmc2MrMffziRZXwSsxUWUa60FqKpJwMR1JO
	3fhKqPUyUxge3w0NLGeLYvXJAFqUyfUu2rE4ymaUOhx9vHv09bTK0pOU4eyNR2Zh7vOIy+/T1Ln
	Zc/ZcKx7Ww5MDofb1KBb3d6oeFwQOnHSTQ/ASmtBuetOzM8qOKIN35MwDFz1onOAnqPOCi8Zv9V
	M058tASzMX3BtR80pw92kiajxfQ5AsmRUYb9Jf7KyPGEZZaFGFN6UqHgHtezE6YYDyolJWhQhvo
	PN/qJDxU7xOpV1+5gAmR9dorGfYNjuB1+WVXkzc/UOG8zU09QXm2YcDflUmVmq2E/BArOhumntr
	QveksiXK6O6GUOHF4nNLv0cXn9nMewDNdJl6uZFLNH2IWhPRfQjomXRYJqMrkCOaRZlPFMfsBE9
	DqAUGeD0VeK4Uf69AjdBSXDeCVPlHvdv+d+ZFQyXWiulB8PRUn+rwwgkO8FW0Vi4idg=
X-Received: by 2002:a05:600c:4746:b0:4bb:d24b:91da with SMTP id 5b1f17b1804b1-4bbeb8f8a2emr284495795e9.33.1796738280729;
        Tue, 08 Dec 2026 05:58:00 -0800 (PST)
Received: from SMI-ubuntu.tail1789c7.ts.net ([2a01:390:0:101:c938:714f:97dd:e93e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07f66461sm56241755e9.5.2026.12.08.05.58.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:58:00 -0800 (PST)
From: Simon Mikuda <simon.mikuda@streamunlimited.com>
To: linux-bluetooth@vger.kernel.org
Cc: Simon Mikuda <simon.mikuda@streamunlimited.com>
Subject: [PATCH BlueZ v5 2/2] main.conf: Add 'paired' to ReverseServiceDiscovery
Date: Tue,  8 Dec 2026 14:57:55 +0100
Message-ID: <20261208135755.2128625-2-simon.mikuda@streamunlimited.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208135755.2128625-1-simon.mikuda@streamunlimited.com>
References: <20261208135755.2128625-1-simon.mikuda@streamunlimited.com>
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

When a device that is not paired connects to us over LE, its GATT
client is created and the profiles are accepted on its services. Their
attach reads characteristic values right away, e.g. BAP the PAC records
or CSIP the SIRK. When the remote protects them it answers Insufficient
Authentication (0x05) or Insufficient Encryption (0x0f), bt_att raises
the security level to retry the read, and the device is asked to pair
although nobody requested it.

ReverseServiceDiscovery = false avoids this for LE by not creating the
GATT client of such a link at all. Add 'paired' in addition to true
and false: with it, the GATT client of a device that connected to us,
and with it the profiles' accept, is started only once the device is
paired, and reverse SDP of a BR/EDR device likewise waits for pairing.
The default stays true.

Assisted-by: Claude:claude-opus-5-5
---
 src/btd.h     |  8 +++++++-
 src/device.c  | 40 ++++++++++++++++++++++++++++++++++++----
 src/main.c    | 29 ++++++++++++++++++++++++++---
 src/main.conf |  3 +++
 4 files changed, 72 insertions(+), 8 deletions(-)

diff --git a/src/btd.h b/src/btd.h
index 378c567c3..3f8e70155 100644
--- a/src/btd.h
+++ b/src/btd.h
@@ -48,6 +48,12 @@ enum bt_gatt_export_t {
 	BT_GATT_EXPORT_READ_WRITE,
 };
 
+enum reverse_discovery_t {
+	REVERSE_DISCOVERY_NEVER,
+	REVERSE_DISCOVERY_ALWAYS,
+	REVERSE_DISCOVERY_PAIRED,
+};
+
 struct btd_br_defaults {
 	uint16_t	page_scan_type;
 	uint16_t	page_scan_interval;
@@ -148,7 +154,7 @@ struct btd_opts {
 
 	struct btd_defaults defaults;
 
-	bool		reverse_discovery;
+	uint8_t		reverse_discovery;
 	bool		name_resolv;
 	bool		debug_keys;
 	bool		fast_conn;
diff --git a/src/device.c b/src/device.c
index 447f8a611..a659a7160 100644
--- a/src/device.c
+++ b/src/device.c
@@ -351,6 +351,19 @@ bool btd_device_is_initiator(struct btd_device *dev)
 	return dev->att_io ? true : false;
 }
 
+static bool reverse_discovery_allowed(struct btd_device *dev,
+						uint8_t bdaddr_type)
+{
+	switch (btd_opts.reverse_discovery) {
+	case REVERSE_DISCOVERY_ALWAYS:
+		return true;
+	case REVERSE_DISCOVERY_PAIRED:
+		return device_is_paired(dev, bdaddr_type);
+	default:
+		return false;
+	}
+}
+
 static GSList *find_service_with_profile(GSList *list, struct btd_profile *p)
 {
 	GSList *l;
@@ -6483,7 +6496,8 @@ static void gatt_client_init(struct btd_device *device)
 
 	gatt_client_cleanup(device);
 
-	if (!btd_device_is_initiator(device) && !btd_opts.reverse_discovery) {
+	if (!btd_device_is_initiator(device) &&
+	    !reverse_discovery_allowed(device, device->bdaddr_type)) {
 		DBG("Reverse service discovery disabled: skipping GATT client");
 		return;
 	}
@@ -6982,6 +6996,12 @@ static int device_browse_gatt(struct btd_device *device, DBusMessage *msg)
 	if (!req)
 		return -EBUSY;
 
+	/* Connected without a client, as reverse discovery waited for the
+	 * device to be paired: start it on the existing link.
+	 */
+	if (!device->client && device->att)
+		gatt_client_init(device);
+
 	if (device->client) {
 		/*
 		 * If discovery has not yet completed, then wait for gatt-client
@@ -7612,6 +7632,14 @@ void device_bonding_complete(struct btd_device *device, uint8_t bdaddr_type,
 					(bdaddr_type == BDADDR_BREDR))
 		bonding = NULL;
 
+	/* Services are cached, so no discovery will start the GATT client:
+	 * start it now that we're paired.
+	 */
+	if (bdaddr_type != BDADDR_BREDR && state->svc_resolved &&
+				device->att && !device->client &&
+				reverse_discovery_allowed(device, bdaddr_type))
+		gatt_client_init(device);
+
 	/* If services are already resolved just reply to the pairing
 	 * request
 	 */
@@ -7651,7 +7679,7 @@ void device_bonding_complete(struct btd_device *device, uint8_t bdaddr_type,
 	} else if (!state->svc_resolved && !state->browse &&
 			!state->discov_timer &&
 			(state->connected || !other->connected) &&
-			btd_opts.reverse_discovery) {
+			reverse_discovery_allowed(device, bdaddr_type)) {
 		/* If we are not initiators and there is no currently
 		 * active discovery or discovery timer, set discovery
 		 * timer on the bearer that was bonded. Skip it if it is
@@ -7698,9 +7726,13 @@ unsigned int device_wait_for_svc_complete(struct btd_device *dev,
 
 	dev->svc_callbacks = g_slist_prepend(dev->svc_callbacks, cb);
 
-	if (state->svc_resolved || !btd_opts.reverse_discovery)
+	/* A browse in progress resolves the services whatever the reverse
+	 * discovery policy: the policy only keeps one from being started.
+	 */
+	if (state->svc_resolved || (!state->browse &&
+				!reverse_discovery_allowed(dev, BDADDR_BREDR)))
 		cb->idle_id = g_idle_add(svc_idle_cb, cb);
-	else {
+	else if (!state->browse) {
 		if (dev->bredr_state.discov_timer > 0)
 			timeout_remove(dev->bredr_state.discov_timer);
 
diff --git a/src/main.c b/src/main.c
index 8c7e5206f..ff7c275a0 100644
--- a/src/main.c
+++ b/src/main.c
@@ -930,6 +930,30 @@ static bool parse_config_bool(GKeyFile *config, const char *group,
 	return true;
 }
 
+static void parse_reverse_discovery(GKeyFile *config)
+{
+	char *str = NULL;
+	bool val;
+
+	if (parse_config_bool(config, "General", "ReverseServiceDiscovery",
+								&val)) {
+		btd_opts.reverse_discovery = val ? REVERSE_DISCOVERY_ALWAYS :
+						REVERSE_DISCOVERY_NEVER;
+		return;
+	}
+
+	if (!parse_config_string(config, "General", "ReverseServiceDiscovery",
+								&str))
+		return;
+
+	if (!strcmp(str, "paired"))
+		btd_opts.reverse_discovery = REVERSE_DISCOVERY_PAIRED;
+	else
+		warn("Invalid value for ReverseServiceDiscovery: %s", str);
+
+	g_free(str);
+}
+
 static void parse_privacy(GKeyFile *config)
 {
 	char *str = NULL;
@@ -1102,8 +1126,7 @@ static void parse_general(GKeyFile *config)
 						&btd_opts.pairto,
 						0, UINT32_MAX);
 	parse_device_id(config);
-	parse_config_bool(config, "General", "ReverseServiceDiscovery",
-						&btd_opts.reverse_discovery);
+	parse_reverse_discovery(config);
 	parse_config_bool(config, "General", "NameResolving",
 						&btd_opts.name_resolv);
 	parse_config_bool(config, "General", "DebugKeys",
@@ -1495,7 +1518,7 @@ static void init_defaults(void)
 	btd_opts.pairto = DEFAULT_PAIRABLE_TIMEOUT;
 	btd_opts.discovto = DEFAULT_DISCOVERABLE_TIMEOUT;
 	btd_opts.tmpto = DEFAULT_TEMPORARY_TIMEOUT;
-	btd_opts.reverse_discovery = TRUE;
+	btd_opts.reverse_discovery = REVERSE_DISCOVERY_ALWAYS;
 	btd_opts.name_resolv = TRUE;
 	btd_opts.debug_keys = FALSE;
 	btd_opts.refresh_discovery = TRUE;
diff --git a/src/main.conf b/src/main.conf
index 451a5281f..09e6c8306 100644
--- a/src/main.conf
+++ b/src/main.conf
@@ -34,6 +34,9 @@
 # BITE tester doesn't like us doing reverse SDP for some test cases, for LE
 # this disables the GATT client functionally so it can be used in system which
 # can only operate as peripheral (see also GATT Client option).
+# Possible values: 'true', 'false' or 'paired'. With 'paired' it is done only
+# once the device is paired, so that the profiles do not start pairing with a
+# device that connected to us by reading characteristics that need encryption.
 # Defaults to 'true'.
 #ReverseServiceDiscovery = true
 
-- 
2.43.0

