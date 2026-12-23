Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798019883;
	b=BtcAB1ECGtmCOptJhtGAti6t37PzkPft2R0tiK0IOR9W6fsg2gYOAnpRa/yxM76l5WeM
	 I73C/vFn571XCg0jdev/JqLNX9WOSMV1n/Tz7zlIiOlVrUDnHl7sws45G/DPTbDsAYrB0
	 6Ru8OGRyrISPjGL08g65cle632tpaU3Kpu+9e5pRS5LRHaslyBP7mWBLJDISgM+pfHs3u
	 RHQJWlnJHfS9EztS9B1rvCOtsuiAFjZU2Zea/Bdy+kC31KX+zaQ/w4MKYhlXk4VUEYfhw
	 oXyw6Zrkeg07I2ImNlJH3NqKusDGSl3xbk0DaXiBFcKXYi41z3+UAkiQuUomj0B4BKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798019883;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=kfPJQCJKugeHrZ9vdbm0/FtmMc7W0cOo1b58jB15/T0=;
	b=zsDBYYGxofpsoEbAo9pAckx2Ta9kIY4EL8ujXuv0mK8WB9AW/IUlyS+wEvc2dDh0pYip
	 bYhNegE9K1iNYbgF5HxCh599ljPdiQhkgbZ4PqSB/cVs7YjqhgdrGgFTsHpaBrWwUcNp5
	 Kqqdza4OcjaYyNVeRvg7ld/Uc4udOCPSdYB93i3MO2v9N73T9BJb1Or3miZD2N9bFjQZA
	 hsSBeROrrs3tGQdrbUi6ESAvpdAIZDPEok5ujmTJg2kG1/GMA9tCuYpF+0hE2FX0Pnt+H
	 xPcSF00/XrO2gw9tskEJ+jxmKF5qnTmFDLU8nugQELh72QtXF0ea+yfsP5ArfWQFNUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AL3kLzTi;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6197606A31A
	for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 09:58:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6197606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AL3kLzTi
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-9525216ba0bso240096585a.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 01:58:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798019882; x=1798624682; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kfPJQCJKugeHrZ9vdbm0/FtmMc7W0cOo1b58jB15/T0=;
        b=AL3kLzTid4VPQnHYOYjsOZLDIKGH8N+OTzWph74DoJNfxnRztmdxxBq1FUlll3Ci4e
         5EaWOHPghOMSSPGjmgosoIaafNFSovRlYIreNFLbm91bx3lplgQV7obZOG59Rmp6LSrB
         SR/EisipMqElImuo5/SPRXyrpML3gWaWcQbdYzUO5WHCsEsKttJ1JwKVJN8ygZumKydZ
         N2WoFl9PlmTLY5/0/FCHIunozrlTH5ifNC/b4Uy9LmCrM+SR5o7RpDaPLxoarYNigArn
         s0enWgqZWfU6dJ4pwdOXPZF5/FVcs5y0jE4HnwXw/RVeEZGCz4s878sydqo6SNk/JXG/
         L5AA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798019882; x=1798624682;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kfPJQCJKugeHrZ9vdbm0/FtmMc7W0cOo1b58jB15/T0=;
        b=0jY75ghqXxX4PufkrB5y9PVN/IBNBm7gQyaffX2zHuCTynlCcu5XWqefjQwnL0SMf7
         NLOfWACJISQzOPBvklxb13VhldiykXe7w7Tv2R5qqECnGBV0S+hAnLDqsxbaeZ17M4s5
         8rq/Xf84Zrw9nMk3gTfN7Msk+LEkTeMxXYlb+LCrbVBilzAzUxW6cbDFBONEjm5HZ16Y
         vN9wB3BDBbxYt5G6MbiSUOWgmayLm8v4gsmeYwcnIghWbPVEsuoAXYbCUZdOiBwk8Yt3
         Jmsk1AfxnjdkNYxWIE4DKDipXEc09w2y9gjt0thz4PACJhzKET9bR3+UAbj3wakaorEe
         bQvQ==
X-Gm-Message-State: AB4q+uFGYffSVxGvUQyb8gyHOgGh95uJtSzDVhAq9fWQEcH0jtamhE0X
	Is7hRIVF9sr+/PEt1Hs7P9Zq0MOU+IiS+s9RAVgk/lIzc7S1f47s65hFFHsVPA==
