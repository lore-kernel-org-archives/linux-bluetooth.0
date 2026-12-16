Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462557;
	b=X+amm1JC7XGODGvLZmMzy536o6XOHfyoPE6bHqP7xq7M7wyU4aGIpQDFzvU0DIlJw0Sy
	 ckfF4R9AEH1oBkmXyu2KDzXz1SW+PNLt/rnlP7nR7RxAnrGsjiIcBDlWf8zNRU9WYhxoY
	 zdwb4EP+wTy3Yrkf4OiX7zq1nXtU4mqpfY5lT8iwaUvvYikd3pY/vQW60rJuQgz377Lb8
	 GmsjJpIuMVjGzCXteWnXvaRLxCd8P/OxbDgq/RAlf3nO3duTLDKWK3eT36LkkUKFLAiDw
	 u8DnNnBRlLPK13x0YRwfxCFMqHPJ85o5o4jft0ULv/4cwxam7IV0XAvJa8mXqdWmaKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=28WQwPDeaEUWkPRCl2/9hVTkEyTeNzOgoDP9e6IoPeY=;
	b=FpQkoZ0xuiE2Gagq7xuxfKn9GXzZ6K38yzquG7LZs66Ldc42BLJ717z463ZAKQDic91f
	 J9LL5Hopv/Xg5I7ef1hwVR0vryoR/6yU+gkNmOLtJru+99WU7IsJUAg9b3FjBXyysu4zZ
	 tAPp/N/XngzjmBwXusSOdYvDDX9alA4q7+IW1YZgbWR5Qfn2matTEcku6eycvv3XGoQpM
	 XsoBIzjLXbbsy8Rph0kJOTB4v6k3zmBzjukg3DCKTRzTO/deh7UF88iOjf60XUCxslS+C
	 Xc9YDs6mpcLav7XuBySTX7fpvtZELalCRkJPbwSy+BINNdKZh9jRyKYMZLz73Mv6m0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UzavRoKJ;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 763CE606A321
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 23:09:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 763CE606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UzavRoKJ
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-94a7badcc59so17429085a.2
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 15:09:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797462556; x=1798067356; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=28WQwPDeaEUWkPRCl2/9hVTkEyTeNzOgoDP9e6IoPeY=;
        b=UzavRoKJtkA1CTVoCeEg2gJwuwFqNaKemXoATtv4tpGl8UhtVCVlCzeEQQ4okmK/ef
         OCTeelu/qcb1H1uOrkKiFfjcskS4OlHrXEG4rXc2Qvan9A6prDC351xFdgPkwci3z4Xw
         sz48aYrImgRHczJEJI1qLBwDIYiV5VWgM31tRbuUWcXyiq8keH+LirXvT7eyxmAFWaPB
         iKf03y8tQ416lTRF5mPU856AiIEC31TLzT0rnHPDvBQaUvUBKiRcwoUHwaHwHSpKSOkE
         5Igt4hBJPMww/y1QR4EvyIxO3dC0maEPt+l+LUx93sqa11jqcfrIwQ1smugxB0DEPLBh
         ahzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797462556; x=1798067356;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=28WQwPDeaEUWkPRCl2/9hVTkEyTeNzOgoDP9e6IoPeY=;
        b=Qnam2UzX17m+O5lUJ53Q0KO3hq3qOdZvwEAIUI0OMjyoca3qiMdqj5ZMHw/v9YFubs
         xnSfImn8Uj6AJkvwhTSP11+/VOli6RFAJp+OZCjMzd5GLSqw0LHvxAbwN0E9MY0lDko6
         SNNC4eAy9jhsy5FiQLkGmFTjqlYN/5ijVyY5ulewtDy12IItoS7yBRQroenNrrpTlzVc
         s0QekLYSxxyIRH5StUjVnvo1uLvKjVorEVy0T7UrnsRQXrkNfUVfaTKUWbuxosOEHftb
         BpkK04IB+5jRhiUQ4jGUkSPOKiCng14O/s3r6EeCV/mGmT+zkcLBhWC09YKpkScDGx/0
         3Y1Q==
X-Gm-Message-State: AB4q+uGw+LuNKVt9BHA2iKVsDj93nEuftYtbHZ6fxR5MNL2E4dOlWBc2
	Wh1wqmtRWLGq5AfrsjdRf48qqWwW6sDPt9z+BtuygheADXrcUXBUTYOpWX6iVA==
