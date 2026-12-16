Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435285;
	b=dRJ4Z4H0jvjFzBabhr6+bjyfzBpFEY4R4Ch1u1XIMaeDilfycGftGwBTAQmB7x04Ivuq
	 6pPDuUqJhx7YbDr4zgkctOIbCttBj269cQAnSVEUBwbbZcicpZmhsx/55/mpkFlSa11EF
	 cZctRROk26zf9xH6c87t7IWt2qct5MNBVRsoIjHfA+7qGw2UHkPfoRPSkxU5cYsX58YdP
	 EX2IMOYqEllGeV8wQSvaVZrClHdqiBUgvOD+hJMoU4Cic2AF3JQYahWcveYYCcFd1VEa7
	 XiLdakDORsnhkL7EmxBECNxZ2heDlaVvpCQcOOx4JRD1Hv31MvbByh1F2qHwUOf11Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435285;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=Wm3L9k2a3sVsK1Axy0da04mXe79JCWc63h+AgCLLcH4=;
	b=hPV8WDUb2fAO/Q4XM3TawVh2t5j+VudM5T7dTQULcbj+Jn6K0QdaonBy6s77zFz7ewCt
	 1qCuG7Smqh4iOYogAQIEJsCWFE9HmfTFTOdQa9aVroJ3OoGdXSc4Fe3SvnyC6/aypya+U
	 xI02I8yp3aV+rV7rERVf1/jMk5a2lrvYDGtQkYD+GxwqHl+NREqRZSOi1+nAXYXyRt6oO
	 wmjlPsPR72byTYSLGNqEaNKeIhlkVtUzABcxVqeXeK28JrhW3rHyDo/ACD8wUw2xdZ5Z2
	 29QQPIpJCCffMHYRFigWw3idZ4powNGydaSNTQsx8rT8oxaEE49QKPCLiYZmQEQ/4/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cg+vwhMs;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16343606A322
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 15:34:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16343606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cg+vwhMs
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b564fe29cfso1168698a91.3
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 07:34:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797435284; x=1798040084; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Wm3L9k2a3sVsK1Axy0da04mXe79JCWc63h+AgCLLcH4=;
        b=Cg+vwhMslpzSDNCJFZ32o9Dzfu7dFudihy/AMp3BgzHmho43IAiclOUd5tFCGwnQ2u
         GgX9U8mBOi82iWbzujsBr80kpF2mO/NxY4MOtrUQ7jUR7+soq57lE9SrQpJEb7Ibi5B6
         d9j+0WPGPOHOFDiA327sBORIRpPwwlnkT4WPitKv/O3lWh2s71tgNt/03jWwCe4LaBom
         vdBZS8IAyT45f39qPUd9ouif3fKDgHLGfLOrpBpuaAz0BaYGdHNaBV85tfgghHBcdzFf
         c9ywC+ty5Vj2xCkD0EkOv/yRKDR8Y4DKoPa/YSz2Dj3/c0qsCKUn9xMfNHFRenx2R6Nd
         BL9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797435284; x=1798040084;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Wm3L9k2a3sVsK1Axy0da04mXe79JCWc63h+AgCLLcH4=;
        b=LUSNRpunRCbbt0cFhBOJqhhbqEjSxdPJFqQ6q+H8xpynNtLKgTMij9TDVb/6SCabeI
         pMD8mWGXo5acSh2atMEHSfK+qVau8HaBbzY9BhPapK33mKX1s3EMDTgjGQtmfZmQ2Bhy
         fHzh0T8OLUJDeLClT4maKDRB6nHbnZPKwU1ifCqeezbMlBROdfwu5NYVyD9MOyCHGrku
         a5QGyQF8wu0iOXB8pSKJVuGeXoQmU/kkWaP+fXsKQQA4pdZhRsCj2IBWYlLrAX6sW1V8
         MjYckQ5h+eLAXg7FTNIhUUO8fkFxlYDFIGqpchyQB6cdl7IM+ubGDpy7O9P30CVbe8iM
         3G/Q==
