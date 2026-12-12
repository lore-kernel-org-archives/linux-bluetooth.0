Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797048566;
	b=rFBBLIStMGAH/lG4zXmf+a6Whf3jExYVxAVFczM+e2lYy2wNQnS5lcse33m23mXajz22
	 /9uFcMJpBmB/YxaNJenKRiIAjjlgcB2EBQVEeyoPiPKsZj1eiu3Kv0WGbAr1blGdO1k0o
	 1Kmj/YcNIVTJO362t6enhrVDniRltMttHHIOo0yLvdlil4JNgV33uD9+kfAFrl0bAYW4m
	 CoT5fN3jLhqqCVbMLPYGJLgsUiJpoPHSawrFfVt2g+KHi60D0d+8dTpmjiyM/BR/nnFGF
	 UD28v42AawfBM6X5q30DI/Tbr0MnekPfBwzDdNoPrV2YBR0baWLBfp924UtwbY+eGdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797048566;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=4cCeFNWa4c/2Q08UUCeU4B8dwbIWlRZ0VvgLEnufpWw=;
	b=C2UGGXIXqHnTAE2PozuDZjJJDqzvI1cCKTxg0VLc0jEzlcgM+OQubuREWEA2NH+uvmV/
	 NsK/3/aIJ/jpRysxdpRBagxTIjVj5wiIy2tKH3SaRtY9Vje/ygSLN2RUJFUCPq8rbDbbF
	 vvkP9fEQs1NFOJOK34Ugt1Wz0sl0fsW+V5kYVIu7+TnDZwPfM5I4HGAUXL5D2gOO7zBI5
	 7C4rjmARwEuo5WrljVJVNbc/aEjahLAPH1M8Woh/NwOOQU1gaJynouS+7NlIjIPsgOaUg
	 VKAR+a8+7LYZB2td64wK1Kae4tSe13dAZDpeRd5XevctToAIKkri8/okIs1MwfLrtmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="yJQfN/qO";
	arc=none smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35A23606A31A
	for <linux-bluetooth@vger.kernel.org>; Sat, 12 Dec 2026 04:09:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35A23606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yJQfN/qO
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-71c590bc244so308445eaf.3
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 20:09:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797048565; x=1797653365; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4cCeFNWa4c/2Q08UUCeU4B8dwbIWlRZ0VvgLEnufpWw=;
        b=yJQfN/qO6ks42iFapxRyvtmeNj1rCMWo9SY+GgRCKWUBTiOgQpNLTx8geK1wmkA3jt
         CpLxmzjjqPs0nelgpXtPmeD/4Wf9RpMJdZPd4eJvMbX4ZI29qFP+egJB4tGGuDQqtVWa
         Kp4inNqx4PcvwiQFjz0ITriuFKsKUnX4+Dk6k5hvLk5ew2SzUHClomCkppdirH8/RPbH
         31QAlFhlLv3NAz+6RJemBjhxu0y50J4mRT3sbCB3BD8pLsBTkAWnvRFGbY3ZsXNQRhYB
         PBEkjKQerpcZveDvzP+02mZeTVeWad9ivYBXGYeiuwWai86Dq5grlBJQMVekWwTOUhJq
         aFGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797048565; x=1797653365;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4cCeFNWa4c/2Q08UUCeU4B8dwbIWlRZ0VvgLEnufpWw=;
        b=qZHmtXHMztFL+vd0Kss+qsdlAzjJGAakJIAyGdyH0rksQ54i7zq1gQrTNVj54w7/2F
         VdeL/ffcKojGT8jKAJq7tFS7pdKKsUd3ms2elvtSZi1uUwvTmo2XaRZ+qBZrAJn/WPGn
         RahhkmzXBMOz065uNABgzcsB7/ceJ2PeyjGc5g7pyNrPUiFCUMoFrBkDHkuNKDjPe3y7
         RMiNyBZHcKQRdYy2jvQSmLEmybSk1Uisrz2BTlTxsZeOg+LK6XCCTMV3/cCmbDAbd1yn
         ELAnv+9KG72u8LbS41wVksb5EXyGIPjGW5G10cDog6+CC5fQmoIeZ7k8FuaQbWCCkfW7
         vzsw==
