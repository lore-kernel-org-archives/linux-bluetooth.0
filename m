Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796154804;
	b=bex7j1TDlWE0LP+WX73568wDPezmxEqt2z0terdMW6txnLnsdvo63DYX964j2+vwlM2C
	 CwgcJWnuL7xEhXv7jnx7zBml4U4J0pivH9rA09AX9HtaeBoDiKeOMIYVVfGicigmnZoMi
	 waOD5TW7EtWSJN8KZIxClP7aUX6jpPggEvssXLHdKmjrvgQ9pom3bC0TE0j+qBd2Sap8o
	 INRo/fQXCHw3/KjXyUB9Rcpq7AhllnG75wuO6mrK2zvcsQEfPNdA1NI2q8L6GwP/RM3iN
	 1QWaWLIeucavk1GGytZTzTcfB+PoH9jBhn2WIepd6O9V7GUiVo4JH0BivovH2sZ6oew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796154804;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lfaKm0GL0s/bLtG8+mEacYq/TDdqe6UYG5BwJ9JpsSg=;
	b=LpCKES0VS9y/swzSxcvSBacb6kV2hzBFmvlTZRCsXDStF/NWnT3RplytXgBXPZ3xhF0Z
	 KLzI5FW54lOTqepqEY4SjKjRB+eTbBZC5qqozw27JlqouB9prnxSyn4ovgkj/dWsnf828
	 J4c7ogxa/njDCmpeTCeOOkvDIX35iFFgntolxB/ZJdqPht5MSdMcluBUceXMaxK9Q9gFV
	 9e5qDoFkBYwgIekuxhNUt4pEGPRfy3ziVHBABU5oax/bvcXwEv7FAYuVdQmBIVrWdYWnw
	 ON+wuQs+r/hbfIJQBAOMLH5vtBmUkUz4OQYiRYDisKhMPOJ/xOav4kkFD4Scdzgr8rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=streamunlimited.com;
	spf=pass smtp.mailfrom=streamunlimited.com;
	dkim=pass header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=HvVpYLp1;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F20D3606A325
	for <linux-bluetooth@vger.kernel.org>; Tue,  1 Dec 2026 19:53:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F20D3606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=HvVpYLp1
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so7273298f8f.3
        for <linux-bluetooth@vger.kernel.org>; Tue, 01 Dec 2026 11:53:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=streamunlimited.com; s=google; t=1796154802; x=1796759602; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lfaKm0GL0s/bLtG8+mEacYq/TDdqe6UYG5BwJ9JpsSg=;
        b=HvVpYLp1E/naxituqliUyJTDGpwNezx4xZkFStx5bo9nBF4oTyC+vIx5QcFmh7sddD
         Plr69Z6VvSRHtpw80oFeOn405nsLwYUSvbhAFATcBIpHMYUViDFNtf+cAHwPynAzgTsF
         nAqYlBdz5W/ZaBdvdxg1Fb4gdAFt5wDlfOe6I=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796154802; x=1796759602;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lfaKm0GL0s/bLtG8+mEacYq/TDdqe6UYG5BwJ9JpsSg=;
        b=iWfuI+NcsMCzHKGgbnMxOsTPYSngytfu7e4FTZXpO5io7B/+7QFxjedpiieWSHgvnR
         TpGsZEs2DFFWVDUh1vkc+q0dtLkQOoW2gGFd3Fb1ye5PTn5stEGa60n1U+GdJcCj61b1
         WMnHjkk20SiF8OMswtHjFGNWEr8XTjJs1KnRW/1FkPZ/3oyVfi4YI2cow17HvKBbS0FT
         98KGDkP+ml4wXVTuDz22FacZ1NHO4fXqZq6uY4Xb7TjZZARLClLSyuHvWe1teB7sUL/X
         7zLBQg639kBzNgtkraC0IT95VDpu4bNLGX3G1QJkjyqnKBS1etn2HwmC5lxZUbVKop2W
         h8Sw==
X-Gm-Message-State: APuU4Z9lYEqqYK7Y9WIkySLIh7xyQqaGLbA7YxqztDsEjGDTgTEV/Nn8
	aQYCiy0bDFV51W7HNW8wgrxoIIOswayOW6bhRxh7/rL0qukWPdXN8B/1J7o2459lTdnmvHR+qTc
	yHp4i
