Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746850;
	b=4NZSv1tJJ+Pg5uCy+Xh3H90rSPh9JwWunkEMh63NpyQJW7KX/3z9UsU369GFzSwQr2Fo
	 teDocs2x3COr0aTZpFJn4T7Zl3qILdfNHV0gNpoPcweihp31J2aUUM4cZx/z/GNWm91pE
	 VebFJLFMXR19AoZjUKL+D/IYmczxjBaKSYr/qSuYSoxcK+/1t+w8G/oTs5xeIKQSPns8P
	 FPhVnfP3zDLDk0wRoRRtjJVSayXDSn7SITXZFS6s2BkXbX4F0lwSdMTre4U0/o3L99L9J
	 0ETIK1V8qAV0FniJLBpSWvfVcBys9WG1+b80l2x7cLJC9iE+bNIf6SjFE1MCSw0grDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746850;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=xCZgnUx5g+PXubNdkAoN9qomoUrtasRccLt/aL3gcXI=;
	b=aV0PBWIdSKjv/toMFKae6qSdW+6lnDhT+GI5wAR34NjTUknSJL6zcqM0qHgUx7ZTY4W+
	 BnsqltDaqhfV6xGa+N+8aEhm5w2/WGDaSugrRCEq13XbG5YqebxuHC+zOW1iCpRRtK9zl
	 yPSPwwOJ8Ls6DCNRPg0g6COH+k5iRwJHokfgOgVhdz6d7L78h7LM2+EHwAPTpmUNVBKNG
	 Do2dEowfjxbVUtO49Q4qdTyEb6YDL/Lwi3MtzMJhKMmiMjP758Xwm6ZhY1s9CTZdGDhdG
	 E1LoLzIz2kgnEulKGc9NQTZo1lfnH3CE/M//S86kceoFLzzPav+2I7tqLPB2hJ189vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=streamunlimited.com;
	spf=pass smtp.mailfrom=streamunlimited.com;
	dkim=pass header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=EQ1o3oa1;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34BB6606A31D
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 16:20:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34BB6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=EQ1o3oa1
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso55202145e9.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 08:20:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=streamunlimited.com; s=google; t=1796746847; x=1797351647; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xCZgnUx5g+PXubNdkAoN9qomoUrtasRccLt/aL3gcXI=;
        b=EQ1o3oa1cd1dGhi51JRt19+8oGH++XeG7GzLqzLozdng8Svx6/oDp+Oc+595Zo1X49
         h4797cQXcDrsyi0q5volK8+ZGcRLZvMT8mEmM7Q7G/x2EDwboyepnRzbNrDT6JtHzpCB
         O6Yh4e/QPmPxvDWril70xvSrCMp54VE5KemD4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796746847; x=1797351647;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xCZgnUx5g+PXubNdkAoN9qomoUrtasRccLt/aL3gcXI=;
        b=lZbWp1sM7vdBls8wljQPAC/fMSzuyqvsJnwun5BHIbeDRsNZZrzW+FMmbA391OU2Cl
         TTMmwx1NzwNDbsAJGS78JTj6DaJtrfhSaWnS8SSiiWnPLlY3O5jw7wBR+Dy00FXKKgoc
         Fc7Me++ThWSyr5Jt6k65GXVW0iY0RxeTQz4U/OxlOXbtlfASpsdXNEkLX1xJi4dhuFnG
         JzP9mA1GDcspWSR+6kOdZgWx+rqiXTNQMRMMzis6L1TXhAIJaMPlIFAC5l/KHPAv0LZh
         2QRfN0BcTqlZaRuIbUtnp6wyLojVpISuGa1/TsKVMHr6aGOgeAEfKmGPaaqaA5sWRvHG
         kvtQ==
X-Gm-Message-State: APuU4Z9LHgUMZ2NtIty7kcJPclkjooLBMV18Rbs+5YQW/BwGlM1Sy9Vs
	9cMWQeM9aZfVjXACtKF8pXJu3Zlj+4Izegz0ezgHATxP9D4fm1ulfM2S8qGEuLMkebyZ2kLkqPP
	SX5NP328=
X-Gm-Gg: AZFdTZdXWuWrNOiufYU1vNa6TuuI6fk6FRjFL+nPZGmKn4PKGTtA3vTdxIkrTJ5tgot
	DwLCYKD5gCsRf2Z7eRJQhR9fns7vr2cv8wEahmpuUIEyP0OiIxnYeBHXn//7Q4jeQFilyqjJ90E
	LmIqX8l1s68nAy5D9bOpPAAzXrLcwJxNF9ql8aOIIA5oAOqM4rMtLB8qp0RqAlIX/glRUCYZ3Yc
	f+hld7ePS/RaIiAffL+KFQJgQ0ctVWUYK8Ckkhj4vlNelrUhT1nITuPoFxG2lUYAT99itPRprMM
	D62Eyij5likKzkFz/jphIToUfp+Wz8rnIaxvM/m03EwAz/o4F5IZdtQXoh+gODiM4puDHbuxrhQ
	Qy5zNROmQigGEP6YZINZezAB+IeGg2IxzhktgLIuGCMm7tDmVjzorOAOcqXh1Rve+TDtMZxQMhO
	9PXKrS95xOTzmgzQZI8FeOoOklw4nI/a4fugp5g0BZdy+zM9oCQBvtYcaTfb+NHQT3q5gCMaryl
	x5+vhFZasQFTtoT/qOQR/0ITImrtqwiC3MfuFLcfIhF/irO5yfxwXHxnDsAAoX9mRq5qvE12JtF
	oc7+f2bEa7TkwOYi4CEQH5yElGDifeOg9FXvF7rwRYEYS8hyRQ==
X-Received: by 2002:a05:600c:4e42:b0:4bc:89a:355e with SMTP id 5b1f17b1804b1-4bc089a3a45mr51435125e9.17.1796746847332;
        Tue, 08 Dec 2026 08:20:47 -0800 (PST)
Received: from SMI-ubuntu.sueba ([2a01:390:0:101:924f:33dc:c6ff:1792])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c01020sm77613095e9.15.2026.12.08.08.20.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:20:46 -0800 (PST)
From: Simon Mikuda <simon.mikuda@streamunlimited.com>
To: linux-bluetooth@vger.kernel.org
Cc: Simon Mikuda <simon.mikuda@streamunlimited.com>
Subject: [PATCH BlueZ v4 1/4] doc/org.bluez.MediaTransport: Add Mute property
Date: Tue,  8 Dec 2026 17:20:35 +0100
Message-ID: <20261208162039.2591293-1-simon.mikuda@streamunlimited.com>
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
 

base-commit: 96e805a6b6bb052d4d2e3d73dc2b703f298b0349
-- 
2.43.0