X-Gm-Gg: AZFdTZeGP1WCVdtjAVXD9K1s9OIC27afUpHMWay1hPtS6B3sfvPaF3PEIAsCEwXJj8G
	RB1c38onBWrlSWwPgKZON0GkKU5dryxEm6nrsUEnqdB505xbYTrfC9/osxLk+gZSStrwcYZD+1B
	kAu76yRK6gIRSrIgSMOBwswyZdePVmNVcz+SE4oHoShp3AvHkpipixXYyfx0vI3fmOgGf4k8Byq
	EACTt8RYlCfqBktgNiYRW0X8+rDjNbs12/TGWOhWYhkT1Htlb7ujRC0jwf+4x/p7rvcLv8QogcC
	2pfZU4EnNdA+m6AqhCagH5FSMKD5sed7o3RMvnLne3nqNu5JoWOEMMC30QLSQEO3NUFwWCwOD5X
	kDeHtvM1lCn1RYVfu2LuOVIQkuMT/n78Bdv1yNq9LS1lEyEzfitlBnpMk1FmlQ4BiNkp8AuogWe
	yjcncFWFdwV6pYWvtn1aU0bPnauRpue/E6DB2JW9ciZ4OewbrAADoqhJGRdaKYu3/qoQM5C1lkZ
	qYA+FjiuOreTMW1zZeeBXnmSx+6sxaYx3+cWworLu7SacKcn7Avgyl8a7LpY13ccShzUTmUGUPU
	Kcm9CynaLZhTGXxiDrg6RwQOdfXAW7XEe+sQlvZPfVx/iAzN8Lr+
X-Received: by 2002:a05:620a:3707:b0:945:e177:895b with SMTP id af79cd13be357-9562b26e46cmr833919885a.7.1798019881819;
        Wed, 23 Dec 2026 01:58:01 -0800 (PST)
Received: from [172.17.0.2] (ec2-3-41-210-117.compute-1.amazonaws.com. [3.41.210.117])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-95409e1bb06sm699538585a.36.2026.12.23.01.58.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 01:58:01 -0800 (PST)
Message-ID: <6b2b9b29.27bae109.15afe8.bb4d@mx.google.com>
Date: Wed, 23 Dec 2026 01:58:01 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============0852018041916478045=="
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
To: linux-bluetooth@vger.kernel.org, wanglin@open-hieco.net
Subject: RE: x86/cpu: Replace X86_FEATURE_ZEN with X86_FEATURE_HYGON on Hygon
In-Reply-To: <20261223065800.470334-2-wanglin@open-hieco.net>
References: <20261223065800.470334-2-wanglin@open-hieco.net>
Reply-To: linux-bluetooth@vger.kernel.org

--===============0852018041916478045==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1251980/

---Test result---

Test Summary:
CheckPatch                    FAIL      8.86 seconds
VerifyFixes                   PASS      0.22 seconds
VerifySignedoff               PASS      0.17 seconds
GitLint                       PASS      5.09 seconds
SubjectPrefix                 FAIL      1.90 seconds
BuildKernel                   PASS      20.50 seconds
CheckAllWarning               PASS      23.39 seconds
CheckSparse                   PASS      26.89 seconds
BuildKernel32                 PASS      20.68 seconds
CheckKernelLLVM               PASS      21.00 seconds
TestRunnerSetup               PASS      488.34 seconds
TestRunner_l2cap-tester       PASS      15.47 seconds
TestRunner_iso-tester         PASS      12.28 seconds
TestRunner_bnep-tester        PASS      3.47 seconds
TestRunner_mgmt-tester        PASS      85.11 seconds
TestRunner_rfcomm-tester      PASS      4.64 seconds
TestRunner_sco-tester         PASS      5.71 seconds
TestRunner_ioctl-tester       PASS      4.74 seconds
TestRunner_mesh-tester        PASS      4.59 seconds
TestRunner_smp-tester         PASS      4.51 seconds
TestRunner_userchan-tester    PASS      3.38 seconds
TestRunner_6lowpan-tester     PASS      4.58 seconds
IncrementalBuild              PASS      24.98 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
[01/11] x86/cpufeatures: Define X86_FEATURE_HYGON
ERROR: space prohibited after that open parenthesis '('
#108: FILE: arch/x86/include/asm/cpufeatures.h:215:
+#define X86_FEATURE_HYGON		( 7*32+21) /* Hygon processor */

total: 1 errors, 0 warnings, 7 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15121624.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


##############################
Test: SubjectPrefix - FAIL
Desc: Check subject contains "Bluetooth" prefix
Output:
"Bluetooth: " prefix is not specified in the subject
"Bluetooth: " prefix is not specified in the subject
"Bluetooth: " prefix is not specified in the subject
"Bluetooth: " prefix is not specified in the subject
"Bluetooth: " prefix is not specified in the subject
"Bluetooth: " prefix is not specified in the subject
"Bluetooth: " prefix is not specified in the subject
"Bluetooth: " prefix is not specified in the subject
"Bluetooth: " prefix is not specified in the subject
"Bluetooth: " prefix is not specified in the subject


https://github.com/bluez/bluetooth-next/pull/1433

---
Regards,
Linux Bluetooth


--===============0852018041916478045==--
