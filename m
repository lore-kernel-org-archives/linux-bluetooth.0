Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206867;
	b=h/WDHKg2cVzj4xkl8d33zib/RgF9WXI003byo8TA3y9djIaJxQupBGj1hwmkPAML5yR2
	 Vx9v5xvqngd6kPp+l8PLcXjNC18yRhBNgGp52Ahbu69aLRm93d61qEAMaOW8ZjqJMGFCa
	 Go+0cO9ziP2ZXHNT8JrP8H91gMVVcJnApHHNNP3fhftbngM1k8QasOha1bUxMZEpkjS21
	 bR+baJiCvUo7Vf4ldTKBvYRPG+w8X9QP0+hV4ZFcAWqSoFNMaQzbQ7hYSzzb5BC5Pfglb
	 yLEpaLuM45JNW2p3XgzV2kDrKem7L6+puUoEEpoI2v8O7cOLzG3R9+lQKZ0p34LkDFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=wq1gIlWBmCD/d+Dl6lK75+IXTiztWQ+oEGqkZWmuHkA=;
	b=AbN2q5cPBZwd8G2RrCVqQtKJuh2LZHznno4Dd75W9QR4UydZmnK/m+g7ePDVsgA+kVIn
	 aQS49ZNEYi4+QfHXdcenVgtKl+zYlOB1l7hagjXhsr+a76EzNnZudAggddhWW9bE8ElRi
	 jKZCT2W/0KMJeTB+mnx2DPGhkCN0W24XzQNpN9NU4/81Du1H7lTk8caR9MuoLvHnheu5T
	 niVlug1eQsGFnL9m5VO70rIUvUctmT04eRnrmCaqaqox5DjmGyujLaLqqcCy+QQYQGQTd
	 1n9CbqJIjpRpE4Ow7X6ubHl+pkqxMmyllKX+P9ilmmK/kqqpkTm/TJTO6yaJKp+69TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="s/9tHkia";
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B564606A31A
	for <linux-bluetooth@vger.kernel.org>; Wed,  2 Dec 2026 10:21:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B564606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s/9tHkia
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b542b4d7bcso2056786a91.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 02 Dec 2026 02:21:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206866; x=1796811666; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wq1gIlWBmCD/d+Dl6lK75+IXTiztWQ+oEGqkZWmuHkA=;
        b=s/9tHkiaa4HX4nt5zNzXWQeSEgLCPxVGy3ZhqOkfj/gayVUF+sjvEJSSjP/BDdmNUD
         qG1Ql09W+iAL83CTTNv6RmuqNum9wP/gEvfHD9k0oYFQdtN8iaD2lQ5sdhaXlRDU0isy
         x3Ecv7yOGIQzf8lKBRuaS/1Tvy87kxsLsq89da9g9dfX/OxdFrtMItXSc547sVl+D44Z
         Q+jeayHrdba+fwBSPQrHsvPJsoOEAoxQLEIMYCQGxPE0XuL0Bdapt6Iqnl31+bcS+l/o
         IyJZO/B2cYaUh3Sth7K+QYrwhwzlBqtxe2164itkxFHBk90EhXh0xANXcVcI3QHa8iuR
         S2jA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206866; x=1796811666;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wq1gIlWBmCD/d+Dl6lK75+IXTiztWQ+oEGqkZWmuHkA=;
        b=cvAaWYeLoHXinv96YZMQfJp6/cOSonpoBB/bKOoE/xPX7prFN40fHrxJiUjA7auava
         AQ/3wX5U8zFxX8btOSzkhGcm2vtb65IMwtCQHZXG/Wfibx3aLebf+r2xmshzz9p8Ed+p
         JlbTBqmOeHeHmfSF3ZC5OJgpwRTSiEx1zT40sFkZTVXSM7OUT7cn5LrbpcDCXxLXtgRv
         Oh6iNV3gA/N0s+Ok8gPddj7fRTeErY7qz+Cm/vCmtOc4KizTUYG3Cm7OBhGQsSVe2SCr
         /IKCPvES7H3HhC95+aD3dXe6Noqag5UDPQ3QXUX/0Mo1FUgJ/Iik+MvGlFF70/RTWdUT
         9AlA==