X-Gm-Message-State: APuU4Z8jfQisN7NY1P/pZAOdufheVTY6P0BcC/5+1QfrmCazHuw0tqEg
	yITIqVyQzqyTrlhTRE6l2qnJipWEQ/X8w+A4U42CXdFWjd1jzo2cAo9HQ7XdoUyekfU=
X-Gm-Gg: AZFdTZcX72gyPsTyFjgjeSHMDByiEjlBHYLHtmdiVyvfiRiBW5JVIKphOho4E/tiiS1
	/dQnySwI+jle2CX8NuVP3a9zJbDFbch/gJY9Fw6ky/V1VyQvIvHSXfnyRLXIIXACLY4+8x0HRKl
	ebb+1Ne6bOsfCcqpX/RMTI9yCE0JnRmUFXjSxuRneetSeWEsCtl4fW2lGCRKonWMQ2fdzH5Pj0y
	ItEAQT59LcWuRtUutw+nxGGycZjdPCdBBDz5K2v+2DItkZn1uE9GFvPLCAIjhgLhJ5k0AOyA5Wk
	Qm0JFocdBISYQ8cGG6p3+fe0o22WccRe+jH+Sc4+YYChXGuBIRcrYVDeQ3Tv53fWlPSmN1rkSN9
	ZTZcEju5uOMnxigTB5eZCyTZsA+FY/Zm+uu1spyprWfJJuUYgwN+7c0XpJVHzO+cgcxQD8jGIYd
	lTwTDIXB0VHGku/l5VTC3k2MqLcVLzF+8xGglUyyiP1SmYMGnx0ckt2HfYkjOfA5KrCKuKCrlbc
	jy5Dv5GLOvuk6oRYhm7Xe21WYKnreQ5ptE8FBGaiKFmxq13k6JJ2jg8i2rLOQ==
X-Received: by 2002:a05:6820:f02b:b0:71a:f4ed:7027 with SMTP id 006d021491bc7-71c4cd59cb2mr4514656eaf.2.1797048565130;
        Fri, 11 Dec 2026 20:09:25 -0800 (PST)
Received: from [172.17.0.2] ([20.83.37.96])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4fade98a186sm3989892fac.13.2026.12.11.20.09.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 20:09:24 -0800 (PST)
Message-ID: <6b1cc8f4.318e7587.2fed6f.802f@mx.google.com>
Date: Fri, 11 Dec 2026 20:09:24 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============3574257213901766405=="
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
To: linux-bluetooth@vger.kernel.org, shindeswapnil028@gmail.com
Subject: RE: [bluetooth-next,v5] Bluetooth: btusb: Fix RTL8723DE warm reboot
In-Reply-To: <20261211183646.15826-1-shindeswapnil028@gmail.com>
References: <20261211183646.15826-1-shindeswapnil028@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============3574257213901766405==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1240336/

---Test result---

Test Summary:
CheckPatch                    FAIL      0.53 seconds
VerifyFixes                   PASS      0.09 seconds
VerifySignedoff               PASS      0.09 seconds
GitLint                       PASS      0.24 seconds
SubjectPrefix                 PASS      0.09 seconds
BuildKernel                   PASS      17.77 seconds
CheckAllWarning               PASS      20.97 seconds
CheckSparse                   PASS      22.46 seconds
BuildKernel32                 PASS      18.41 seconds
CheckKernelLLVM               PASS      18.63 seconds
TestRunnerSetup               PASS      423.79 seconds
IncrementalBuild              PASS      16.94 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
[bluetooth-next,v5] Bluetooth: btusb: Fix RTL8723DE warm reboot
WARNING: The commit message has 'stable@', perhaps it also needs a 'Fixes:' tag?

total: 0 errors, 1 warnings, 81 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15081499.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.




https://github.com/bluez/bluetooth-next/pull/1351

---
Regards,
Linux Bluetooth


--===============3574257213901766405==--