X-Gm-Gg: AZFdTZfgJW2SViAwRML6uEMjDubghGs/CkUq4wwIrxJcE2xAe7rbKT77UWd1qncy/6f
	XjL/DzyXQTVZ8QCAGd/DTCPOQWNmo9CyULSzSTsJZH9sm5BfvgZvFAUtnDV4tl0MUMhSHln2nhx
	EWFYD6v6EmqSnHCYn5Be971MOTeaFidGPiSdLdmM2WzET5DC5b9I3ygFoC0EeQPjECmvQxIcSU7
	Ql4BnNOZQiaynFxaG+JzBFGfcKIfqhsUuZKP/xfpY4o1v9FDIgPOMxbN7g9IJ8fT8Pyi8hG3J2v
	54slFfeUYXusV2+rx6TRdOd2wlfvlvE29pwMVCMMVvDj//6cY1Iv7xYZBUxnIxRiL1pUtKiXWWy
	lGw47d3SB/TjnrRqW7KKnx680hqxHV5UHT6AGmp2jbIdLoxNvfPB4CVA1Rk8ys9uhc7wSOvDE3O
	kP7/U+QuRB4bYdpWIY8/cp196krHABJ1xzUJfYuIhVHccxGvN3RT8rEUdEzkyfG+cKxZR2dnFsh
	EvxNFv03ApdC5z1uipzRghKlOf4oUIzRY8G5HuXUp1FFxNVhGRSeFoSnOfZpAHLX1wIK8ftVawn
	SszCTkf1VrnmuGx9aX8zBY8ptGSVTlIfccMbor/ovNiNvCUenRCB/9ZnulqWO/nVaQ==
X-Received: by 2002:a5d:64c8:0:b0:493:c0a:507d with SMTP id ffacd0b85a97d-4abaab633c7mr80992166f8f.1.1796154802425;
        Tue, 01 Dec 2026 11:53:22 -0800 (PST)
Received: from SMI-ubuntu.tail1789c7.ts.net ([2a01:390:0:101:ee93:d613:741b:a9ba])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa3882sm71343451f8f.49.2026.12.01.11.53.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:53:22 -0800 (PST)
From: Simon Mikuda <simon.mikuda@streamunlimited.com>
To: linux-bluetooth@vger.kernel.org
Cc: Simon Mikuda <simon.mikuda@streamunlimited.com>
Subject: [PATCH BlueZ v3 7/9] device: Don't accept LE profiles over ATT on BR/EDR
Date: Tue,  1 Dec 2026 20:53:11 +0100
Message-ID: <20261201195313.3564498-8-simon.mikuda@streamunlimited.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201195313.3564498-1-simon.mikuda@streamunlimited.com>
References: <20261201195313.3564498-1-simon.mikuda@streamunlimited.com>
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

When ATT runs over BR/EDR, every profile accepts the GATT services found
on it, LE only ones included: BAP reads the PACs, VCP, MCP and BASS
attach, MCP creates a player and RAP a ChannelSounding1 interface for a
device without an LE link.

Skip the profiles of the LE bearer when ATT runs over BR/EDR.

Assisted-by: Claude:claude-opus-5-5
---
 src/device.c | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/src/device.c b/src/device.c
index b1e7a35c6..0d6f2a4ce 100644
--- a/src/device.c
+++ b/src/device.c
@@ -4813,6 +4813,19 @@ static bool device_match_profile(struct btd_device *device,
 	return true;
 }
 
+static void device_accept_gatt_service(struct btd_device *device,
+						struct btd_service *service)
+{
+	struct btd_profile *profile = btd_service_get_profile(service);
+
+	/* A profile of the LE bearer doesn't run over ATT on BR/EDR */
+	if (profile->bearer == BTD_PROFILE_BEARER_LE &&
+			bt_att_get_link_type(device->att) == BT_ATT_BREDR)
+		return;
+
+	service_accept(service, btd_device_is_initiator(device));
+}
+
 static void add_gatt_service(struct gatt_db_attribute *attr, void *user_data)
 {
 	struct btd_device *device = user_data;
@@ -4852,7 +4865,7 @@ done:
 	}
 
 	/* Notify driver about the new connection */
-	service_accept(service, btd_device_is_initiator(device));
+	device_accept_gatt_service(device, service);
 }
 
 
@@ -4914,17 +4927,16 @@ static void device_add_gatt_services(struct btd_device *device)
 static void device_accept_gatt_profiles(struct btd_device *device)
 {
 	GSList *l;
-	bool initiator = btd_device_is_initiator(device);
 	GSList *services;
 
-	DBG("initiator %s", initiator ? "true" : "false");
+	DBG("initiator %s", btd_device_is_initiator(device) ? "true" : "false");
 
 	/* Accept in profile priority order */
 	services = g_slist_copy(device->services);
 	services = btd_profile_sort_list(services, get_service_profile, NULL);
 
 	for (l = services; l != NULL; l = g_slist_next(l))
-		service_accept(l->data, initiator);
+		device_accept_gatt_service(device, l->data);
 
 	g_slist_free(services);
 }
-- 
2.43.0

