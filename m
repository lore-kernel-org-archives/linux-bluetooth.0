Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540004;
	b=y+Zm/XhpsDVrsDjHQU6JlcNHHK+S1LhTzVa9qqczUpMl8LfrCQ2UQgdNxZPGUSgimK0K
	 YIEX8IBcavxCo1C0kD2lOdfuDgDKny9CLpjEZLa/dmjL2qtBTkwBKc7qRdniKZ4BcrkIc
	 sf88Sv6H02Jyp5gqtwutTbY0dDVdTVjXVS5ykG6qy6LL9GXzNchnFEzTk94th/hXl9dKW
	 6vaBMhF5/pnOOy+W4c2N2vkYauy5HdJ2NLWgBtws/In7PPgvcg0dTjd581pJCjuIzv88W
	 jis0nZshpw850p8/1jX90GaznuqDFF0yjZtrtqy0sPSGdi8X+fx1YDbljn9hRm+3Cyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=a5q6+Q/jplSVd4Zo+5swxe146rSI7k/tXPmLI+/ntrU=;
	b=BywKYFJMXqqzR/yo2Wn7TUnmqpbK0V3+KjpWgl7SXbyoXWc790HWpTugS6BRgDl0BJoe
	 h/C7yjcXWxDLY8vkNpLicrhOw+8qBY9zXBbOM+5Wdqetvl4rQMLzd1PPdUsO3ACj/ZtXo
	 BHW0W1Gup/1ttUGWf/PESiuTNcPfpKfZya6oOZaACGYVtxmSd+KLXvunMA9ktEkJXGXxa
	 Q0oWJA+ado1eJOTuE+FFesyAu4Gr36nb/MtLYUNX6ulz8ZGItxx2sZbEP9ZsqF/+xdqmO
	 MaHUWEXiiWk5MzbwfuWhoDL3N5TzFaUE0UZuCxJ+9LO+IR7b/p3Z+Vw1M/voeusBg2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UwY09A8D;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78A68606A31D
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 20:40:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78A68606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UwY09A8D
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8e44359a6c7so553434b3a.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 12:40:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797540004; x=1798144804; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=a5q6+Q/jplSVd4Zo+5swxe146rSI7k/tXPmLI+/ntrU=;
        b=UwY09A8Do7/tkbpmla7wVBzv7+kBBZSQWnrbTS28MjBdSfE+LVHXeoF9VDQ4Ecxh+W
         jrZ03B0T632LPuoG48maNPfdq1BdY4fj48lsfW5S5KbbMnudpW+eMAp04TQtIPo+SR3D
         jchHZ6vW8GuF40MJLUC1YfD/6Vpg+0c2BFcP6FNtSXaRvjcPHzUeWAipZTNicrCB/bVv
         OwkvQij/Gorni6aqC2yNeN33u06jovlHRrnCKnbmfVoJd57ECYeOecgLkm+KR4ASeekO
         VispI3Q6UQUYvZFYqGjHPP2T9wYUN73vbejggixiGaHkRbdtOYkZsvmKYTWskxTIbry2
         FIaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797540004; x=1798144804;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=a5q6+Q/jplSVd4Zo+5swxe146rSI7k/tXPmLI+/ntrU=;
        b=nwnN+6TCHB+QKzBv+PDljNCb/xpeuGKPSX3TE87/TTmcGDp6l4fbXVh7Kx3u9HJSJJ
         GPCuUaWAbxguT3Q13002GpQ3NVMfgIn7e4zs+ACMwkgQqQ7DJC82L45R0JQ4vR89i+Gm
         S3X06cX3P2zNqviCdhqH0XwV5Xb+VrBL/Bqw6XuEzigDW7VNiG7GbnssSHI+3KYcPcTn
         upj7If1jkAN4dzjBGhkQZfVuUpyg3jXeit9ENZftt72K9g4OVIUKTQGlmPVOtbcNbXrJ
         11mtJV0EPfqv59oPmkg4DsUhRpanuitLU6aeqvxaeGizlYM8PKBxPdi8AF5aprm7gjPZ
         WXrA==
X-Gm-Message-State: AB4q+uEUwLY3ZTKeEFW6ND2sfOOIoa/Yhep8SbBwrG+xTxafAC9scvML
	CRiBUOUJRAWqe/YaXcUan1Lh5XuqJlkHSTSDoR0W/qBG8q+fo8RbQSg/kuSHLg==
