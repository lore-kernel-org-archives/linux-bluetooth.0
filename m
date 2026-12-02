Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796180604;
	b=aGnYFNHgJleIycqn2D8DX7Qbp2GX934yYCWlgqGw+oa1EU1kLchUHtm8YH9hIuFBKeDD
	 VATmru/7HStmmY55IPBO/FWxGRPfFs37ruR2ESfgxZy13wnAeXeY9H4+HYRT5bCbS6vWX
	 DT6RvhMzEbq1M1bZfLYcEBGZ7nkC8H7d3Jv0nFo9XUpVWGUwNMT5vWLzIhC9vi3YZoRGR
	 cXM/0AkEqZqY1Tf8bWUTODsJCBiMfliW+MvWY8TTIf6vX+AGcEHM/qdfDfPXTtFU9oDA8
	 TvScYPOXB4YTkGBuZaa3P1Zp5DnjmuChEWZ894GjTb5Wx96GYs8LHraVeuRxUgQeYBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796180604;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=gGluCC5qK5L7Q1xm0HZIulW1vUvY5V7oEgjVkuBMEHo=;
	b=E5wZKs1iLdPqA9pObqI1n0IuIyPSCmxzlSku0m5VgfAwSP3g6zgSZNGugJMh8eJlZr11
	 1zwp30VJGLaP12gAjhdl8BqbdugPPuJPwgte9RW0WbDk+tuAt8jdOEr5EIM52QpCx89Eq
	 kicGadref+uZKsMoixP6bHyjG1D1n6VR8EJkeyG4uEvCzC5k9X3/Q9qJvMlcUETeUCiWZ
	 xA5rjYwEJkKAzjSUc+69trJPw4owl5rVEZnLk5LFKr34DlztEp5zPAUivZ4XO5++tOStZ
	 VJxRynW6n1vB1SV6CwKyT+0WNBE/XQamn3+knuHsAZm685wEvX1mINVMupBnx8ybakA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vxFnqV52;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F997606A31A
	for <linux-bluetooth@vger.kernel.org>; Wed,  2 Dec 2026 03:03:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F997606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vxFnqV52
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f04f61282dso59729645ad.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 01 Dec 2026 19:03:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796180603; x=1796785403; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gGluCC5qK5L7Q1xm0HZIulW1vUvY5V7oEgjVkuBMEHo=;
        b=vxFnqV52J//szelTJHGJxYEryquzAxtdX/Xu834JsBe/wV65umvz/M0W6Cbt8vNddQ
         cyBvERfuVgY5WmQSdkTIyL5lU9jyJ39uoTm2DOuZcwUeg00LEdSWAKqbiu3Sq5tfD3G9
         fyJPbd+yHBTEZLmYm+8kfi06pM0GWcctQ3Vvj0qCtWNCnjYZNoqSdMRgWUU2w56jx/cK
         ljZEqN15T7BGwpxyuCqBjNr0XFIpFo5VQgTWCq5BXIE3P7BY7VHGBB9yBpo9qLB4Imqj
         th2lbJOrA/pQqYM7kevrzFpW3w27MF8rv7Se3FoLnudmB4rvCm9zJ5zdPY0+DiHF6YJp
         9U0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796180603; x=1796785403;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gGluCC5qK5L7Q1xm0HZIulW1vUvY5V7oEgjVkuBMEHo=;
        b=LBlQ55Ay0iQ10GTDNjtOjlj0FUDGCDkB73GPwt/JYmCoIKUYWnQ/D2gBSS06jJxGLO
         AF5YszCyl9vDFvDfzkMgYawet5tMbkyn+PQDzPvRPHELBVVdYBStVHu/yuhIzfkqHWsk
         sARO2HAZ6rwvpPQ0K+8HpRHhWVCFWGqmqNNppG9B9xyoqnuLyuZSJj+WmFuZDKLtEuV8
         L6eg4j+Y/tRwpZwVs3329yhmOH2Izv+FR3GErORDceaBjKZ2CvzY2pXG9iv6pDLXXsxR
         bhB6Z2zDyDKVS5ToKFRBO+cYM4pszx9BaNI/HHCHMLKbD8x9nIsZqG15Gf5+1OgXGZAo
         /vPw==
X-Gm-Message-State: APuU4Z+ohiKiqPoQiQRngMOEE81/eaU9fsiHQG9NGwB4V+l4v6sHGzcY
	Kem3LPs5xr/RwYF0vJapiti5u9jy3QvdtSZUmQVRYrt5WarB8sq79tBXNPpjEQ==
