Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796319821;
	b=wrNhcM/WGcOHhwZGYEGyyWZd3QBHgfKGA+pUr9rX3GRhbPmIm9lD/CXzAirS8ogjaKuM
	 4hcd0woMOAq8btX2g1hWBMtIPwFlOdT5LqfQBc2h1RhXVjeMpY3Ch7Y5Vo3y/bqPtgiF8
	 WwJiAnSbK6tA6Fx9xOdnoht5KIsB23p6NgWLmXsfiUDuaM7FcV7VN6hiY2F0rmzUenu05
	 ZPkTPHxFz6ILEQQ9A4gsmiWdrPRJb+VtfBxO+2SMqJ7ptM7Io/EXr1Jzs53nczZJpEPfr
	 tOc5mVX1A2pxuaVTLxKFtFuoJpdx83wq/Md6bZvfAAOETu0SOFctdXHFUWUxNzhJZkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796319821;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=9X4jT78n41IScat+cPpOFfQhOshvJYFpC8IXPJkYutM=;
	b=JR8H5LBBNbQ1lEFqL2TVlfIY7tIhfTZPFazfIooKUs7a7If44iDogNRf99RiEgHGeeo+
	 QH3rn6o+f5J0JFpuKTPKkGDcDmkZ9fBIkfCuaNFKkHn6YtKTuOqW9ORsFyc/Oa6PKcWoZ
	 UB9LRr5M//NqUHRfmzTgAZMrygCeJKkCulzK/Ifxq2yDbtDckl6YBmFX5Vbf5QM+JR+nx
	 hWXdhUrhwpVF+rS906NmfzU42qnql3n3YqaLjZdD7P+F7bbYtc+WLR4bV+ODBZJnZ/NRl
	 AFLUY2MGP0qX1r6YE+uCKucWzszlgpJ8/yKQa0wxxICJbUkIFzpUfBOlht80R5+WKrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gH+hBObH;
	arc=none smtp.remote-ip=209.85.167.176