X-Gm-Gg: AZFdTZfPHEi4mNAVQkUHkGlbzwmtAwBeOCGrWPDfGm39JqdoAlsXPH0bAO/brnmnQaw
	v6jAD4ZkmpMj6DoBgzjLy2BowN9DGV+ZEbZeDwaK4QDZGdcAsoDhSSddaxHnvPJsgU0jXHAsFA6
	2kXcS9ghDxzVwQmf8ciHkgHOiY+IWaVj6FyDwD99TNguNx16LBAj2xNDY5w5HEuX49nj3lirgAE
	Od+q8SWstw0lIPmO3QyuQJTVLOrGCu+btduL/bFpth6ayrMML3IWxGIq0usXqu+0beL0lhs1OBY
	2Zrcl+ApWg3t56v0B4FnpQWID8KD6vFsUnG7X7QcdfpE5cj90q80Ex3fveSb7BSrkpmsX1Ou+4g
	Ra/o7wrZou/LMvvrMMaB9A5XfVqNQ2dIA1mnSTKQc82AVGEZ/YrQ4+ALIDiOJY5yHUGrMzxDgiy
	6u9zi2i14PYQmjhYd4n4/EauNGGxyXmRcuzj6Ex3p4cCrPCrZqe7W9x89bAjMg0tAr8OTSkHnUe
	gb+MvohjbNvkmFvPm9DZZLc7I2TxcYpUuBdt063gxC2+zOdNWUXOCa5R/Ep6dFIbnasm7UU+meC
	w1f40/w=
X-Received: by 2002:a05:6a00:98a:b0:8a3:23c1:c0e3 with SMTP id d2e1a72fcca58-8f210f0c4b1mr2410321b3a.59.1797540003692;
        Thu, 17 Dec 2026 12:40:03 -0800 (PST)
Received: from [172.17.0.2] ([20.80.174.51])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c007sm9519951b3a.3.2026.12.17.12.40.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 12:40:03 -0800 (PST)
Message-ID: <6b2448a3.1835443f.de70d.2ae4@mx.google.com>
Date: Thu, 17 Dec 2026 12:40:03 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============3714934952588889647=="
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
To: linux-bluetooth@vger.kernel.org, weihong.guan@gmail.com
Subject: RE: [v2] dt-bindings: bluetooth: brcm: Add BCM43752
In-Reply-To: <20261217165157.2284544-1-weihong.guan@gmail.com>
References: <20261217165157.2284544-1-weihong.guan@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============3714934952588889647==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1246970/

---Test result---

Test Summary:
CheckPatch                    PASS      0.43 seconds
VerifyFixes                   PASS      0.06 seconds
VerifySignedoff               PASS      0.06 seconds
GitLint                       PASS      0.18 seconds
SubjectPrefix                 FAIL      0.05 seconds
BuildKernel                   PASS      24.27 seconds
CheckAllWarning               PASS      26.83 seconds
CheckSparse                   PASS      28.93 seconds
BuildKernel32                 PASS      23.82 seconds
CheckKernelLLVM               PASS      26.06 seconds
TestRunnerSetup               PASS      555.41 seconds
TestRunner_l2cap-tester       PASS      15.84 seconds
TestRunner_iso-tester         PASS      11.60 seconds
TestRunner_bnep-tester        PASS      2.86 seconds
TestRunner_mgmt-tester        PASS      84.72 seconds
TestRunner_rfcomm-tester      PASS      4.40 seconds
TestRunner_sco-tester         PASS      5.04 seconds
TestRunner_ioctl-tester       PASS      4.22 seconds
TestRunner_mesh-tester        PASS      4.13 seconds
TestRunner_smp-tester         PASS      3.97 seconds
TestRunner_userchan-tester    PASS      3.08 seconds
TestRunner_6lowpan-tester     PASS      4.09 seconds
IncrementalBuild              PASS      22.55 seconds

Details
##############################
Test: SubjectPrefix - FAIL
Desc: Check subject contains "Bluetooth" prefix
Output:
"Bluetooth: " prefix is not specified in the subject


https://github.com/bluez/bluetooth-next/pull/1405

---
Regards,
Linux Bluetooth


--===============3714934952588889647==--
