Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798245682;
	b=oLPhJQTktsNWZoQCqHbn8ZrBgOdNvomKIPOZiD/P7KCwGdRuLdqFNK7o/wFOv0o2MQGk
	 +yprw5nx0341ZgQeqmlubKfh6ILSnUQHGJ+DuG2mlVQr0yIVIJoqUEi1HOoY5gWdUjU7f
	 heP+3JaqeunWXVmLTeFG4Xo+K5ZCy0qDDsYvxr7h8Lv52RqbtRwAffd84oiCNkeJIqdxl
	 oJF3CjCgd9c2tvHr3cy9fm8Jf4sWySTyjF8RT1/ngg7HXUNt3qeeERT68KrGL9Ge6T7tD
	 3rbmqbpudfFOr4FUUmKmZGXVU9q39448VuPqtG62g/6qtIztlzWvUe98cp7QZ5j8dOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798245682;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=+n4DEzIug4XnIYaN4SYwfgOctBHt/MGktKVI9UVH13s=;
	b=inBJAEhW17GPKVnWLJPS+bBGzDfKFGLzkq2/8J37xXm+Tx+FPmuaKWINvL6rfcO1vJN5
	 bcZ9UfFYrE0Pq3vwpjowSvivhkJgeXrnZV6TwLwmEAEU9bPnYqoACXx8xChvVJcXD7bU2
	 CyXR66BFLmg3Ns0LSh3Kk3bf1PbHMt7Dqr3SfE8G/yu/o3FBV1DkNxvjvR4YkNBKSNiE/
	 0a/rz7HlSPjztN2MhOKX9M+lnLmTI50VoVM+SYZ4G/yts83ZI2NPIpOukhMx6cM/gp7uw
	 w9CHjxXe4bX0G1+mJhQao4xXqwmOCXk6qgRjt8zDBQ3jNv5wowOb0+1zoOwo35MCTfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ICZxurYL;
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAAD9606A31F
	for <linux-bluetooth@vger.kernel.org>; Sat, 26 Dec 2026 00:41:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAAD9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ICZxurYL
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-56074c14164so43703091cf.0
        for <linux-bluetooth@vger.kernel.org>; Fri, 25 Dec 2026 16:41:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798245680; x=1798850480; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+n4DEzIug4XnIYaN4SYwfgOctBHt/MGktKVI9UVH13s=;
        b=ICZxurYLfLJTunEmSTGOOB431M8uLeq+3gVxD6yKHpkHry9gw5n/9s1zoWFNPUttJ9
         iFbQaEJfRDhFCFm1CpePaahT+PQyd1E+7n9xbmXKxt1u/WQlTnnpVNY85ljVXI5+xzi3
         Rfi3uPunql+PlxH6FEOuj5sE8FcNfM9GpnhJQkkYtJAhXBJAVUuZmN6Ei2ljf42/Vc4k
         QUrXqx/qfOey0h4dN/aR4hsI7UELqGeHV3OzmqEQj1xr5NwGi+SkC87rWU95V/JXKk8A
         bN8oIl0wblATAZQkE3cYNSM6Da+PoUhhOb8C65Md/BUARKH3eay/AuN6/Eb5QWqfMcST
         By5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798245680; x=1798850480;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+n4DEzIug4XnIYaN4SYwfgOctBHt/MGktKVI9UVH13s=;
        b=ljuY5Pim3BbUlBazc6PpS2ejlaCB/lYAxeN6aA/Jba1ZUN5EbJgXzXJGLUOmkfF9XW
         3KDBr4NCrZUjJx8NKdwXQzgNZvy8LU2VzuyW5zzQ1tfbCssFD5/JtAunNvMbg1fOp7bJ
         q6VJxExyEbbCkHHApPSSCeTB5d5g00IEo2WqGcACav9fJzanu/YHYicmrADsP7WScWp4
         YJFGfIM94xzjTlJQMCZ+kAYtlp2pCtEqb00dS95hXX1OIwHobYxFsjrgE9QhfPRSajRz
         +FCzMf+V8pz1gv/HZUcTBYlD50ULsJotC//dbhj15wZqE9o7lAvpmdQqObIOmcJDfmXx
         67eg==
X-Gm-Message-State: AB4q+uHrfY6xyV9SHAMos2Z4h7US/6T0CxIb9kkuGi3D+Xeph++K/ws8
	8PM7tO/tG+Y2wYJgn6vR1W/fYGIKS67cN+JUiZCg8Hh2s3o3kNjVgCVWMiebQg==
