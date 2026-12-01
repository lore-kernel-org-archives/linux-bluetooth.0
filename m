Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796154786;
	b=ZibuJ6+Z+MVomcgfFKBRO65/IsTPAOH6gLIpTsl8pws4ppi7LmIEVlJDEyAbwZqldXeX
	 pv/MvjDU5WRXJcfpfJR3p+MPnowjSVeUOEUqs4FCsro83SBxz5+Z6V2ek6D0xJpgOc8v+
	 MRRiAiiVNuCLnFvBHgJUnQemmBRaANZ76LNN0qjmV573/4epyVPXdsjmtb5GzOB0bk2ol
	 ZtZpQFeJ45Wh240k7uasLGlNIuDwQbpA1WkN8+6a0NedLTzK5DEBrrmER1wkwToNHLeJy
	 8a4satgT3kdsKm7xuRScxi2Sh1Xb5v9/ZNMMszwUuwBPH3YcEEJweDkiuHN5VcSJ+rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796154786;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=yL2zi5xOwD1ToZXg9/B/kIZZlVgXpc0apU1ITobRnqA=;
	b=La8JQeYqg5BAzS8ZV0HBA8PItZKI/P6e8a2WvsWUpLrhFKs6NGwzaCz5nLzbMTNnhnGK
	 suEEwThdUCUIzzAa/h575X0fzDMKts4E9n3HdNbq7VRFDIN3JTba7jqTtgUfYx4iKeZKl
	 EtDAp4E64/kputPyeSBFZD1U4N2fZYtGOEtR7IDt/AI2yCBHLRdTCTue7j+6n3Vf/TmEo
	 L3SZ7BwVTiFud2yTkAo83NjxS9G0QK1Vk18asWrpZcg+AcLpFzgo5QcfpYRkETXjMvKyl
	 M0yakccBUAPoeImwVs8+W7ZUt+Dwdst5Jrx+Y+l6SclprDGNQ06sG6DF7aWauKffwEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=streamunlimited.com;
	spf=pass smtp.mailfrom=streamunlimited.com;
	dkim=pass header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=j2OKLtor;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32344606A31A
	for <linux-bluetooth@vger.kernel.org>; Tue,  1 Dec 2026 19:53:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32344606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=j2OKLtor
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso61776245e9.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 01 Dec 2026 11:53:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=streamunlimited.com; s=google; t=1796154784; x=1796759584; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yL2zi5xOwD1ToZXg9/B/kIZZlVgXpc0apU1ITobRnqA=;
        b=j2OKLtorvk2zhqRvXnLZqxebCqtx8N94yV2L2Zk+2qZBBWO5TTgityTq3S7K78nOyz
         lFvKGuoe6lYZbBUtfqXz/g03T4E7i6RpIrCQ3bxbfm/+hnTkcqQHIdOWGiY2l78VRdJp
         IdzGTWPJXwYule37nZqYvM4R4XhJBH0uINHdk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796154784; x=1796759584;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yL2zi5xOwD1ToZXg9/B/kIZZlVgXpc0apU1ITobRnqA=;
        b=l7iE2nylNtnHSyqHj0BajzzOQxMZXdogiu1P8q/Mth+WoIs88hiuxut1Vy0iwrgHjg
         i/nIgap5eiaU3PVweXTshgQs14QgMqz34O7La2bXKzDVbRcRoargLR8K/WEjTnHaB0Az
         2L8HeVSiVkRSW9NG9AW0O55huIGAVoj5Pyvedzv79L7WwLXIWN1WLDWh6Qlj23bRIpdI
         F+qNo9MIItswF7iSJTWjtOhPS5cIdanA34u61TW/kAI8LtRJKtCG9EKTfkBGF0m9ejdG
         yT1aDEiRTKigD3D50AqAGwa+alfrkmQjO99Q8lcAfkm9lsU/Qq9YVC+Q7FLC5i6c1Pra
         IH5w==
X-Gm-Message-State: APuU4Z/p0cCA+p9JoDa0I5SWYN3EMMD0DrJbJzSDGOz1gKomDhUqngXb
	jvb+wLxEd91Bo6r59xpXI+J/R41YCkwKoKcurLechNp0YmRILn73oReBr/JKa+Z+yuB578lcdkx
	//SVG
