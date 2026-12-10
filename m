Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796936850;
	b=v8p4FG/eYMbm8kF7C3ayCGHf38+s2myB4mKOsQ9ss2tgI6VeFsGbAgpXmDC+oxye7eme
	 502u8rgDDKpgLz4pRPGnzYMAW/hxk2NRmgfnqExLUqqr7lUibZF/dVPe9vZ6Mzu/jQ/Lr
	 cXDVEEidley+XmTsjMpY9GA/CdBkv8LFSnZAAxXqYeE3o11Opw7ttxXLlGE47+ok4kFhz
	 iz5QQU3OGzUBN0Di8jJRikUC1CRNfwFJGbvrxGSUZml5QiWw+n/PjhAJ6dahiJBwLT0AG
	 L4tAlMmV8Y8HQSXhqp+fJ7Z7XppafZKErNOl3tjBOpdWA/XxXCF0RqRnvzg5VpY5dkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796936850;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=3R4Ml0URQGhhzRVyOCVNTEIbvb9UzRMWa31HOf1hn1g=;
	b=fyNtM9QVW2QVkHXoYbpBXY+oB4IYfEzlVD+02E5E+W6FXiZG1kOX7pBaUhw+2hWH4N2I
	 IZds9ngAAXeUtnq4wehtwaFfcD9Xiftn8nSZu7T5RlhcPFWz7FkWxSto2/YGFGjQWFQvP
	 +xrhLg/dk4psX8xwJlHaOx3q8kcqdThxA55lo5xQavcAel5Tq/FaQz6vpqCQY5evoJYdS
	 X5XIpU0EZmrEFpFVKjlJlnwBozmeOBf8VIGFKRu6LerT0KLBqifIPYhh1DM17i8u2mMdS
	 K4xJUDNAGsL69YgwSc1V5/59pSHt2E+zk+eJDGWJa7mb8elYKsuT4CtW0gbKbEeUb8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PgfDx4LU;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97E02606A680
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 21:07:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97E02606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PgfDx4LU
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38692f62b22so12973eec.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 13:07:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796936848; x=1797541648; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3R4Ml0URQGhhzRVyOCVNTEIbvb9UzRMWa31HOf1hn1g=;
        b=PgfDx4LUkP5fX3Akw2xVGutWFGSkoxPvR491e5k4e4y3QR+C9+DIrbzgLM6irpDTYA
         3QfXAMTs7oKZTM510H9EQOx9j6tokk4HWlf9o8+hndjf5GksLxlhyH55i0PHpQZhlgK9
         Iy5XFY1TAtxrOjiFSLjyxgy0o/FGckyCoTF+bYdbpX2kK7p5HrMtCM4sPMpRTIt1gA0P
         m3tJjnETISPoSG75GfGRwEucwEx/PtNbFEME3ywP9H0pPYproxvMJsYgX7cgco5X9+kn
         oJkOlYwh0s+bXatMDzjdEUHGGD6EwaHp4wIJ2KYYHfd4v4yFu4TCRWHqwqEe0fmIwTXy
         eR1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796936848; x=1797541648;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3R4Ml0URQGhhzRVyOCVNTEIbvb9UzRMWa31HOf1hn1g=;
        b=mbisG/VTmi1EIbr8Ir5nZ4goSIfdSZVih0GRHcZKDwd9m/0wHO3aC6XcyqUAKVvSvM
         oyYUISfJ4ghWlekSOVzwmv11bczqVqtTMUMExEKGvLTDvArMf/K7UT5QLuApMMO3Oaki
         wtocdOtnFvQzARloaM+PTf+0C7DttGV7eIch3RT6ui1sqO57p6EMsBfvwASGdzbBsU49
         CofoHeboRaqfWjjRGDtLTnVXf5mN3CAjTeVt1HZqWJ0Rldi/SNn+zEXas7XvqjSvRoKr
         5nj3paymLHcpOzij79MqvjGiufOUoAdnKoIkQUEQ6kgRO1vGF7PBsZr5wRNZUHLFLbZ0
         3W0Q==
X-Gm-Message-State: AB4q+uH/9/Dblrvt0qug4NPboFQSZ1V2haM7you2i7n1sT7467ejx8X4
	1Wgp5LXtQ3qnjxXFZKm02zAb5zsAi18iCCMOw47CYx9/3uSSEJBiaCQdI+rIEQ==
