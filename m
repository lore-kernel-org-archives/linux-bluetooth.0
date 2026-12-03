Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302319;
	b=xzFlNWkY3SqoOY2EZZ9dSdRLSGYdyUa9L1BueHKGA/P2DOYv0fpw3RM6BfI4l5gcOKSb
	 XGQ74dbDIAdqiVZHinH6Yt3MBPN28LkL6gPmjAN6BmX5IymV1q6cESZg6EXPa+qL9OlCd
	 4Dwi83eT46Wvz52y4EETF8E+hR/C+7GQkbddLljwJhh0YNh0NovjrnvXS7uQVn14voy/e
	 jIXTelURQ4a7glRzNuGbCy/1qrL/+x3Of4PR+7+2u36PNk+JrCNW8fLLKKOHZPr7+txA0
	 iOxOjEmZfQKTCtij9Mq87zkKaN8xq2ikr2TbhKffyv5RANIgFAciMRu/vKqN7mUE/Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302319;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=HqObu8qj7Dth/e7HAeISQ4RtWNL33FUh+TP1RnQ6atQ=;
	b=dStnUjwrWNayPcnDRlyaC/WYe6QkU1gsnZFeriA+/rR9+k7cYAivDwOW+Ot4NuODX86y
	 HU59L9n52JPOPHcjLrM7nGr1xt5qbgTvxbEnPvSKiAxLYDeMYmZ9ju0LNWxzsgf5b5PN0
	 yjK75IucASD6uHsg0NmNEX3GjAYGgvnUDYoyJSQVD85zK0NNb0gcsFvVcpef/KTbHvAGf
	 hoYWvAvrFUZFinMZkTJUqPMzTvlaralK6mEc9nIAvxnRhybkf2jEpUdXJ3Vpgy70zp7xJ
	 +7FD4cz5pfVC0Sa+fr/mDQ6ULeVH0Q6i7I9eKjX6bYnzFGuzi++RuDRD0FOiM/h106Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="kI7yRk/Z";
	arc=none smtp.remote-ip=209.85.160.44