X-Gm-Gg: AZFdTZdvxnwsaDTKf7Miyigyac8IJa1hKke9axEp8X5an4SLSzyqCJEa1nyodCPWWEY
	lyX/6mPT4lIHMDUqutekROrSwlEpDAk8Qfpnu+3kosBzRS5e8Zz9ue65rqa/klD0c7HZrqrQMUi
	zPM5nEM+U3sAF2Uj3hxzjR2sQMRGYqrEJFQKtMH5kvbhnNrUgkQwvsFSDMtKqKrHwPum0dzV2iB
	iPle79hkzoJXrXskOZYNB/GzHMINFBRlEWWlraiApr/OCREj0c2oQ1W3o0eqHtYUpCTQcpZrZHV
	yZaNBvWLH5XOkx7hVCve5EiNA0FYUZoFqe1tId8KG8ZAXEDRyozX8M7JmnUaL7VGKlYvggfUUIQ
	zTsPf/ucS9YwHJf2hv3sFtDP9MLofEGeIh+p7oguDUhT1nHv/4WJgVcIL9DWNFzERg0M1CxhhCE
	5mN/PtJY8Zr6/GaKUi2xOhrmfO/dc5Rnipim85nFcR/P9UvhqMHqVbFSCtK3iP0ejU1yFvSFp8F
	LX5AAF5Buj8QRuzte7Zna+vX104LkNarymnlxpxjjfclrgM25zbSWqlkJsB0tV9vyXR3Ml5mban
	zY7W2F28wQ==
X-Received: by 2002:a05:622a:446:b0:53e:82eb:c111 with SMTP id d75a77b69052e-5608f47172dmr234502231cf.36.1798245680626;
        Fri, 25 Dec 2026 16:41:20 -0800 (PST)
Received: from [172.17.0.2] ([172.210.143.51])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246edc5b2bsm170065376d6.3.2026.12.25.16.41.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 16:41:20 -0800 (PST)
Message-ID: <6b2f0d30.82740cff.33d648.bd7a@mx.google.com>
Date: Fri, 25 Dec 2026 16:41:20 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============2851755525560801149=="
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
To: linux-bluetooth@vger.kernel.org, rolandschober1968@gmail.com
Subject: RE: Bluetooth: hci_sync: Fix missing random address of set 0x00
In-Reply-To: <20261225212835.2335803-1-rolandschober1968@gmail.com>
References: <20261225212835.2335803-1-rolandschober1968@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============2851755525560801149==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1253952/

---Test result---

Test Summary:
CheckPatch                    FAIL      1.07 seconds
VerifyFixes                   PASS      0.13 seconds
VerifySignedoff               PASS      0.13 seconds
GitLint                       PASS      0.32 seconds
SubjectPrefix                 PASS      0.13 seconds
BuildKernel                   PASS      23.50 seconds
CheckAllWarning               PASS      26.71 seconds
CheckSparse                   WARNING   28.71 seconds
BuildKernel32                 PASS      23.32 seconds
CheckKernelLLVM               PASS      25.92 seconds
TestRunnerSetup               PASS      552.76 seconds
TestRunner_l2cap-tester       PASS      16.00 seconds
TestRunner_iso-tester         PASS      11.47 seconds
TestRunner_bnep-tester        PASS      2.90 seconds
TestRunner_mgmt-tester        PASS      84.88 seconds
TestRunner_rfcomm-tester      PASS      4.16 seconds
TestRunner_sco-tester         PASS      5.17 seconds
TestRunner_ioctl-tester       PASS      4.28 seconds
TestRunner_mesh-tester        PASS      4.16 seconds
TestRunner_smp-tester         PASS      4.03 seconds
TestRunner_userchan-tester    PASS      2.94 seconds
TestRunner_6lowpan-tester     PASS      4.09 seconds
IncrementalBuild              PASS      21.87 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
Bluetooth: hci_sync: Fix missing random address of set 0x00
WARNING: Non-standard signature: Assisted-by:
#144: 
Assisted-by: Claude:claude-fable-5-2

ERROR: Unrecognized email address: 'Claude:claude-fable-5-2'
#144: 
Assisted-by: Claude:claude-fable-5-2

total: 1 errors, 1 warnings, 0 checks, 105 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15126472.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


##############################
Test: CheckSparse - WARNING
Desc: Run sparse tool with linux kernel
Output:
net/bluetooth/hci_event.c: note: in included file (through include/net/bluetooth/hci_core.h):


https://github.com/bluez/bluetooth-next/pull/1449

---
Regards,
Linux Bluetooth


--===============2851755525560801149==--