X-Gm-Gg: AZFdTZc6jxa6nYRReLOgfCfMU6c2902zN9hP/S6cAPT9MRoSgxbhBmwXiTYi/3d5C+y
	m/ynFLR65pC6XryPMpDCi64OUMatROYnfNVKnWXPOg60alIv/6b9bFuLBr4V2icAxI0RKOhXWUr
	Fg6XVO5EZtBhqEVEJIfP8O36K1TKfy1wfXYtJS7bG/U/V45dwyj8k6jf/p3C5fWP6csb/aKbID4
	O25ZbiVnoKcF1FwdaIjPHC4a7sLKItS2fz8zGqpABYNDVUO99crkGa8iLM+j2mDGjNEAje5tMGp
	bkor+HJxNWVAxISCrf1nTpP7n6mo/SQpgvWSxQY+yEcK2KHKc3w/BfGrm3wDpMUBWJ3xFfsxcfR
	6nXOyAwXJWkGbRL9yOtjV+tradNwPbK4CoWJJLbRKFcjjr5EKbf4S+0jucQVC6ryBcJKm2T6wYi
	HQBAd7c5a0uijghCtIAdyKqZvbWrf/rMa7A2yOWAkQnLbrUz8C6or5K4d8w8nvUGBJ53gvo22BM
	qxuwOuzEBJgA+OckFKngV0ezjdGeD/d6pGj4v8dfXJDbbnicJ+zyFay4WhwwEE=
X-Received: by 2002:a05:7300:430b:b0:386:ebc5:3dfe with SMTP id 5a478bee46e88-389e364a551mr386056eec.22.1796936847405;
        Thu, 10 Dec 2026 13:07:27 -0800 (PST)
Received: from [172.17.0.2] ([138.91.166.97])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e46a4941sm196002eec.16.2026.12.10.13.07.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:07:26 -0800 (PST)
Message-ID: <6b1b148e.be2e0958.3c69e.a2a3@mx.google.com>
Date: Thu, 10 Dec 2026 13:07:26 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============6730352730936120963=="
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
To: linux-bluetooth@vger.kernel.org, luiz.dentz@gmail.com
Subject: RE: Bluetooth: Fix discoverable timeout and broadcast sink QoS
In-Reply-To: <20261210193116.3763378-2-luiz.dentz@gmail.com>
References: <20261210193116.3763378-2-luiz.dentz@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============6730352730936120963==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1238981/

---Test result---

Test Summary:
CheckPatch                    FAIL      1.86 seconds
VerifyFixes                   PASS      0.06 seconds
VerifySignedoff               PASS      0.06 seconds
GitLint                       PASS      0.58 seconds
SubjectPrefix                 PASS      0.17 seconds
BuildKernel                   PASS      23.92 seconds
CheckAllWarning               PASS      26.98 seconds
CheckSparse                   WARNING   29.46 seconds
BuildKernel32                 PASS      23.64 seconds
CheckKernelLLVM               PASS      24.65 seconds
TestRunnerSetup               PASS      559.65 seconds
TestRunner_l2cap-tester       PASS      15.89 seconds
TestRunner_iso-tester         PASS      11.49 seconds
TestRunner_bnep-tester        PASS      2.86 seconds
TestRunner_mgmt-tester        PASS      84.81 seconds
TestRunner_rfcomm-tester      PASS      4.11 seconds
TestRunner_sco-tester         PASS      5.18 seconds
TestRunner_ioctl-tester       PASS      4.26 seconds
TestRunner_mesh-tester        PASS      4.13 seconds
TestRunner_smp-tester         PASS      3.99 seconds
TestRunner_userchan-tester    PASS      2.94 seconds
TestRunner_6lowpan-tester     PASS      4.05 seconds
IncrementalBuild              PASS      39.43 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
[v6,1/3] Bluetooth: MGMT: Fix discoverable timeout not disabling Inquiry Scan
WARNING: Non-standard signature: Assisted-by:
#132: 
Assisted-by: OpenCode:claude-opus-5.5

ERROR: Unrecognized email address: 'OpenCode:claude-opus-5.5'
#132: 
Assisted-by: OpenCode:claude-opus-5.5

total: 1 errors, 1 warnings, 0 checks, 19 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15076789.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[v6,2/3] Bluetooth: ISO: Fix BIS receive QoS overwritten by the listener's
WARNING: Non-standard signature: Assisted-by:
#131: 
Assisted-by: OpenCode:claude-opus-5.5

ERROR: Unrecognized email address: 'OpenCode:claude-opus-5.5'
#131: 
Assisted-by: OpenCode:claude-opus-5.5

total: 1 errors, 1 warnings, 0 checks, 16 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15076790.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[v6,3/3] Bluetooth: ISO: Report the QoS of a broadcast from its BIGInfo
WARNING: Non-standard signature: Assisted-by:
#137: 
Assisted-by: OpenCode:claude-opus-5.5

ERROR: Unrecognized email address: 'OpenCode:claude-opus-5.5'
#137: 
Assisted-by: OpenCode:claude-opus-5.5

total: 1 errors, 1 warnings, 0 checks, 165 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15076791.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


##############################
Test: CheckSparse - WARNING
Desc: Run sparse tool with linux kernel
Output:
net/bluetooth/hci_event.c: note: in included file (through include/net/bluetooth/hci_core.h):


https://github.com/bluez/bluetooth-next/pull/1340

---
Regards,
Linux Bluetooth


--===============6730352730936120963==--
