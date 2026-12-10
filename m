Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937201;
	b=1tdA6JHfuRzqIOBHzKaByfiUU+g/055t7svrZBk1exUcpTZHyVUbx0yQdOX0g0z8o6SQ
	 mNfEh00Y+HM9x8xKR9ScDMxn8NT9eUn1wwYz1hdXNLWN/1cQhb4kS7Wwiryt+j7yPvuQd
	 2iMKa6whJzx6ZxHy92LO9iajG5pak2Q97buHXMCwS0+cfln+pYQDBD52p2SQf3t4jZsKO
	 /LnqyQHYucZbWpldqKHbPdaI+QJUkedHy70QAS1flcN3zF0QxN2pYiAl1Zyzd8/B/rUNA
	 RTXRDjjCFITX2Xuz4+nIcKXjRTWmEUdMgHufaTVzYzyY6N/JIIMaBaO7MUwjR9w1cOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937201;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=jyRqUgvRhFFJ9+8nPMQt9f0g2BxNUE2Foa1IqaYXYNE=;
	b=i7bY1YQoMARB7gjrAtHcCszMJGbzWRBP9+0Np0djznVYy43AwplJeve+hkjZC1nV/km6
	 bMerttZpOLMIz1os3dPEsj984hnaKYb0k8oRCf6m22llsminWqgkk4PMA8oMsQvXpTMss
	 A2M6EjW8y2HSLmQBMZgQ+fBfkfj4//F8G+RnjaJdcZuJEav9XNZpinzCi5BfSfJBDTF86
	 TVZHsUfIVTlHuitKYIjAvwPsKitRSe3KV1E0UzYPrgVOBLoGPOgdPI0ZzOOy3pVThFB5n
	 GpRAWaHPVZXdKp/JEdaoRr4j8vEPUbZoiSQLtzfc5RSVdQjdq2AKDqXAkwM8DWMHh2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cr435kPc;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EFC4606A685
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 21:13:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EFC4606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cr435kPc
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1a2761c69fbso470850c88.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 13:13:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796937200; x=1797542000; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jyRqUgvRhFFJ9+8nPMQt9f0g2BxNUE2Foa1IqaYXYNE=;
        b=cr435kPcBz1PBCmXqLwxUp6+5g35XcpZLCvta7Tcixs5hNtDbosjbm4ioMeCe79wDj
         1Glx54fuRgKnynQDzQXDNMsljsPPDZDlk9oFVOVTvfG8y4CmoMZ21yh7igoCCnAFUOti
         8ELESSK+Lu7NdR4VxYeI5ARictiwd9nqUamUYH5hhHDpxm2y5TAvJGlZK48PL5Ibg/4u
         ORUwjQlROauNUrPa46KxALcDVi0l5tT0wUFMx5VFMA9Ir5ATd6GTgzGxXpUO/HPESFnQ
         mSEoHKbEGYGAcGJUTADIrabgWvzudkRd38mrND/nGB5xlUsuYQdXKeQJqh1C6Pl6GC7L
         bUaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796937200; x=1797542000;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jyRqUgvRhFFJ9+8nPMQt9f0g2BxNUE2Foa1IqaYXYNE=;
        b=0xmeFURGqtkQBozr4aV1oLlx192rqKfXPsGInF3h9TOAC29VmNKZfLss7LHGunZQzZ
         IESftcIycsWSF2n2PUQKfUTBGQ7YruOZIxignyWPHsFwlhOJ7SH+R1+ZNz+yekzXPxl2
         nv0nPiG/AZD7OWRpTuTn0I2Sa0ZTy7dc4eA7PLgq4cvwOtIz15JyilUazOQogwxi8MeA
         GKEowLzY4+UTLkRqcFElss21XhyGX/gHFrpDIZVbT4ct9V4zjN+nGNMVC/v/fqI3zbRs
         w0kTW/RbRoWfi5fhvhFYcZuPAWVGfWfzq5i+4zoxc1kwBZigl+36FYPsfTX7NtDHMCR7
         OheA==
X-Gm-Message-State: APuU4Z+gQ7PA07/73NCqx1X8H8Dfn1fgJGXZhFPIfK3aw9tE0fSY4KEt
	WP8jpfpPc7pp1NIw7VDjEEh1put7NOjgZCrn+yTXubucLXnKGAaiuupkhZLac3A3