X-Gm-Gg: AZFdTZcTkQp6KgqmIUa/WPLNxZEuMndDPngTyGAoR3BS9uyYzsNVePKDYFxV7pUHZ5S
	tyxVV+xCgUEoGrTuMzNylmOCiKfwFsSIPrh54jM2YG8omQwV/iNvy4TCCEhv7DOK4AfuD8geX6X
	yMY8rCTgCZ/Nk3qRfPy9PvqJKC+qBRqXVrsrO5PiXVnd6xAi1ScRrI7rBKVcOcEFdJiztAS7IPz
	N4Ivy/isWniOzY52dU2aBXYrKTJleEcQaoZRegAQSu0sQoFx0fGd9AalDnTM5Q3JIADcPtgjMXH
	FgYoSG3Mmlo1Iz91NYfFCsflQpOMS/ckH0WxHj7xG2Orf4RvNKKUd8SHgUrfRTrDO/poTAn42On
	KSrVURcKt7lKrNAYlwE60FGicDjq2jwFLo4o7NcyWeC+SdMHETMjHItQc+SZmWouLt76DS5tKo3
	c0qJwSuWnh7YosCkrmMp3a6wPRL8qOVeuKuFOPWKIVlY2h9xL38sE1U3etTgTOsnTs92qy/emxx
	WiN5HdwGBNm1sdxH/HSlVHDDAmSTUWchFHFv1OljZ5Fh8PjTPNb4fWdfUUnBsuz
X-Received: by 2002:a17:902:e847:b0:2ed:c9bf:9570 with SMTP id d9443c01a7336-2f03f1a4599mr427238935ad.26.1796180603418;
        Tue, 01 Dec 2026 19:03:23 -0800 (PST)
Received: from [172.17.0.2] ([20.115.230.150])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f120769sm193850615ad.57.2026.12.01.19.03.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:03:23 -0800 (PST)
Message-ID: <6b0f8a7b.ecd2b7e0.7f8f6.e1b7@mx.google.com>
Date: Tue, 01 Dec 2026 19:03:23 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============6757045015630642139=="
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
To: linux-bluetooth@vger.kernel.org, loic.poulain@oss.qualcomm.com
Subject: RE: Support for block device NVMEM providers
In-Reply-To: <20261201-block-as-nvmem-v14-1-3a07f4ff246c@oss.qualcomm.com>
References: <20261201-block-as-nvmem-v14-1-3a07f4ff246c@oss.qualcomm.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============6757045015630642139==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1228207/

---Test result---

Test Summary:
CheckPatch                    PASS      2.92 seconds
VerifyFixes                   PASS      0.06 seconds
VerifySignedoff               PASS      0.06 seconds
GitLint                       PASS      0.38 seconds
SubjectPrefix                 FAIL      0.11 seconds
BuildKernel                   PASS      24.61 seconds
CheckAllWarning               PASS      28.20 seconds
CheckSparse                   PASS      31.46 seconds
BuildKernel32                 PASS      25.10 seconds
CheckKernelLLVM               PASS      24.88 seconds
TestRunnerSetup               PASS      563.85 seconds
TestRunner_l2cap-tester       FAIL      15.33 seconds
TestRunner_iso-tester         PASS      11.75 seconds
TestRunner_bnep-tester        PASS      2.89 seconds
TestRunner_mgmt-tester        PASS      85.60 seconds
TestRunner_rfcomm-tester      PASS      4.09 seconds
TestRunner_sco-tester         PASS      5.10 seconds
TestRunner_ioctl-tester       PASS      4.62 seconds
TestRunner_mesh-tester        PASS      4.18 seconds
TestRunner_smp-tester         PASS      4.01 seconds
TestRunner_userchan-tester    PASS      2.93 seconds
TestRunner_6lowpan-tester     PASS      4.06 seconds
IncrementalBuild              PASS      43.06 seconds

Details
##############################
Test: SubjectPrefix - FAIL
Desc: Check subject contains "Bluetooth" prefix
Output:
"Bluetooth: " prefix is not specified in the subject
"Bluetooth: " prefix is not specified in the subject
##############################
Test: TestRunner_l2cap-tester - FAIL
Desc: Run l2cap-tester with test-runner
Output:
Total: 144, Passed: 143 (99.3%), Failed: 1, Not Run: 0

Failed Test Cases
L2CAP BR/EDR Client SSP - Success 2                  Failed       0.019 seconds


https://github.com/bluez/bluetooth-next/pull/1270

---
Regards,
Linux Bluetooth


--===============6757045015630642139==--