Received: from mail-oi1-f176.google.com (mail-oi1-f176.google.com [209.85.167.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E73F7606A32C
	for <linux-bluetooth@vger.kernel.org>; Thu,  3 Dec 2026 17:43:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E73F7606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gH+hBObH
Received: by mail-oi1-f176.google.com with SMTP id 5614622812f47-57728d859e9so36599b6e.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 03 Dec 2026 09:43:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796319820; x=1796924620; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9X4jT78n41IScat+cPpOFfQhOshvJYFpC8IXPJkYutM=;
        b=gH+hBObHIL9RY1Sd8WvGBzVWlTxoSTvUs5LHEXLINFEgfrVFLuSsi0cTAQxsivALsx
         Efv+tUVfphUURsdInX2Kb62FNOP2Twim7mOyvcP101f8hFpmUECE9V4SrLnksl5DrpA0
         3cSMRxi7uhCMjFE5p9rK2GpC7pmwMQ1IibXLUFTTjk3sCCGbBL3oIFYMa9sNO4CFUWbz
         WtyHZ4yv2BP4Fm03+enTnrWzmRSfh1RtACt53GUIBTpRH/9MauBp/BvF9NEmu+cCvv3v
         k++ts7dfI9J/99R09Lnv4GHNVbt3O86qmDv5w2w0P/bVt7WPMlH9j1gixPUTbTAlCbU1
         hacw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796319820; x=1796924620;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9X4jT78n41IScat+cPpOFfQhOshvJYFpC8IXPJkYutM=;
        b=gsFpVBWdEFSjZbLGupzCOacTcwxFJEiyfLjLkYrvQl2BNiT/3lNInI3gWrOAYmrM0P
         +VhS5Gf/qQblm6yh2TEmInkHPchBCH/IbYe6SVvUIo1Yz3lgG9I8gvorziJO/KQHGde3
         wpKwkY0jb1o9o6Y29neAEPRiTwU4M8ITNShNMMvgo8p6LvQy3PRHVYYZ2PGh6at9dpk5
         ZAqRvqXi8yAEO2hPwSHJ4Ve2jr24P9cEwbplezlzgkQOJhQeSqY5gmiS09gdPoRL7xP8
         R3yQY2XYwmQq4CcHQc6WHNFwvAuIGapOnZMHQ806JFZfvht22/sEAMglUglE2aIok6wE
         Ic8g==
X-Gm-Message-State: APuU4Z/qu5P+nzOQNqqFweDUXuR8YiX7mY6+ubSByHDKj4C98cXH49mF
	RUs5actR/Pjr6N4t1amXJMY1fyF+BuRohn/2vUbTlIqsgEpMR5t+5J1JY8QXtuZa
X-Gm-Gg: AZFdTZd2lSPE6QnXJ2XhWJlK5ksZNFc6gTTLaKhxW65CsQxIPI1HiA3410NHQAO1108
	iUSlYz8YPQZLqYKRqxFErifylHdxWrNkCOTQ7bDMD6PBcKhWz/gK/qXxmmybcL86oMtQQqcXTIS
	XnCdpFjFzSGdJ+F3M7vX49HJ0aisX4kOnlDaC7a7czoktJP6WhF11HB4Z1R3FkvvD2UpRbNXSDn
	+dm3YfAyXEsA/+34axepCnLQDkVvZdEvZfZFY9Rd4iwvl+CojGU6IhJWgIBtFPWogxdPCUScN7E
	OZmvwLil1RoItHNqVk7/JOS2H5KAu3RRfECIhKEywtiH+s7efhyIRsARcUORUIcAo/NIOqopqBa
	04G0V2zBpb4rgHnR8QJN5KyvsZKynQd9ysXczvZUHje6QTYLny6uAk73HSZ41Dq08RopU2Hye8L
	JOADmxcnfKOvrs624bI739Pv7kE/ccktmBpSgV85HbAxgy+oQ+I+8PQLvbeDZSwhIquJth5+AqQ
	7Gmd3hn/T3HMMcDBBXOkpWA2qp4N2jqisgk7xJ6VsovP0vdOwrCvjadk51YmQemBQJwx1IHoQXf
	pFIKOyRj
X-Received: by 2002:a05:6808:bc9:b0:539:df4e:2d25 with SMTP id 5614622812f47-57a0ac255c1mr48989111b6e.28.1796319818319;
        Thu, 03 Dec 2026 09:43:38 -0800 (PST)
Received: from [172.17.0.2] ([20.59.235.137])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc5fc97bb2sm38369540fac.9.2026.12.03.09.43.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:43:37 -0800 (PST)
Message-ID: <6b11aa49.a932eb10.299472.80a2@mx.google.com>
Date: Thu, 03 Dec 2026 09:43:37 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============6420321165038825245=="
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
To: linux-bluetooth@vger.kernel.org, frederic.danis.oss@gmail.com
Subject: RE: [BlueZ,v3] audio/hfp-hf: Destroy MediaTransport1 on codec change/disconnect
In-Reply-To: <20261203145544.153561-1-frederic.danis.oss@gmail.com>
References: <20261203145544.153561-1-frederic.danis.oss@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============6420321165038825245==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1230752/

---Test result---

Test Summary:
CheckPatch                    PASS      0.55 seconds
GitLint                       PASS      0.27 seconds
BuildEll                      PASS      15.11 seconds
BluezMake                     PASS      194.64 seconds
MakeCheck                     PASS      3.34 seconds
MakeDistcheck                 PASS      106.17 seconds
CheckValgrind                 PASS      104.34 seconds
CheckSmatch                   PASS      191.51 seconds
bluezmakeextell               PASS      67.14 seconds
TestFunctional                FAIL      957.80 seconds
IncrementalBuild              PASS      195.44 seconds
ScanBuild                     PASS      629.55 seconds

Details
##############################
Test: TestFunctional - FAIL
Desc: Run test-functional
Output:
FAIL functional.test_bap::test_bass_past_earbuds_transport_acquire[hosts11-vm3]: AssertionError: Failed to acquire: org.bluez.Error.Failed


https://github.com/bluez/bluez/pull/2971

---
Regards,
Linux Bluetooth


--===============6420321165038825245==--