X-Gm-Gg: AZFdTZdnFlHDuyPnZb3RUgsOFt0v0qrWaNyu9QkJErILCAoqhTNrmCeiozekdXEsf3B
	sca+YwbkmN5m3KDyu72IiR6M7dojFl/5UPeuQZGXoQHVif0OmDp5mSibmWZQDjJeubH89o6EzLS
	tLHJlDidIIGm/KZzELep0vMQlr4qpAA14pTU9ng3IgZRdWVOTR4p8TnI2rmLtLOdnd6SbQ2fW/m
	syoEHdqd4RYaABbhy4xn9j0z0/X6kxbyBbRashyGqxxwJ2a0TaW5GPJD/76ZaIUqmTwddmUBQz1
	0ENBaIkNCcnunFDJ3SbJMIh4nc/aQJyXBLymXyoDZAMGZzH7IaX5HVEtWen7+HMQiwtfkI3qLbU
	lHOvTSVtVDormpToV3muaCHlp9ecGwuyl6+VPXPT6aMo2IrzT+m0cLEU4G2ATkDYYaK6zYz8SPd
	Iq0VZzfDoFpjN0Y25eJm2jPpbqig9QzvshyJRE2+/wt1XU76RgcA4Ai58TqHQHqTrTWgWSw5RJh
	Vi0vwtgoGb1601H12Kdu2dZ8XyJtgGugdBb8aJuCvUaBIdpkb3xhIrndGdVdIYqEoOAVfCj4m7M
	p/IQ6sW3
X-Received: by 2002:a05:7022:b1dc:10b0:1b5:5159:d813 with SMTP id a92af1059eb24-1b614db17fbmr694352c88.18.1796937200276;
        Thu, 10 Dec 2026 13:13:20 -0800 (PST)
Received: from [172.17.0.2] ([104.209.7.223])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b6168d16basm195161c88.10.2026.12.10.13.13.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:13:19 -0800 (PST)
Message-ID: <6b1b15ef.b97a138d.a3a65.a2d4@mx.google.com>
Date: Thu, 10 Dec 2026 13:13:19 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============3263496044644430513=="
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
Subject: RE: [v1] Bluetooth: MGMT: Fix discoverable timeout not disabling Inquiry Scan
In-Reply-To: <20261209181945.3216459-1-luiz.dentz@gmail.com>
References: <20261209181945.3216459-1-luiz.dentz@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============3263496044644430513==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1237363/

---Test result---

Test Summary:
CheckPatch                    FAIL      1.41 seconds
VerifyFixes                   PASS      0.06 seconds
VerifySignedoff               PASS      0.06 seconds
GitLint                       PASS      0.21 seconds
SubjectPrefix                 PASS      0.06 seconds
BuildKernel                   PASS      31.36 seconds
CheckAllWarning               PASS      35.12 seconds
CheckSparse                   PASS      37.40 seconds
BuildKernel32                 PASS      30.68 seconds
CheckKernelLLVM               PASS      34.27 seconds
TestRunnerSetup               PASS      746.53 seconds
TestRunner_l2cap-tester       PASS      15.35 seconds
TestRunner_iso-tester         PASS      13.00 seconds
TestRunner_bnep-tester        PASS      3.11 seconds
TestRunner_mgmt-tester        PASS      88.91 seconds
TestRunner_rfcomm-tester      PASS      4.49 seconds
TestRunner_sco-tester         PASS      5.56 seconds
TestRunner_ioctl-tester       PASS      4.64 seconds
TestRunner_mesh-tester        PASS      4.45 seconds
TestRunner_smp-tester         PASS      4.33 seconds
TestRunner_userchan-tester    PASS      3.20 seconds
TestRunner_6lowpan-tester     PASS      4.43 seconds
IncrementalBuild              PASS      28.58 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
[v1] Bluetooth: MGMT: Fix discoverable timeout not disabling Inquiry Scan
WARNING: Non-standard signature: Assisted-by:
#127: 
Assisted-by: OpenCode:claude-opus-5.5

ERROR: Unrecognized email address: 'OpenCode:claude-opus-5.5'
#127: 
Assisted-by: OpenCode:claude-opus-5.5

total: 1 errors, 1 warnings, 0 checks, 235 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15072113.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.




https://github.com/bluez/bluetooth-next/pull/1332

---
Regards,
Linux Bluetooth


--===============3263496044644430513==--