X-Gm-Message-State: AB4q+uGLYDbv+3rh/7C1sd+yDGqbjYwR+CeNSwL1gRFQXrQISlFIc73C
	wdQn0XuwgiktGZzUwQNub8s+GMqEiZHRzQvv7UNei5TGcQ5aJbJiDWd89zMIWQ==
X-Gm-Gg: AZFdTZc/Upuni3YP7y2iALIdoxMtoKlIy3f3qcwRsNH6ST5E5YU4F1uImjaBBu7lnss
	x6QNHiV7Blaw3ya/FiQVmA7uMpcNvxOs6W+u3Ph6Yv1m3fGStMea1Xl1DMHxgxeDmeJi257k8dS
	p4EFIK85kd6oDfR3ILS+JqKMJtGYf1ita+ueeKQ23sp6UEGVNaI83Ln2fU6aHUT+qfemKzqmtKE
	bAETj5Ghb+KRpWFyKfFQ7C2Eyl5UwN/1KlyoS+HicNhT9neEpNrm8gmsaXNNjvfURHWdSiDvHUv
	kxIi5qPShqyiog238KnBw9C4I0ha6FSZKy8+MdTUXuQv3A5jKmlCVWqq3HINco8F1xkaWavCQyA
	qUYOv9t4DDoCpTzuikXLXbOJxJsjv9f97Ub+3aEHN+DWfPAs2Bwz0FwzNH8ltcJoTu5qDu4jvM4
	664tUeut6X7N56kbiksd1MfIc467V0fMSpR5ZDntesbkAuWLlo1XecLmhitiGCKyGkOWV+5mzip
	z/fSuGFqT87Aj7bP9pwnhxxy+ANgirUmVYw+kABnTAOhIpPXt5ORiPKnO9k4NYNvQruaHBZuxpl
	HDQwNFhZ97M=
X-Received: by 2002:a17:90b:5906:b0:3b8:b7c8:a867 with SMTP id 98e67ed59e1d1-3b94c9abd23mr2248302a91.35.1797435284136;
        Wed, 16 Dec 2026 07:34:44 -0800 (PST)
Received: from [172.17.0.2] ([172.171.118.114])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc45csm10880150a91.13.2026.12.16.07.34.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:34:43 -0800 (PST)
Message-ID: <6b22af93.f305cec6.18386.9a52@mx.google.com>
Date: Wed, 16 Dec 2026 07:34:43 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============8801634139956572775=="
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
To: linux-bluetooth@vger.kernel.org, zijun.hu@oss.qualcomm.com
Subject: RE: Bluetooth: btusb: QCA: Add board IDs 0x0310 and 0x0312 for QCA2066
In-Reply-To: <20261215-btusb_qca2066-v1-1-62bffc20b2c8@oss.qualcomm.com>
References: <20261215-btusb_qca2066-v1-1-62bffc20b2c8@oss.qualcomm.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============8801634139956572775==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1245078/

---Test result---

Test Summary:
CheckPatch                    PASS      0.47 seconds
VerifyFixes                   PASS      0.06 seconds
VerifySignedoff               PASS      0.06 seconds
GitLint                       FAIL      0.18 seconds
SubjectPrefix                 PASS      0.05 seconds
BuildKernel                   PASS      24.28 seconds
CheckAllWarning               PASS      27.45 seconds
CheckSparse                   PASS      29.55 seconds
BuildKernel32                 PASS      24.26 seconds
CheckKernelLLVM               PASS      24.70 seconds
TestRunnerSetup               PASS      573.74 seconds
IncrementalBuild              PASS      23.57 seconds

Details
##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
Bluetooth: btusb: QCA: Add board IDs 0x0310 and 0x0312 for QCA2066

21: B2 Line has trailing whitespace: "--  "


https://github.com/bluez/bluetooth-next/pull/1388

---
Regards,
Linux Bluetooth


--===============8801634139956572775==--