X-Gm-Message-State: APuU4Z/ZoYkh3CSpI174lrqs9b1pSkGDG0RV5kNt5SEN7CtCFPvl+mkH
	nXNNo7/hJ/mzqhxaCLwiTAE/X8uunUT8YMEdeE4LmkEfmiFbS/HKFEeCbVfZQQ==
X-Gm-Gg: AZFdTZcZ4x8efOwmZJM78ZoCNBH6kUmgzhfr0M17isJOgdpjnNWdfMFM0rJAZRyyZuf
	8DOzyB2m3eRQmQlSckFtJ6mUDwW17UzWWaM7zE3EPb7czgNQZ7Rh+w5EiMI0feB4cWcNRoP/KYU
	MITfU1U1woeaRaW+OVN/AVWioc3XhWmbbeXQOfR8B5zPE01CrswACk/4HH5xjBCaB7+Q7cGNfjl
	uTqpsOoz8Q/J1jjGBHyZzRbjans/pOdPODAvu/2c5prVpvJ4a4WgAJzvFPuaglzeGYMT4Vb3CqY
	jNqagUSJz87MuKhcnQ1ZflJHDjSNGcMr9+COdkyXyp4w2kDZBAe3WCVrXtmz/kWEn6aS5NXL0wF
	1WZ8XAfR+Kx7nETITStiySt9B+GbIBfyid9xFvi5OjcstxhnKEA1mQVA9mMjvqu3S9hwTJZTsRt
	ky/HMrHGr9Ff0VMYtj+ZxZQSrK35T1BxsaF8XBpWHEfJV3Jl1yPI4aHw/Gp1It8gd7TcIaUz0vT
	xSc54bNSCcdikPGBAdEsTVffXN6ENkDTRPGYTzhBPkA8ZU4ujpEYyTu5RhA
X-Received: by 2002:a17:90b:50:b0:3b0:9e2c:9b5f with SMTP id 98e67ed59e1d1-3b41c7b6044mr41311898a91.2.1796206866396;
        Wed, 02 Dec 2026 02:21:06 -0800 (PST)
Received: from [172.17.0.2] ([20.29.247.0])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cfebdbasm21703477a12.13.2026.12.02.02.21.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:21:05 -0800 (PST)
Message-ID: <6b0ff111.98fc003c.2493ef.02f2@mx.google.com>
Date: Wed, 02 Dec 2026 02:21:05 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============5484526442297603197=="
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bluez.test.bot@gmail.com
To: linux-bluetooth@vger.kernel.org, simon.mikuda@streamunlimited.com
Subject: RE: [BlueZ,v3,1/4] doc/org.bluez.MediaTransport: Add Mute property
In-Reply-To: <20261201195301.3564236-1-simon.mikuda@streamunlimited.com>
References: <20261201195301.3564236-1-simon.mikuda@streamunlimited.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============5484526442297603197==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1228585/

---Test result---

Test Summary:
CheckPatch                    PASS      1.44 seconds
GitLint                       PASS      0.79 seconds
BuildEll                      PASS      18.18 seconds
BluezMake                     PASS      273.55 seconds
MakeCheck                     PASS      13.84 seconds
MakeDistcheck                 PASS      137.30 seconds
CheckValgrind                 PASS      332.07 seconds
CheckSmatch                   PASS      249.63 seconds
bluezmakeextell               PASS      90.12 seconds
TestFunctional                FAIL      1166.40 seconds
IncrementalBuild              PASS      301.71 seconds
ScanBuild                     PASS      960.53 seconds

Details
##############################
Test: TestFunctional - FAIL
Desc: Run test-functional
Output:
FAIL functional.test_bap::test_bass_past_earbuds_transport_acquire[hosts11-vm3]: AssertionError: Failed to acquire: org.bluez.Error.Failed


https://github.com/bluez/bluez/pull/2955

---
Regards,
Linux Bluetooth


--===============5484526442297603197==--