Received: from mail-oa1-f44.google.com (mail-oa1-f44.google.com [209.85.160.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09B05606A32D
	for <linux-bluetooth@vger.kernel.org>; Thu,  3 Dec 2026 12:51:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09B05606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kI7yRk/Z
Received: by mail-oa1-f44.google.com with SMTP id 586e51a60fabf-48ed188ee81so7458368fac.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 03 Dec 2026 04:51:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796302318; x=1796907118; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=HqObu8qj7Dth/e7HAeISQ4RtWNL33FUh+TP1RnQ6atQ=;
        b=kI7yRk/ZBwwcu1WV3+5af1d01dhc4oADT5nd74nCcaGf5Wo92U62gR5PaYp7oBeqBf
         TB13kVg5WOpsQZR3SUZLKxeXC/zZdcnFrjGVaNDgsITPUvIpNpZS312y7LuHjecwmexd
         FnTjK8HLczPeQ9meMoB00qlnYobIw1veyatNGcPsskbx9pMQNOtE0L0irLTihRGG9tVy
         QAqk93SV3kcAEDC1GNUi/WsWT1GeLXPUNTAUzwdtn7QB5IXceWPvSJTbuAeindMMnfnL
         zW1VZfg6rCtAOMdsWnjI245fe9t3hIZOYcSjkUVbC6okcacldk/iz2XPUHQtl0BVIi/c
         ATOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796302318; x=1796907118;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HqObu8qj7Dth/e7HAeISQ4RtWNL33FUh+TP1RnQ6atQ=;
        b=V8jo57KXq0fpMXrbM5kjfFdFRvl126rrrsYER7W9a4uq4XDr/IyWx9TXUIaNu5Vzi2
         n2usKAFN/AmR6pZlA59ACJwZTgGTKTIUXljwJXGkdcofkKSfbxvw9BaOKFnGUuvxT37R
         aoImebCLu3h6Zw2IFBqjLgbWANCg5dSxsbO6bngTsO86vgn/Ue66Q3ULv3ppiBuVNwSi
         5OAUjIWxKhzUzEIL8DE11JXh6h3H8Tlq35IolxyNf6XN94dKDaevjw1NsH+jDOI/svgL
         XUATmHIotx/NQgj6au4dRaFeF7Gynjdk/TqrH3XXOyZR132C58TVvolP9ZYSjOnzASHW
         SnRQ==
X-Gm-Message-State: APuU4Z+RJjWQJAj8eW4bBUXRlgtIIeJdPtnhnrCw3lmtuV4gC9feuWiE
	j0NQ66KfzTodLh0JJg8spaZY2LMu5x6tX1I5eNmaOJnNtBRWMvl7BDW9ifrwFA==
X-Gm-Gg: AZFdTZd1nyeIkpuKcMeLt7BZxsMbZYP0hVt2YU5H4f4o/SEvATy9q95phYCxro6Z2CE
	cLxzrkPz2QhBCAL5usX8AjayiEAR/S9YWx54wAD3PZp3ka1AltJn4lhpr1tS/dEAr/SnCMmOykr
	HR0zwzh6dp5HdjI4xfF78x0IIzCIKq0tjwEbZR2OPO7drOWxZoKiWpZETb9LI+BY1Iyp0VSoHfT
	VSDJb+Oys9t/ZSrmQhGR1yAy9QFklQXDYD3Zu1CXUFR1O5kW47M5JSrFAQyQ7mmS44IqDBzCrc9
	w4Oz5FRyRNROYcPmwNncArEBcIj9Y8UWZBrzBeRxoIHa49UM0Mhu/hp5zKnCQkgLP7mUcMVpDVC
	5E80MBaoDREYZL0myJU+y3hATn0H3awtUNTspSJilc9CfbqR/43JbQH0dq0whczT80MzKSW+RBr
	TNQ1xzDyZ925JDhgVvGtiREH2Xqya/UN0UIFKaJ+mtT8TeCwa8LDS+IjRwjKMlkuh3mtyhuXMBP
	f8sEdQugNtcvnjHvRf5Z0hy6uEmxt45R6Giyp3zboNBiirtB4RQ61UJsTSy61Ip
X-Received: by 2002:a05:6808:1387:b0:4f4:b62c:a3d8 with SMTP id 5614622812f47-57a0a937f43mr49498519b6e.33.1796302318040;
        Thu, 03 Dec 2026 04:51:58 -0800 (PST)
Received: from [172.17.0.2] ([52.176.125.122])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57a350548ffsm30838537b6e.11.2026.12.03.04.51.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:51:57 -0800 (PST)
Message-ID: <6b1165ed.fa8e1b74.325e02.a854@mx.google.com>
Date: Thu, 03 Dec 2026 04:51:57 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============4728262550627857576=="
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
To: linux-bluetooth@vger.kernel.org, nauta@google.com
Subject: RE: [BlueZ] midi: Fix stall when timestampHigh is zero
In-Reply-To: <20261202180142.3189154-1-nauta@google.com>
References: <20261202180142.3189154-1-nauta@google.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============4728262550627857576==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1229807/

---Test result---

Test Summary:
CheckPatch                    PASS      0.40 seconds
GitLint                       PASS      0.28 seconds
BuildEll                      PASS      19.98 seconds
BluezMake                     PASS      308.57 seconds
MakeCheck                     PASS      0.99 seconds
MakeDistcheck                 PASS      146.36 seconds
CheckValgrind                 PASS      154.13 seconds
CheckSmatch                   PASS      313.42 seconds
bluezmakeextell               PASS      99.72 seconds
TestFunctional                FAIL      1260.53 seconds
IncrementalBuild              PASS      310.66 seconds
ScanBuild                     PASS      1185.49 seconds

Details
##############################
Test: TestFunctional - FAIL
Desc: Run test-functional
Output:
FAIL functional.test_bap::test_bass_past_earbuds_transport_acquire[hosts11-vm3]: AssertionError: Failed to acquire: org.bluez.Error.Failed


https://github.com/bluez/bluez/pull/2969

---
Regards,
Linux Bluetooth


--===============4728262550627857576==--
