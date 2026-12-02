Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206008;
	b=mhfEI9vSRoUsWZug9PQ9TU8U1JYao2SQL7B2Iu1BCtIxFluluxGg/F34ul+7lnQp+q8n
	 jf0W47xeEftaO3Znm9nGtSK8yzpxXvw94dMaIDOXyPVR094LlGgrzbW/DD/sT5CjPMHcz
	 QRvp+zpWDFUslyI+QbBh7wTB31sAX6hSsGDRffq+AvLCmPRl19lWWCwrwMMJUwLnRnNTd
	 i0ckohhkQuZ4LanbVWXXxRbniK8ZgKlvFQZPG7slLSXZz/FtffMq1MIKyvxPcU18cG4NV
	 5B5fQllegimRnBBjqv+wOMNFoMriIkxsX+NzHQ0tMx84buX/eWl0rtrAZnKM3a0yK0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206008;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=d3ix2mLMLR9aVaDXLnk/25qag7xSC+YrWu1sHrgr/NY=;
	b=czA5yANftXypdR42i8/pKEi4O/cOXSgyV1ml2lz+ErgBM4GW+TnVyd03awwmDr58doZB
	 p5NHSWnDCAuHNOuUwvdA11kRX/pJbUCMgIPRsS8QcWCVOZET//tWTMQvUDOzJaQn3ps4z
	 LO09CbqiGrsIVJ0p79CCqcrOvA5RLONEj3/eT0JFkGs2S50M18FlbrCoWK9xSAi0UbiKq
	 cAsKd3VehT0U2Nvi2TVCH1jg1gPF2ZQ0NNUJP09b1ydiLQS5gWSj9ZRiPbvWZyn/zGPzA
	 Gd61hjhrXwo+nMJL42QDEmZOTE9T1sJpAoxU9WsZyKsqQN0X58g5e+cRdCvdBMioOZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0frvFdXE;
	arc=none smtp.remote-ip=209.85.160.52
Received: from mail-oa1-f52.google.com (mail-oa1-f52.google.com [209.85.160.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22A8E606A322
	for <linux-bluetooth@vger.kernel.org>; Wed,  2 Dec 2026 10:06:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22A8E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0frvFdXE
Received: by mail-oa1-f52.google.com with SMTP id 586e51a60fabf-4ada9579947so7851385fac.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 02 Dec 2026 02:06:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206007; x=1796810807; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=d3ix2mLMLR9aVaDXLnk/25qag7xSC+YrWu1sHrgr/NY=;
        b=0frvFdXEF7jeuMcKmLjx1loktmym/vhGXW82/qyhd1ebiNyTahz63Epo7okVetfaK/
         QEiHxk7AJ4Sv98iFvXo1kse2wXdgY0yGlmwviw3GGSHnXPOKKFhlO86mauWEqX1v50m+
         ReCm0WllnwprFLAP2QEKVf1XGDYYqX/Byjj85WKuQOcEbVyO/EHFLNFHVowVmSbql5l3
         suEgw9+0ilAls/6CU7XzaKgSLZuck11HQ1ERT4NJD6uYT51c9f2KQhm6awK3ERW5y6th
         HQjvagMIbuCHAV+JTWEthujTjcYc5mL62eyHJ/4NLZzL2sFp8pLnYGK7QYWahmyw444u
         MqHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206007; x=1796810807;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=d3ix2mLMLR9aVaDXLnk/25qag7xSC+YrWu1sHrgr/NY=;
        b=UEFrZ1Iu48rcHcZEeZOYd26PI5vTF7Lk8Bx3659qdp8MfAHaOmB6clsy+Myckquo51
         pTUmDIm7AOLmzAo+0QeMW4va4Ugu4wzY47adR++wV46UEUw9HoQkxMS3d7k3TtaytU82
         x6KNeKnFr6WI+Tr9U1Z8+X6n98d1JzdayXkixhA9PFxv0ycedhYXPpy8H4vHCYa15IHR
         M95bkv5WZ1lM+FncdUzMoUtQXYYXelCwLDKPFo3zkZiXiTIMPFkXceUmN/8FD44ey+05
         jR/2IhS9xXbYSCiRBtrAozjzSRCYgvigvVv1WRIK4Z7zFqVXaSXDZBETKneLFociKvdi
         ZbZA==
X-Gm-Message-State: APuU4Z9kFZVrg3gfVxvUa2+di+1E2xvLkBlXmRsggPNzZRIySfK0ytDT
	1pzvtEIOBmaI1n0UzkShFWi296WhdX5NHAdmwfflLcmGf16PCFeYRdoxHulXMw==
X-Gm-Gg: AZFdTZeTuIniPwgX2AfPUObQKA8yqwJ+l4HshAZboC6+KAwVoDEiB7ZdZedHtmSrjr7
	YinqUvhW8Qcz5Fda+NW17htaBXVaNBCR+Pm3F71uYGKfkYmwOIi2PeujibzVpwTXDBxSgNRygJS
	j0YADnpVY4XXub2Pfs2PxHIwCM0IALJ8dReo6Ps9kE4Tx4MBvs4EwGqAIFWb8Iz07A+NYWo19uc
	1GSlYJMpJVlorIeEWFfXGUShrK9/LyTcqhxEdP/AzWjhwFpeqvWqBL8O1/2tl1hoObeUKyjDvIY
	3PXiMB0gjMaV+vAXFCTfJGaR+oWNDy0a0iBg5GhRnEJQ6CTnUMxQioevnkcuTMlg+B70iZGPNIB
	e3n/auY3VTcPrkHIT+2NhLsF2HzOfoEqhvD00n9QYUVOtcq/Gt2zdgktTpRCleLMpVxAMTQ5qPt
	KiYWskGA+e8ceko9UsEid4hvzHe2UeV5d8ummc/X78KXAzJrKPuAYDiBemzlMILcjsIkquHpdK3
	6wCMXK6d1PVceN0/W1FJABeCntEQ4xcx8zQeh/3ehTjUct5ETrkC1+2vsCMU2Q=
X-Received: by 2002:a05:6808:130a:b0:500:5e36:3a9d with SMTP id 5614622812f47-57a0b44a3ccmr39684778b6e.30.1796206006946;
        Wed, 02 Dec 2026 02:06:46 -0800 (PST)
Received: from [172.17.0.2] ([4.150.197.213])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57a35c5ac5dsm30571087b6e.15.2026.12.02.02.06.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:06:46 -0800 (PST)
Message-ID: <6b0fedb6.af12d3bd.2ac852.ad7e@mx.google.com>
Date: Wed, 02 Dec 2026 02:06:46 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============7656706626728094796=="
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
Subject: RE: Fix GATT over BR/EDR
In-Reply-To: <20261201195313.3564498-2-simon.mikuda@streamunlimited.com>
References: <20261201195313.3564498-2-simon.mikuda@streamunlimited.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============7656706626728094796==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1228586/

---Test result---

Test Summary:
CheckPatch                    PASS      3.48 seconds
GitLint                       PASS      2.27 seconds
BuildEll                      PASS      13.63 seconds
BluezMake                     PASS      201.79 seconds
MakeCheck                     PASS      2.56 seconds
MakeDistcheck                 PASS      109.23 seconds
CheckValgrind                 PASS      109.38 seconds
CheckSmatch                   PASS      181.64 seconds
bluezmakeextell               PASS      65.20 seconds
TestFunctional                PASS      908.41 seconds
IncrementalBuild              PASS      291.39 seconds
ScanBuild                     PASS      795.10 seconds



https://github.com/bluez/bluez/pull/2956

---
Regards,
Linux Bluetooth


--===============7656706626728094796==--