X-Gm-Gg: AZFdTZcwL6FlIkyJqvXwAGjX06bMFF3VP17orm5+uJW0tJgg9kJCidOHNhWMas3/7DV
	pAM9a9LPOXdAAkCzW7oerd+rQGY8Y5Xaagoj3FjNEW4WMB1N43kp9ThMX6Mexe0ipjdXc/I5tb5
	VdWwKSGqA1ftihA5x88mHHeRUjzmBSrxUhT+x/JSJvxuQm8BaGjSVjQ0RL3zxD2yXHCxQLBWQqd
	cjg+fBQMLG3v6DEb/xLTVA5WFwCRutOSh4XKnLxu111HvQSErs4AznXyJbPQsiUNfA+/02MjX5x
	D+EZDxvtQAo55ux5Jpv5/ysW24zwUllPOliqOpnrTZ9PadxZs1W1HL30zeYcediF+VzD0rq3U4g
	I9zO+Usk8sauRkdmxYe2GLydq3xAf6N0A1sDEe5j35/yRpShg/BjbILHCgoCDWIPsfdyzm2ueUX
	Fh9g248rVL3kPqIkt3LUWp8zHpMEbG9HUMpiA3pIyWGKnHdiqzZoKIZnWJk3iIiQSFJYes9oZIm
	cJ3byjjtVYSFt55QpLCJmUmC7R8NwmrAvrUWd64nntAihW91enEKasFIpddNobV/heCGj6XZ/yr
	opL+rr83Fu1j2++hq+fY/E7c4FQ5b74/nCopiWolrUWtadalPw08Ix/nUEl+IfqD9g==
X-Received: by 2002:a05:600c:8210:b0:4a2:1a:a116 with SMTP id 5b1f17b1804b1-4bb887865b5mr766069035e9.0.1796154784614;
        Tue, 01 Dec 2026 11:53:04 -0800 (PST)
Received: from SMI-ubuntu.tail1789c7.ts.net ([2a01:390:0:101:ee93:d613:741b:a9ba])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884c3063sm982977105e9.15.2026.12.01.11.53.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:53:04 -0800 (PST)
From: Simon Mikuda <simon.mikuda@streamunlimited.com>
To: linux-bluetooth@vger.kernel.org
Cc: Simon Mikuda <simon.mikuda@streamunlimited.com>
Subject: [PATCH BlueZ v3 1/4] doc/org.bluez.MediaTransport: Add Mute property
Date: Tue,  1 Dec 2026 20:52:58 +0100
Message-ID: <20261201195301.3564236-1-simon.mikuda@streamunlimited.com>
X-Mailer: git-send-email 2.43.0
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

Add a Mute property for LE Audio (BAP) transports with a Volume Control
Service session, next to Volume.

Assisted-by: Claude:claude-opus-5-5
---
Changes in v3:
- rebased: upstream now notifies Volume State on Mute (7f8bdd8ec)
- shared/vcp: a server session reads Mute from the shared Volume State,
  and reports a change only when a Control Point write changed it

 doc/org.bluez.MediaTransport.rst | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/doc/org.bluez.MediaTransport.rst b/doc/org.bluez.MediaTransport.rst
index e50ec3f20..35a227237 100644
--- a/doc/org.bluez.MediaTransport.rst
+++ b/doc/org.bluez.MediaTransport.rst
@@ -160,6 +160,16 @@ Examples:
 
 :bluetoothctl: > transport.volume <transport> [value]
 
+boolean Mute [readwrite, optional]
+``````````````````````````````````
+
+Indicates mute state of the transport, only present for LE Audio (BAP)
+transports backed by VCS.
+
+Examples:
+
+:bluetoothctl: > transport.mute <transport> [on/off]
+
 object Endpoint [readonly, optional, experimental]
 ``````````````````````````````````````````````````
 

base-commit: eecfd959cf5ae9a24ee007975439747779804be1
-- 
2.43.0