X-Gm-Gg: AZFdTZdaQxr6WwWEzdFcdmL3UMWJtJkJkMaLq5X4J2C1nu0dERSJwwlwCTSnxMQIRdJ
	ZyrOp4ITaceUMsysh3e8RbmvFiSV7lZr49tLlBwPjYH2hV4DH1ER9RvTKTagopl/7Mq8r4/BG2G
	qiPfG5/kQeYFsRFeYtlJFNRvpjPf5/tngJay5tJS9FFVNPXYbid4VI89B5+yNXTZpb9vT+wemOq
	qg1vIGhdcXWOsPP/Am5qIcuPZ7GBmSUcIyeFoPmU/1RmL0D3TPCzGW5CIxrfP4YarVHyaRHnSfi
	cKPoSvAYifntVSw4DgjuYwNpXRAlqJbdJC6u2dWc4RM8p9RhraENLbzBLaiLT4KkbRqBbnaZiXf
	7sfECPRf/UiHR9NgZY0nBf0aqQLAHxbxIK//kD6PDlh4q4X2F1Fz0HMkb+2hm2WzhAfVmYUv9gB
	aCN9EMO10SDuYR3wtIhQyukLFsnzLUFiC8ueMjbvTyxegGAW8nyufXirpyYSkQ9oQQgdR5Gyx1q
	s+EdR39ajdN8svtPUSAupnSYikBuExltAWaQYkCd3dDbEmJdLXL1VnoAC5VLOEDu8j+Uagz9QQi
	hwJx012g7tw=
X-Received: by 2002:a05:620a:241b:10b0:94c:9bd5:fbb5 with SMTP id af79cd13be357-94edd3298famr49191885a.80.1797462556145;
        Wed, 16 Dec 2026 15:09:16 -0800 (PST)
Received: from [172.17.0.2] ([135.237.100.129])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3df62fdbsm289969685a.8.2026.12.16.15.09.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:09:15 -0800 (PST)
Message-ID: <6b231a1b.ba263b4e.b745c.2f93@mx.google.com>
Date: Wed, 16 Dec 2026 15:09:15 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============5685658401197261777=="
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
Subject: RE: Bluetooth: Fix discoverable timeout handling
In-Reply-To: <20261216210756.369575-2-luiz.dentz@gmail.com>
References: <20261216210756.369575-2-luiz.dentz@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============5685658401197261777==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1245974/

---Test result---

Test Summary:
CheckPatch                    FAIL      2.32 seconds
VerifyFixes                   PASS      0.12 seconds
VerifySignedoff               PASS      0.12 seconds
GitLint                       PASS      0.87 seconds
SubjectPrefix                 PASS      0.35 seconds
BuildKernel                   PASS      17.90 seconds
CheckAllWarning               PASS      20.53 seconds
CheckSparse                   PASS      22.81 seconds
BuildKernel32                 PASS      18.09 seconds
CheckKernelLLVM               PASS      18.63 seconds
TestRunnerSetup               PASS      416.44 seconds
TestRunner_l2cap-tester       PASS      15.12 seconds
TestRunner_iso-tester         PASS      10.51 seconds
TestRunner_bnep-tester        PASS      2.79 seconds
TestRunner_mgmt-tester        PASS      82.37 seconds
TestRunner_rfcomm-tester      PASS      4.03 seconds
TestRunner_sco-tester         PASS      4.95 seconds
TestRunner_ioctl-tester       PASS      4.05 seconds
TestRunner_mesh-tester        PASS      4.01 seconds
TestRunner_smp-tester         PASS      3.92 seconds
TestRunner_userchan-tester    PASS      2.83 seconds
TestRunner_6lowpan-tester     PASS      3.97 seconds
IncrementalBuild              PASS      31.24 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
[v2,1/3] Bluetooth: hci_sync: Preserve errors enabling legacy advertising
WARNING: Non-standard signature: Assisted-by:
#127: 
Assisted-by: OpenCode:gpt-6.3-astra

ERROR: Unrecognized email address: 'OpenCode:gpt-6.3-astra'
#127: 
Assisted-by: OpenCode:gpt-6.3-astra

total: 1 errors, 1 warnings, 0 checks, 8 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15099912.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[v2,2/3] Bluetooth: hci_sync: Cache legacy advertising data after success
WARNING: Non-standard signature: Assisted-by:
#127: 
Assisted-by: OpenCode:gpt-6.3-astra

ERROR: Unrecognized email address: 'OpenCode:gpt-6.3-astra'
#127: 
Assisted-by: OpenCode:gpt-6.3-astra

total: 1 errors, 1 warnings, 0 checks, 27 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15099913.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[v2,3/3] Bluetooth: MGMT: Expire timed discoverability on suspend
WARNING: Non-standard signature: Assisted-by:
#139: 
Assisted-by: OpenCode:gpt-6.3-astra

ERROR: Unrecognized email address: 'OpenCode:gpt-6.3-astra'
#139: 
Assisted-by: OpenCode:gpt-6.3-astra

total: 1 errors, 1 warnings, 0 checks, 310 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15099914.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.




https://github.com/bluez/bluetooth-next/pull/1396

---
Regards,
Linux Bluetooth


--===============5685658401197261777==--
